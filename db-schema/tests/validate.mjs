// Local-only PostgreSQL checks. Fictional users; no remote connection or secrets.
import { createRequire } from 'node:module';
const require = createRequire(process.env.HABILIN_VALIDATION_PACKAGE_JSON || import.meta.url);
const { PGlite } = require('@electric-sql/pglite');
import { readFileSync } from 'node:fs';
import assert from 'node:assert/strict';
const db = new PGlite();
let checks=0;
function pass(s){ checks++; console.log('PASS '+s); }
await db.exec(`CREATE ROLE anon NOLOGIN; CREATE ROLE authenticated NOLOGIN; CREATE ROLE service_role NOLOGIN BYPASSRLS;
CREATE SCHEMA auth; CREATE TABLE auth.users (id uuid PRIMARY KEY,email text,email_confirmed_at timestamptz,deleted_at timestamptz);
CREATE TABLE auth.identities (user_id uuid, provider text, identity_data jsonb);
CREATE FUNCTION auth.uid() RETURNS uuid LANGUAGE sql STABLE AS $$ SELECT nullif(current_setting('request.jwt.claim.sub',true),'')::uuid $$;
GRANT USAGE ON SCHEMA public,auth TO anon,authenticated; GRANT EXECUTE ON FUNCTION auth.uid() TO anon,authenticated;`);
const schema = readFileSync(new URL('../v1.0.0.sql', import.meta.url),'utf8');
await db.exec(schema); pass('schema executes');
await db.exec(schema); pass('identical schema replay executes');
assert.equal((await db.query('SELECT count(*)::integer AS n FROM habilin_private.allowed_email_domain')).rows[0].n,1); pass('domain seed is not duplicated');
const users=Array.from({length:12},(_,i)=>`00000000-0000-4000-8000-${String(i+1).padStart(12,'0')}`);
for(let i=0;i<users.length;i++){
  const email=`test${i}@${i===8?'example.invalid':'vsu.edu.ph'}`;
  await db.query('INSERT INTO auth.users (id,email,email_confirmed_at) VALUES ($1,$2,$3)',[users[i],email,i===9?null:'2026-11-23T00:00:00Z']);
  await db.query('INSERT INTO auth.identities VALUES ($1,$2,$3)',[users[i],i===10?'email':'google',JSON.stringify({email:i===11?'different@example.invalid':email,email_verified:true})]);
}
async function call(i,sql,args=[]){ await db.exec('RESET ROLE'); await db.query("SELECT set_config('request.jwt.claim.sub',$1,false)",[i===null?'':users[i]]); await db.exec('SET ROLE authenticated'); try{return await db.query(sql,args)} finally{await db.exec('RESET ROLE')} }
async function denies(label,i,sql,args=[],code='42501'){try{await call(i,sql,args);throw new Error(label+' DID NOT FAIL')}catch(e){assert.equal(e.code,code,label+': '+e.message);pass(label)}}
await db.exec('SET ROLE anon');try{await db.query('SELECT * FROM public.habilin_list_companies()');throw new Error('anon access')}catch(e){assert.equal(e.code,'42501');pass('anonymous role denied RPC')}finally{await db.exec('RESET ROLE')}
await denies('missing identity denied',null,'SELECT * FROM public.habilin_list_companies()');
await denies('wrong domain denied',8,"SELECT public.habilin_join('1','1')");
await denies('unconfirmed email denied',9,"SELECT public.habilin_join('1','1')");
await denies('non-Google verified account denied',10,"SELECT public.habilin_join('1','1')");
await denies('unrelated linked Google identity denied',11,"SELECT public.habilin_join('1','1')");
const members=[];
for(let i=0;i<8;i++)members.push((await call(i,"SELECT public.habilin_join('1','1') AS uuid")).rows[0].uuid);
await db.query("UPDATE habilin_private.member SET role='administrator' WHERE user_uuid=$1",[users[0]]);
await db.query("UPDATE habilin_private.member SET role='moderator' WHERE user_uuid=$1",[users[1]]);
pass('eligible member enrollment and trusted role bootstrap');
const company='11111111-1111-4111-8111-111111111111';
await call(0,'SELECT public.habilin_save_company($1,$2,$3,$4,false)',[company,'Example OJT Company','Baybay','A fictional test fixture']);pass('administrator curates company');
await denies('member cannot curate company',2,'SELECT public.habilin_save_company($1,$2,$3)',[company,'Bad','Bad']);
await denies('member cannot escalate roles',2,'SELECT public.habilin_set_member_access($1,$2,false)',[members[2],'administrator']);
await denies('member cannot read private authors',2,'SELECT created_by FROM habilin_private.experience');
await denies('member cannot moderate',2,"SELECT * FROM public.habilin_staff_queue()");
const ex=Array.from({length:8},(_,i)=>`22222222-2222-4222-8222-${String(i+1).padStart(12,'0')}`);
async function save(i,uuid,{name=null,anon=true,rating=3,revision=null,submit=true,title='My internship experience'}={}){return await call(i,`SELECT * FROM public.habilin_save_experience($1::uuid,$2::uuid,$3::smallint,$4::text,$5::text,$6::text,$7::text,$8::text,$9::smallint,$10::boolean,$11::text,$12::boolean,$13::timestamptz)`,[uuid,company,2026,'hybrid','Software intern',title,'I learned testing and collaboration.','Practice git before applying.',rating,anon,name,submit,revision]);}
const saved=await save(2,ex[2],{rating:5}); assert.equal(saved.rows[0].status,'pending');pass('submission enters pending');
assert.equal((await call(3,'SELECT * FROM public.habilin_list_experiences($1)',[company])).rows.length,0);pass('pending content excluded');
try{await save(3,ex[2],{revision:saved.rows[0].updated_at});throw new Error('ownership')}catch(e){assert.equal(e.code,'42501');pass('another author cannot edit')}
await denies('another author cannot archive',3,'SELECT public.habilin_archive_experience($1)',[ex[2]]);
async function review(uuid,revision,status='published',reason='Meets guidelines'){return call(1,'SELECT public.habilin_moderate($1,$2,$3,$4::timestamptz,false)',[uuid,status,reason,revision])}
await review(ex[2],saved.rows[0].updated_at);pass('moderator publishes pending revision');
let feed=(await call(3,'SELECT * FROM public.habilin_list_experiences($1)',[company])).rows;
assert.equal(feed.length,1);assert.equal(feed[0].author_display_name,null);
for(const key of ['id','created_by','user_uuid','reviewed_by','email'])assert.ok(!(key in feed[0]));pass('anonymous feed omits identity and server IDs');
let agg=(await call(3,'SELECT * FROM public.habilin_list_companies()')).rows[0];assert.equal(agg.average_rating,null);assert.equal(agg.rating_count,null);pass('small group average and exact count suppressed');
await call(2,'SELECT public.habilin_report($1,$2,$3)',[ex[2],'privacy','Please review a potentially identifying phrase.']);
await denies('duplicate open reports rejected',2,'SELECT public.habilin_report($1,$2,$3)',[ex[2],'privacy','Duplicate'],'23505');
let reports=(await call(1,'SELECT * FROM public.habilin_staff_reports($1)',[ex[2]])).rows;assert.equal(reports.length,1);assert.ok(!('created_by' in reports[0]));pass('staff reports omit reporter identity');
await call(1,'SELECT public.habilin_resolve_report($1,$2,$3)',[reports[0].uuid,'dismissed','No identifying detail in the current revision.']);pass('report resolved with reason');
for(let i=3;i<=6;i++){const r=await save(i,ex[i],{rating:7-i,anon:i!==3,name:i===3?'Chosen name':null});await review(ex[i],r.rows[0].updated_at)}
feed=(await call(7,'SELECT * FROM public.habilin_list_experiences($1)',[company])).rows;assert.equal(feed.find(x=>x.uuid===ex[3]).author_display_name,'Chosen name');pass('named post uses per-post display name');
agg=(await call(7,'SELECT * FROM public.habilin_list_companies()')).rows[0];assert.equal(Number(agg.rating_count),5);assert.equal(Number(agg.average_rating),3);pass('five distinct active contributors unlock correct aggregate');
await call(0,'SELECT public.habilin_set_member_access($1,$2,true)',[members[6],'member']);
agg=(await call(7,'SELECT * FROM public.habilin_list_companies()')).rows[0];assert.equal(agg.rating_count,null);assert.equal(agg.average_rating,null);pass('suspended contributor excluded from threshold');
await denies('suspended member cannot read',6,'SELECT * FROM public.habilin_list_companies()');
await call(0,'SELECT public.habilin_set_member_access($1,$2,false)',[members[6],'member']);
let mine=(await call(2,'SELECT * FROM public.habilin_my_experiences()')).rows[0];
const edited=await save(2,ex[2],{rating:5,revision:mine.updated_at,submit:false,title:'Updated narrative'});assert.equal(edited.rows[0].status,'pending');pass('published edit withdraws approval and requeues');
assert.ok(!(await call(7,'SELECT * FROM public.habilin_list_experiences($1)',[company])).rows.some(x=>x.uuid===ex[2]));pass('unreviewed edit cannot leak into feed');
try{await save(2,ex[2],{revision:mine.updated_at});throw new Error('stale')}catch(e){assert.equal(e.code,'40001');pass('stale author revision rejected')}
await denies('stale moderator decision rejected',1,'SELECT public.habilin_moderate($1,$2,$3,$4::timestamptz,false)',[ex[2],'published','Old revision',mine.updated_at],'40001');
try{await save(2,ex[7],{rating:0});throw new Error('rating')}catch(e){assert.equal(e.code,'23514');pass('out of range rating rejected')}
try{await save(3,ex[7],{});throw new Error('duplicate rating')}catch(e){assert.equal(e.code,'23505');pass('second live company rating by same contributor rejected')}
try{await save(7,ex[7],{anon:false,name:null});throw new Error('name')}catch(e){assert.equal(e.code,'23514');pass('named post requires name')}
const own=await save(1,ex[1],{});await denies('self moderation rejected',1,'SELECT public.habilin_moderate($1,$2,$3,$4::timestamptz,false)',[ex[1],'published','My own',own.rows[0].updated_at]);
await call(0,'SELECT public.habilin_moderate($1,$2,$3,$4::timestamptz,false)',[ex[1],'published','Independent review',own.rows[0].updated_at]);
const ownReport=(await call(7,'SELECT public.habilin_report($1,$2,$3) AS uuid',[ex[1],'privacy','Review author content'])).rows[0].uuid;
await denies('moderator cannot dismiss report against own post',1,'SELECT public.habilin_resolve_report($1,$2,$3)',[ownReport,'dismissed','My own post']);
let flagged=(await call(4,'SELECT * FROM public.habilin_my_experiences()')).rows[0];
await call(1,'SELECT public.habilin_moderate($1,$2,$3,$4::timestamptz,true)',[ex[4],'hidden','Privacy guideline violation',flagged.updated_at]);
assert.equal((await db.query('SELECT guideline_hits FROM habilin_private.member WHERE user_uuid=$1',[users[4]])).rows[0].guideline_hits,1);pass('guideline action records private hit');
flagged=(await call(4,'SELECT * FROM public.habilin_my_experiences()')).rows[0];
await call(1,'SELECT public.habilin_moderate($1,$2,$3,$4::timestamptz,true)',[ex[4],'hidden','Same issue confirmed',flagged.updated_at]);
assert.equal((await db.query('SELECT guideline_hits FROM habilin_private.member WHERE user_uuid=$1',[users[4]])).rows[0].guideline_hits,1);pass('repeated action cannot inflate hit count for same experience');
assert.ok(!(await call(7,'SELECT * FROM public.habilin_list_experiences($1)',[company])).rows.some(x=>x.uuid===ex[4]));pass('hidden experience excluded from feed');
await call(2,'SELECT public.habilin_archive_experience($1)',[ex[2]]);pass('owner can archive');
await denies('archived experience cannot be revived by save',2,`SELECT public.habilin_save_experience($1::uuid,$2::uuid,2026::smallint,'onsite','Intern','Title','Text','Tips',3::smallint,true,null,true,null)`,[ex[2],company]);
// Test defense in depth by accidentally granting schema/table read rights. RLS still returns no rows.
await db.exec('GRANT USAGE ON SCHEMA habilin_private TO authenticated; GRANT SELECT ON ALL TABLES IN SCHEMA habilin_private TO authenticated;');
assert.equal((await call(7,'SELECT * FROM habilin_private.experience')).rows.length,0);pass('RLS denies base-table rows even after accidental grants');
await db.exec('REVOKE USAGE ON SCHEMA habilin_private FROM authenticated; REVOKE SELECT ON ALL TABLES IN SCHEMA habilin_private FROM authenticated;');
await call(0,'SELECT public.habilin_save_company($1,$2,$3,$4,true)',[company,'Example OJT Company','Baybay','Archived test company']);
assert.equal((await call(7,'SELECT * FROM public.habilin_list_experiences($1)',[company])).rows.length,0);pass('archived company removes feed discovery');
await call(7,'SELECT public.habilin_close_membership()');pass('member can close membership');
await denies('closed member immediately denied content',7,'SELECT * FROM public.habilin_list_companies()');
await denies('closed membership cannot self reactivate',7,"SELECT public.habilin_join('1','1')");
await db.exec("UPDATE habilin_private.allowed_email_domain SET archived_at=now();");await db.exec(schema);
assert.ok((await db.query('SELECT archived_at FROM habilin_private.allowed_email_domain')).rows[0].archived_at);pass('schema replay preserves disabled domain');
await denies('disabled domain immediately denies existing member',5,'SELECT * FROM public.habilin_list_companies()');
const tables=(await db.query("SELECT table_name FROM information_schema.tables WHERE table_schema='habilin_private' AND table_type='BASE TABLE' ORDER BY table_name")).rows;
assert.equal(tables.length,5);pass('five MVP tables only');
console.log(`TOTAL ${checks} CHECKS PASSED (PGlite PostgreSQL; mocked Supabase Auth only)`);
await db.close();

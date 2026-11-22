# Parent workspace files

The ecosystem parent is not a Git repository. These tracked copies preserve
LT2 Procedure 2 evidence and let a new clone reconstruct the parent files.

From `habilin-ecosystem/habilin-specs/`, copy:

```sh
cp workspace/AGENTS.root.md ../AGENTS.md
cp workspace/handoff.md ../handoff.md
cp workspace/habilin-ecosystem.code-workspace ../habilin-ecosystem.code-workspace
```

The saved workspace expects to sit in the parent directory beside the four
`habilin-*` repositories. Open that copied workspace in VS Code. The file is
editor configuration only; it does not install an assistant or authenticate an
account. Procedure 3 is outside this requested task.

When changing the real parent files, refresh these copies in the same work so a
specifications push preserves their latest contents. Do not initialize a fifth
Git repository just to make the parent appear tracked.

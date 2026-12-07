# Bring Neovim 0.11.6 Closer to WebStorm

## Summary

Build a lean TypeScript/React workflow covering completion, snippets, refactoring, diagnostics, formatting, Git, and structural editing. This will match WebStorm's everyday editing workflow, though JetBrains' proprietary indexing and advanced refactors cannot be reproduced exactly.

## Key Changes

- Add [`trouble.nvim`](https://github.com/folke/trouble.nvim) for workspace/buffer diagnostics, references, quickfix results, and document symbols.
- Add stable `mini.pairs` and `mini.surround` modules for automatic brackets/quotes and editing JSX tags, strings, and delimiters.
- Consolidate Telescope's configuration into one setup call; its current split configuration prevents some `opts`, including hidden-file behavior, from being applied reliably.

## Test Plan

- Open a React TSX project and verify component/property completion, function signatures, snippets, and automatic imports.
- Exercise definition, references, rename, code actions, document symbols, and TypeScript inlay hints.
- Confirm ESLint diagnostics appear both inline and in Trouble.
- Save TSX, JSON, CSS, Markdown, and Lua files; verify exactly one formatter runs and project-local Prettier configuration wins.
- Verify HTML/CSS/Tailwind completion, JSON diagnostics, and Emmet expansion.
- Modify a tracked file and test Git signs, hunk navigation/preview, and LazyGit.
- Run `:checkhealth`, `:LspInfo`, `:ConformInfo`, and a headless startup check under Neovim 0.11.6.

## Assumptions

- Stay on Neovim 0.11.6 and retain `nvim-treesitter` v0.9.3.
- Target TypeScript/React development.
- Keep tests and debugging terminal-driven for now; current `nvim-dap` officially targets 0.11.7 or newer.
- Use stable plugin releases compatible with Neovim 0.11 rather than development branches.

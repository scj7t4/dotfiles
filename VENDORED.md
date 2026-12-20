# Vendored zsh plugins

Copied into `dot_config/zsh/plugins/` so machines need nothing but chezmoi.
Runtime files only (no tests/docs/images). To update, download the new release
tarball and replace the files.

| Plugin | Version | Source |
|---|---|---|
| zsh-autosuggestions | v0.7.1 | https://github.com/zsh-users/zsh-autosuggestions |
| zsh-syntax-highlighting | 0.8.0 | https://github.com/zsh-users/zsh-syntax-highlighting |

Note: `dot_version` / `dot_revision-hash` are chezmoi's spelling of `.version` /
`.revision-hash` (chezmoi ignores real dotfiles in the source dir).

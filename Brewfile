# unix core
brew 'tree'
brew 'psgrep'
brew 'pv'

# common build deps
brew 'llvm'  # provides clang/clang++ compiler for ~/bin/alternatives/g++ wrapper
brew 'lld'   # LLVM linker, required by g++ wrapper (~/bin/alternatives/ld -> lld)


# unix basics
brew 'git'
brew 'socat'
brew 'tmux'
brew 'wget'
brew 'diffstat'
brew 'rsync'
brew 'logrotate'  # bin/logrotate-cron

# unix super-handy
brew 'direnv'
brew 'jq'
# tier 2: brew 'yq'
# tier 2: brew 'graphviz'
# tier 2: brew 'rlwrap'

# unix quality of life
brew 'neovim'
brew 'tree-sitter-cli'      # nvim-treesitter (main) builds parsers with it
brew 'go'                   # mason builds gopls, jsonnet_ls with it; conform's gofmt
brew 'lua-language-server'  # nvim lua_ls, from PATH: mason has no musl build
brew 'gh'
brew 'zsh-completions'
# tier 2: brew 'toilet'
# tier 2: brew 'bash-completion@2'
# tier 2: brew 'shellcheck'
# tier 2: brew 'markdownlint-cli'
# tier 3: brew 'fzf'
# tier 4: brew 'fish'

# opensource prerequisites
brew 'luarocks'  # required by several nvim plugins
brew 'rustup'
# tier 3: brew 'pnpm'
# tier 4: brew 'gradle'
# tier 4: brew 'opam'
# tier 4: brew 'openjdk'
# tier 5: brew 'helm'

# python CLI tools (uv tool); see docs/dev/design.kb/python.kb UV_TOOLS
uv 'git-filter-repo'

## not 100% sure:
#brew tldr
#brew httpie
#brew libfaketime
#brew slackcat

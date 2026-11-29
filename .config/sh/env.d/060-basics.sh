#!/not/executable/sh
# migrated from inline .profile exports 2026-07-09 (task 000); HOMEBREW_CC
# lives in 300-homebrew.sh only now -- it was set inline here too, verbatim
export CLICOLOR=truecolor
export COLORTERM=truecolor
export EDITOR=vim
export MAKEFLAGS="-j $(($(nproc) * 3))"

# set claude to always ultrathink
# any higher value sets 21332 as the number...
# https://github.com/anthropics/claude-code/issues/11211
export MAX_THINKING_TOKENS=63999

# mise reads its global config and no project's, so a project's mise.toml or
# .tool-versions never changes a bare `node`. They must be env vars: the same
# settings in config.toml have no effect.
# ~/docs/dev/design.kb/node.kb/components.kb/override-env.md
export MISE_OVERRIDE_CONFIG_FILENAMES=.mise-project-configs-disabled
export MISE_OVERRIDE_TOOL_VERSIONS_FILENAMES=.mise-project-configs-disabled
export PYTHONPATH="$HOME/lib/pythonpath${PYTHONPATH:+:$PYTHONPATH}"
export PYTHONSTARTUP="$HOME/.pythonrc.py"

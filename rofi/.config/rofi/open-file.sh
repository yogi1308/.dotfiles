#!/bin/sh
# Open a file from rofi's recursive browser.
# Code/text files open in nvim inside kitty; everything else goes to xdg-open.

[ -n "$1" ] || exit 1

file=$1
base=${file##*/}
ext=${base##*.}
ext=$(printf '%s' "$ext" | tr '[:upper:]' '[:lower:]')

# Extensionless / dotfile config files that should always open in nvim.
case "$base" in
  Makefile|makefile|GNUmakefile|Dockerfile|Containerfile|CMakeLists.txt|meson.build|justfile|Justfile|Rakefile|Gemfile|Procfile|Vagrantfile|Jenkinsfile|Brewfile|Cargo.lock|Pipfile|LICENSE|README|CHANGELOG)
    exec kitty -e nvim "$file" ;;
  .clang-format|.clang-tidy|.clangd|.editorconfig|.gitignore|.gitattributes|.gitmodules|.gitconfig|.mailmap|.env|.bashrc|.bash_profile|.bash_logout|.zshrc|.zprofile|.zlogin|.zshenv|.profile|.vimrc|.gvimrc|.nvim.lua|.prettierrc|.prettierignore|.eslintrc|.eslintignore|.stylelintrc|.babelrc|.swcrc|.npmrc|.npmignore|.yarnrc|.nvmrc|.dockerignore|.inputrc|.tmux.conf|.Xresources|.Xdefaults|.flake8|.pylintrc|.rustfmt.toml|.golangci.yml|.tool-versions|.python-version|.ruby-version|.node-version|.terraformrc|.htaccess)
    exec kitty -e nvim "$file" ;;
esac

# Common code, markup, config and script formats.
case "$ext" in
  c|h|cc|cpp|cxx|hpp|hh|hxx|inl|ipp|tpp|asm|s|m|mm|cs|fs|fsx|vb|java|kt|kts|scala|sc|clj|cljs|cljc|edn|ex|exs|erl|hrl|dart|py|pyw|pyi|js|jsx|mjs|cjs|ts|tsx|mts|cts|json|json5|jsonc|rs|go|rb|rake|lua|sh|bash|zsh|fish|ksh|ps1|psm1|bat|cmd|awk|sed|tcl|pl|pm|php|swift|nim|zig|v|sv|svh|vhd|vhdl|proto|graphql|gql|vue|svelte|astro|elm|hs|lhs|ml|mli|r|rmd|jl|nix|dhall|cue|hcl|tf|tfvars|cmake|mk|make|ninja|bazel|bzl|bats|sql|prisma|css|scss|sass|less|styl|html|htm|xhtml|xml|xsd|xsl|xslt|md|markdown|mdx|txt|text|rst|adoc|asciidoc|org|tex|sty|cls|bib|toml|yaml|yml|ini|conf|cfg|config|properties|env|diff|patch|rej|csv|tsv|log|dockerfile|containerfile|service|desktop|rules|gradle|pro|pri|ui|glsl|vert|frag|comp|geom|hlsl|wgsl|metal)
    exec kitty -e nvim "$file" ;;
esac

exec xdg-open "$file"

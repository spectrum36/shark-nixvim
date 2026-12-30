{ config, ...}: {
  plugins = {
    treesitter = {
      enable = true;
      highlight.enable = true;
      indent.enable = true;
      nixvimInjections = true;
      grammarPackages = with config.plugins.treesitter.package.builtGrammars; [
        nu
        go
        html
        css
        javascript
        python
        rust
        c
        cpp
        typescript

        bash
        json
        lua
        make
        markdown
        nix
        regex
        toml
        vim
        vimdoc
        xml
        yaml
      ];
    };

    treesitter-textobjects = {
      enable = true;
      settings = {
        enable = true;
        lookahead = true;
      };
    };
  };
}

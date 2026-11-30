{
  pkgs-unstable,
  pkgs,
  colors,
  ...
}:

{
  environment.variables.EDITOR = "nvim";

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    configure = {
      customLuaRC = builtins.readFile ./init.lua + import ./colors.nix colors;
      packages.myVimPackage = with pkgs.vimPlugins; {
        start = [
          nvim-treesitter.withAllGrammars
          nvim-lspconfig
          render-markdown-nvim
          telescope-nvim
          telescope-file-browser-nvim
          plenary-nvim # dependency for telescope-file-browser
          vim-sleuth
          undotree
          nvim-cmp
          luasnip
          cmp_luasnip
          cmp-nvim-lsp
        ];
      };
    };
  };

  environment.systemPackages = with pkgs; [
    nil
    rustfmt
    pkgs-unstable.rust-analyzer
    pkgs-unstable.cargo
    lua-language-server
    ripgrep
    ghc
    haskell-language-server
    bash-language-server
    wgsl-analyzer
    java-language-server
  ];
}

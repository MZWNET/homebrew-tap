{pkgs, ...}: {
  languages.ruby = {
    enable = true;
    bundler.enable = true;
    documentation.enable = true;
  };

  env.ENVIRONMENT = "ruby";

  languages.python = {
    enable = true;

    venv.enable = true;

    directory = "./scripts";

    uv = {
      enable = true;
      sync.enable = true;
    };

    lsp.package = pkgs.ty;
  };

  packages = with pkgs; [
    alejandra
    ruff
  ];

  files = let
    mcpServers.devenv = {
      command = "devenv";
      args = ["mcp"];
    };
  in {
    ".mcp.json".json = {inherit mcpServers;};
    ".agents/plugins/devenv/plugin.json".json.name = "devenv";
    ".agents/plugins/devenv/mcp_config.json".json = {inherit mcpServers;};
  };

  enterTest = ''
    ruby --version
    bundle --version
    python --version
    uv --version
    ruff --version
    ty --version
    alejandra --version
  '';
}

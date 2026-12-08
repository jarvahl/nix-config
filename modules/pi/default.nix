{
  den,
  inputs,
  lib,
  ...
}:
let
  inherit (den.aspects) firefox;
in
lib.mkMerge [
  {
    flake-file.inputs.pi = {
      url = "github:lukasl-dev/pi.nix";
      inputs = {
        bun2nix.inputs.treefmt-nix.follows = "treefmt-nix";
        bun2nix-x86_64-darwin.inputs = {
          nixpkgs.follows = "nixpkgs";
          treefmt-nix.follows = "treefmt-nix";
        };
        flake-parts.follows = "flake-parts";
        nixpkgs.follows = "nixpkgs";
      };
    };

  }
  {
    den.aspects.pi.nixos =
      { ... }:
      {
        hjem.extraModules = [
          inputs.pi.homeModules.default
        ];
      };

    den.aspects.pi.hjem =
      {
        lib,
        pkgs,
        self',
        ...
      }:
      {
        files.".pi/agent/AGENTS.md".text =
          let
            inherit (builtins) lessThan readFile;
            inherit (lib) concatStringsSep pipe sort;
          in
          pipe ((inputs.import-tree.initFilter (path: lib.hasSuffix ".md" (toString path))).leaves ./rules) [
            (sort lessThan)
            (map readFile)
            (ruleContents: [ (readFile "${self'.packages.pi-karpathy-guidelines}/AGENTS.md") ] ++ ruleContents)
            (concatStringsSep "\n\n")
          ];

        programs.pi.coding-agent = {
          enable = true;
          environment = {
            PI_SKIP_VERSION_CHECK.value = "1";
            PI_TELEMETRY.value = "0";
          };
          extensions = with pkgs; [
            "${pi-core-skill-tool}/pi-core-skill-tool/index.ts"
            "${pi-diff-review}/pi-diff-review/index.ts"
            "${pi-self-compact}/pi-self-compact/index.ts"
            "${pi-ponytail}/pi-ponytail/index.js"
            "${pi-session}/pi-session/index.ts"
            "${pi-web-access}/pi-web-access/index.ts"
          ];
          skills = with self'.packages; [
            "${import-tree}"
            "${nix-package-init}"
            "${retro}"
            "${skill-creator}"
          ];
          settings = {
            codemode.mode = "only";
            defaultModel = "gpt-5.6-luna";
            defaultProvider = "openai";
            defaultTools = [ "+codemode" ];
            prompts = [ ];
          };
        };
      };
  }
  {
    den.aspects.pi.hjem =
      { self', user, ... }:
      lib.mkIf (user.hasAspect firefox) {
        programs.pi.coding-agent.mcp.mcpServers.firefox = {
          command = "${self'.packages.firefox-agent-mcp}/bin/firefox-agent-mcp";
          env.FIREFOX_AGENT_BRIDGE_BROWSER = "${self'.packages.firefox-agent-bridge}/bin/browser";
        };
      };
  }
]

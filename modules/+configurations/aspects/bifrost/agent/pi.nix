{ den, ... }:
{
  den.aspects."agent@bifrost" = {
    hjem =
      { osConfig, ... }:
      {
        programs.pi.coding-agent.mcp.mcpServers.browser-daemon = {
          args = [
            "mcp"
            "--url"
            "http://${osConfig.services.browser-daemon.bind}"
          ];
          command = "browser-daemon";
        };
      };

    includes = with den.aspects; [
      pi
    ];
  };
}

{ lib, ... }:
{
  den.aspects."agent@bifrost".hjem =
    { self', ... }:
    {
      files.".pi/agent/AGENTS.md".text = lib.mkAfter ''
        ## Bifrost Waywire

        Use the process tool from pi-processes to run Waywire as a background process. Choose an unused port in the 40000-49999 range and set --public-url to the corresponding Tailscale origin, including the port. Use the process ID and /ps to inspect or stop the process.
      '';
      programs.pi.coding-agent.extensions = [
        "${self'.packages.pi-processes}/pi-processes/extensions/processes/index.ts"
        "${self'.packages.pi-processes}/pi-processes/extensions/processes-dock/index.ts"
        "${self'.packages.pi-processes}/pi-processes/extensions/processes-logs/index.ts"
      ];
      programs.pi.coding-agent.skills = [
        "${self'.packages.pi-processes}/pi-processes/skills/pi-processes"
        ./apps
      ];
    };
}

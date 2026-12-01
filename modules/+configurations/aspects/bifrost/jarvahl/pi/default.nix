{ lib, ... }:
{
  den.aspects."jarvahl@bifrost".hjem =
    { self', ... }:
    {
      files.".pi/agent/AGENTS.md".text = lib.mkAfter ''
        ## Bifrost Waywire

        Use the process tool from pi-processes to run Waywire as a background process. Give each handoff a random path under /apps/browser-<hash> and revoke that path after confirmation. Use the process ID and /ps to inspect or stop the process.
      '';
      programs.pi.coding-agent.extensions = [
        "${self'.packages.pi-processes}/pi-processes/extensions/processes/index.ts"
        "${self'.packages.pi-processes}/pi-processes/extensions/processes-dock/index.ts"
        "${self'.packages.pi-processes}/pi-processes/extensions/processes-logs/index.ts"
      ];
      programs.pi.coding-agent.skills = [
        "${self'.packages.pi-processes}/pi-processes/skills/pi-processes"
        ./browser
        ./tailscale
        ./waywire
      ];
    };
}

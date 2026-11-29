{ den, lib, ... }:
{
  den.aspects."agent@bifrost" = {
    hjem =
      { pkgs, ... }:
      let
        deskShare = pkgs.writeTextDir "desk-share/index.ts" (builtins.readFile ./desk-share.ts);
      in
      {
        programs.pi.coding-agent.extensions = lib.mkAfter [
          "${deskShare}/desk-share/index.ts"
        ];
      };

    includes = with den.aspects; [
      pi
    ];
  };
}

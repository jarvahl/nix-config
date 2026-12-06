{
  den.aspects.pi.hjem =
    {
      pkgs,
      ...
    }:
    let
      commit-skill = pkgs.fetchFromGitHub {
        hash = "sha256-1DTqpWsN+OQiUQG7FJ0jWImVsAIrAcnCUQP9E/+Cu/w=";
        owner = "g761007";
        repo = "commit-skill";
        rev = "aa3f8a1ba31e9816ccfe08c450afedd52c84403e";
      };
    in
    {
      programs.pi.coding-agent.skills = [
        "${commit-skill}/skills/commit"
      ];
    };
}

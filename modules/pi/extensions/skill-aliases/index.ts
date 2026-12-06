import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";

export default function (pi: ExtensionAPI) {
  const registerSkillAliases = () => {
    for (const command of pi.getCommands()) {
      if (command.source !== "skill" || !command.name.startsWith("skill:")) continue;

      const skillName = command.name.slice("skill:".length);
      pi.registerCommand(skillName, {
        description: command.description,
        handler: async (args) => {
          pi.sendUserMessage(
            `/skill:${skillName}${args ? ` ${args}` : ""}`,
            { expandPromptTemplates: true },
          );
        },
      });
    }
  };

  pi.on("resources_discover", registerSkillAliases);
}

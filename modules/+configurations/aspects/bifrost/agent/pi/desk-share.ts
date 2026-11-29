import { execFile } from "node:child_process";
import { promisify } from "node:util";
import { Type } from "typebox";
import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";

const execFileAsync = promisify(execFile);

const parameters = Type.Object({
  action: Type.Union([
    Type.Literal("desk"),
    Type.Literal("undesk"),
    Type.Literal("share"),
    Type.Literal("unshare"),
  ]),
  args: Type.Array(Type.String(), {
    description:
      "desk: GUI command and arguments; undesk/unshare: ID; share: ID and HTTP endpoint",
  }),
});

export default function (pi: ExtensionAPI) {
  pi.registerTool({
    name: "desk_share",
    label: "Desk/share",
    description:
      "Manage headless GUI sessions and HTTP shares for bifrost. " +
      "IDs are 12 lowercase hexadecimal characters. " +
      "Use desk with a GUI command, undesk with an ID, share with an ID and HTTP(S) endpoint, " +
      "and unshare with an ID.",
    parameters,
    async execute(_toolCallId, input, signal) {
      const { action, args } = input;
      const expected =
        action === "desk" ? "at least one argument" :
        action === "share" ? "exactly two arguments" :
        "exactly one argument";
      const valid =
        action === "desk" ? args.length > 0 :
        action === "share" ? args.length === 2 :
        args.length === 1;
      if (!valid) {
        throw new Error('${action} requires ${expected}');
      }

      try {
        const result = await execFileAsync(action, args, {
          env: process.env,
          signal,
        });
        const stdout = result.stdout.trim();
        return {
          content: [{ type: "text", text: stdout || '${action} completed' }],
          details: { action, args, stderr: result.stderr.trim() },
        };
      } catch (error) {
        const failure = error as { message: string; stderr?: string; stdout?: string };
        throw new Error(failure.stderr?.trim() || failure.stdout?.trim() || failure.message);
      }
    },
  });
}

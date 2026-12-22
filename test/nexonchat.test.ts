import { test, expect, Shell } from "@microsoft/tui-test";

test.use({ shell: Shell.Bash, rows: 25, columns: 90 });

const fast = { timeout: 100 };
const slow = { timeout: 1000 };

async function startNexonChat(terminal: Shell.Terminal) {
  terminal.write("nexonchat\r");
  return expect(terminal.getByText("Welcome to NexonChat")).toBeVisible(slow);
}

test.describe("NexonChat", () => {
  test("nexonchat --help shows usage message", async ({ terminal }) => {
    terminal.write("nexonchat --help\r");
    await expect(terminal.getByText("usage: nexonchat")).toBeVisible(fast);
    await expect(terminal).toMatchSnapshot();
  });

  test("nexon and chat launch NexonChat", async ({ terminal }) => {
    terminal.write("nexon --help\r");
    await expect(terminal.getByText("usage: nexonchat")).toBeVisible(fast);
    terminal.write("chat --help\r");
    await expect(terminal.getByText("usage: nexonchat")).toBeVisible(fast);
  });

  test("NexonChat shows intro message", async ({ terminal }) => {
    terminal.write("nexonchat\r");
    await expect(
      terminal.getByText("Would you like to encrypt it")
    ).toBeVisible(fast);
    terminal.write("n\r");
    await expect(terminal.getByText("Welcome to NexonChat")).toBeVisible(slow);
    await expect(terminal).toMatchSnapshot();
  });

  test("help window works", async ({ terminal }) => {
    await startNexonChat(terminal);
    terminal.write("/help\r");
    await expect(terminal.getByText("Help Menu")).toBeVisible(fast);
    await expect(terminal).toMatchSnapshot();
  });

  test("global help window works", async ({ terminal }) => {
    await startNexonChat(terminal);
    terminal.write("/help\r");
    await expect(terminal.getByText("Help Menu")).toBeVisible(fast);
    terminal.write("g");
    await expect(terminal.getByText("Global Commands")).toBeVisible(fast);
    await expect(terminal).toMatchSnapshot();
  });

  test("help window can be exited", async ({ terminal }) => {
    await startNexonChat(terminal);
    terminal.write("/help\r");
    await expect(terminal.getByText("Help Menu")).toBeVisible(fast);
    terminal.write("x");
    await expect(terminal.getByText("Help Menu")).not.toBeVisible(fast);
    await expect(terminal).toMatchSnapshot();
  });

  test("terminal resize works", async ({ terminal }) => {
    await startNexonChat(terminal);
    terminal.write("/help\r");
    await expect(terminal.getByText("Help Menu")).toBeVisible(fast);
    terminal.resize(60, 20);
    await expect(terminal.getByText("Help Menu")).toBeVisible(fast);
    // Wait for one of the last things to be drawn before screenshotting.
    await expect(terminal.getByText("[Contacts]")).toBeVisible(fast);
    await expect(terminal).toMatchSnapshot();
  });

  test("last message is shown when terminal gets smaller", async ({ terminal }) => {
    await startNexonChat(terminal);
    for (let i = 1; i <= 10; ++i) {
        terminal.write(`we're (${i}) writing some pretty long message here, this is message ${i}\r`);
    }
    await expect(terminal.getByText("message 10")).toBeVisible(fast);
    terminal.resize(60, 20);
    // slow, because resize can take a while
    // TODO(iphy): this should be fixed and changed to 10
    await expect(terminal.getByText("message 7")).toBeVisible(slow);
  });
});

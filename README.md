# DSE Starter · Trail Counter 1.0.0

Use this template to create a Lua mod for Dungeons of Dredmor. Copy [dse.json](dse.json) and [main.lua](main.lua), give your mod a unique ID and replace the sample behavior with your own.

The working example, **Trail Counter**, records moves and requests one zorkmid every fifth move. It shows how to subscribe to events, save a counter and check whether the game applied a reward. Its only permission is **player.gold**.

## First test

Install [DSE](https://github.com/mat148/DSE) and use a disposable character. Choose **Open folder**, create a folder called trail-counter and copy [dse.json](dse.json) and [main.lua](main.lua) directly into it. Select **Refresh**, review **Details**, enable Trail Counter alone and start monitoring at the main menu.

1. Move one tile at a time, pausing between steps. Watch Activity for the count and destination. Waiting in place should not increase the count.
2. On move five, look for a balance result or an explicit reason the request was refused. A queued request can still fail.
3. Save while connected after move seven. Wait for the checkpoint, stop and reload that save with DSE running. Three more recorded moves should reach ten. Check Activity if the checkpoint did not match.

## Make it yours

Copy the folder. Change the ID and display name in dse.json before refreshing, since duplicate IDs are blocked. Keep permissions limited to actions you actually call. To change the interval to three moves, replace `n % 5 == 0` with `n % 3 == 0` and update the description. Stop monitoring before editing and approve the changed package.

In main.lua, player.moved reads the stored counter with dse.get and writes it with dse.set. The modulo check controls when to request gold. The action.result handler logs the eventual outcome. If you add other actions, filter results by action before interpreting them as a gold balance.

Disable Trail Counter and refresh after moving its folder out of Mods. Gold already saved remains on the character. See the [Lua reference](https://github.com/mat148/DSE/blob/main/docs/MODDING.md) for limits and other events.

## Package from source

Use [DSE 0.38 alpha](https://github.com/mat148/DSE) with an independent backup and a disposable character. From this repository's root, create a ZIP with the following files at its top level. Use a fresh output file to avoid retaining old entries.

**Windows PowerShell**

```powershell
Compress-Archive -Path dse.json, main.lua, README.md -DestinationPath DSE-Starter-1.0.0.zip
```

**macOS or Linux**

```sh
zip -X DSE-Starter-1.0.0.zip dse.json main.lua README.md
```

In DSE select **Add ZIP**, choose `DSE-Starter-1.0.0.zip`, inspect **Details** and enable the package. Start monitoring at the main menu. To work from source instead, copy those same files into `Mods/trail-counter` and refresh. Keep just one installation per ID.

## Contributing

Keep changes scoped to this mod. Explain any new permission in your pull request. Test a fresh installation and a save/reload cycle. Report the DSE and game versions, DLC, platform and observed behavior. Keep personal data and game files out of the repository. For problems shared by multiple mods, see the [DSE contribution guide](https://github.com/mat148/DSE/blob/main/CONTRIBUTING.md).

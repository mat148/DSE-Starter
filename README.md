# DSE Starter 1.1.1

Use this two-file template to create a Lua mod for [Dredmor Script Extender](https://github.com/mat148/DSE). The template runs a silent example handler when DSE connects to a character. It requests no gameplay permissions and makes no changes to the character.

Change the ID before installing a second copy. Check the license before redistributing a derivative.

## Get the mod

Use **Add ZIP** with the package built below. Review **Details**, then enable the mod. The refresh icon beside the version checks GitHub tags, including prereleases.

See [DSE safety and reporting](https://github.com/mat148/DSE/blob/main/SECURITY.md).

## Create your mod

1. In DSE choose **Open folder**. Create a folder for your project, such as `my-first-mod`.
2. Keep [LICENSE](LICENSE) with your copy when redistributing the template or substantial portions of it. Copy [dse.json](dse.json) and [main.lua](main.lua) directly into that folder.
3. In dse.json set `id` to `my-first-mod`, choose a display name, and set `author` and `url` to your public name and GitHub repository URL, then update the version and description. Keep the permissions list empty until your mod needs a specific action.
4. In main.lua change the message to something recognizable. Keep the session.start handler for your first test.
5. Refresh DSE, enable your project and start monitoring at the main menu. Load a disposable character to run the handler silently.

## Add your first behavior

Choose an event from the [Lua API](https://github.com/mat148/DSE/blob/main/docs/MODDING.md). Add a handler that counts the event before introducing any changes to the game. Stop monitoring before editing, then refresh and re-enable the updated package. Use the [Arcane Workshop walkthrough](https://github.com/mat148/DSE-Arcane-Workshop/blob/main/WALKTHROUGH.md) for a complete playable example.

## Package from source

Use [DSE 0.39.1 alpha](https://github.com/mat148/DSE) with an independent backup and a disposable character. From this repository's root, create a ZIP with the following files at its top level. These commands package the unmodified template. For your project, change the ZIP name and include any declared artwork. Use a fresh output file to avoid retaining old entries.

**Windows PowerShell**

```powershell
Compress-Archive -Path dse.json, main.lua, README.md, LICENSE -DestinationPath DSE-Starter-1.1.1.zip
```

**macOS or Linux**

```sh
zip -X DSE-Starter-1.1.1.zip dse.json main.lua README.md LICENSE
```

In DSE select **Add ZIP**, choose `DSE-Starter-1.1.1.zip`, inspect **Details** and enable the package. Start monitoring at the main menu. To work from source instead, copy those same files into `Mods/dse-starter` and refresh. Keep just one installation per ID.

## Contributing

Keep changes scoped to this mod. Explain any new permission in your pull request. Test a fresh installation and a save/reload cycle. Report the DSE and game versions, DLC, platform and observed behavior. Keep personal data and game files out of the repository. For problems shared by multiple mods, see the [DSE contribution guide](https://github.com/mat148/DSE/blob/main/CONTRIBUTING.md).

## License

Original code and documentation are available under the [MIT License](LICENSE). Keep the copyright and license notice with copies or substantial portions of the software. Dungeons of Dredmor and third-party materials remain subject to their own terms.

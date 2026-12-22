# Godot notes

- Run each worker on its own project copy **and** its own user data folder (`APPDATA` on Windows,
  `XDG_DATA_HOME` on Linux), otherwise parallel tests share saves. `scripts/godot-test.sh` does this.
- `RenderingServer.frame_post_draw` never fires headless. Skip only the screenshot and list it as SKIPPED.
- A test can print green while a script error was swallowed. Also grep the log for `SCRIPT ERROR`.
- A script with no matching `.tscn` never runs. Add the scene or delete the script.
- Keep one audit that loads every script, so parse errors cannot hide.

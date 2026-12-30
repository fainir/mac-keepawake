# How to keep Claude Code running with your laptop closed

**Short answer:** closing the lid puts a laptop to sleep, and Claude Code stops with it until you open the lid again. To let it go on, do one of these:

1. Keep the Mac awake with the lid closed: [mac-keepawake](../README.md) does it by itself, `sudo pmset -a disablesleep 1` does it by hand.
2. Connect an external display, a keyboard and a mouse.
3. Run the work somewhere else: in the cloud with `claude --cloud "your task"`, or on a server.

`caffeinate` and the **Keep computer awake** switch in the Claude desktop app do not help with a closed lid. They stop the sleep that comes from being idle, not the sleep that comes from closing the lid.

All of this is true for Codex, a build, a download or any other long job as well.

## Which way fits

| Way | Goes on with the lid closed? | Works with | Good for |
|---|---|---|---|
| `caffeinate -i claude` | No | Your own files and logins | A long run with the lid open |
| **Keep computer awake** in the Claude desktop app | [No](https://code.claude.com/docs/en/desktop-scheduled-tasks) | Your own files and logins | The desktop app and its scheduled tasks, lid open |
| External display, keyboard and mouse | [Yes](https://support.apple.com/guide/macbook-pro/connect-an-external-display-apd8cdd74f57/mac) | Your own files and logins | Working at a desk |
| mac-keepawake | Yes: by itself on power, with one command on battery | Your own files and logins | Closing the lid and walking away, or steering from a phone |
| `claude --cloud "your task"` | [Yes, the laptop can be off](https://code.claude.com/docs/en/claude-code-on-the-web) | A copy of your repository, so push first | A task that needs only the code |
| Claude Code in `tmux` on a server | Yes, the laptop can be off | What is on the server | Jobs you run again and again |

## On a Mac, without an external monitor

```bash
brew install fainir/tap/mac-keepawake
mac-keepawake-install      # once; asks for your password
```

- **Plugged in:** start Claude Code and close the lid. There is nothing else to do.
- **On battery:** run `keepawake` in a second terminal window, then close the lid. Ctrl+C ends it.
- **Check it before you rely on it:** `pmset -g | grep SleepDisabled` has to print `1`.

Read [what it changes on your Mac](../README.md#what-it-changes-on-your-mac) first. While it is plugged in, the Mac no longer sleeps or locks by itself. A closed laptop that works gets warm, so leave it on a desk and never in a bag.

To do it once without installing anything, run `sudo pmset -a disablesleep 1`, and `sudo pmset -a disablesleep 0` when the job is done. [What that setting does, and how to undo it](pmset-disablesleep.md).

## Letting it run overnight

An awake Mac is half of it. Before you close the lid:

- **Nothing may wait for you.** Claude Code waits at a permission question until someone answers. Pick the [permission mode](https://code.claude.com/docs/en/permission-modes) that fits the job, or answer from your phone with [Remote Control](https://code.claude.com/docs/en/remote-control). Remote Control talks to the session on your Mac, so the Mac has to stay awake for that too.
- **Give it an end it can check.** With [`/goal`](https://code.claude.com/docs/en/goal), for example `/goal all tests in test/auth pass`, Claude starts another turn until the condition holds. If it often stops too early on ordinary requests, the free plugin [flipback](https://github.com/fainir/flipback) sends it back to finish.
- **Plug in.** With sleep off, a Mac on battery keeps draining, also with the lid closed.

## "Your computer went to sleep mid-response"

```text
API Error: Your computer went to sleep mid-response. The response above may be incomplete.
```

The laptop went to sleep while an answer was coming in. Claude Code keeps what was finished. Reply with `continue` and it goes on ([error reference](https://code.claude.com/docs/en/errors#the-response-above-may-be-incomplete)). To keep it from happening again, use one of the ways above.

`Connection lost while your computer was asleep` comes from the same cause at an earlier moment. Claude Code repeats that request by itself.

## Codex

Codex has a setting of its own, experimental and off by default. In `~/.codex/config.toml`:

```toml
[features]
prevent_idle_sleep = true
```

It keeps the machine from sleeping [while a turn is running](https://learn.chatgpt.com/docs/config-file/config-reference). As its name says, that is about idle sleep. For a closed lid, use one of the ways above.

## Windows and Linux laptops

The rule is the same, the switch is somewhere else.

**Windows:** the setting is called [lid switch close action](https://learn.microsoft.com/en-us/windows-hardware/customize/power-settings/power-button-and-lid-settings-lid-switch-close-action). `0` does nothing, `1` is sleep. For the current power plan while plugged in:

```powershell
powercfg /setacvalueindex SCHEME_CURRENT SUB_BUTTONS LIDACTION 0
powercfg /setactive SCHEME_CURRENT
```

**Linux with systemd:** set `HandleLidSwitch=ignore` in [`logind.conf`](https://www.freedesktop.org/software/systemd/man/latest/logind.conf.html) and restart. A desktop such as GNOME or KDE can take the lid over with a setting of its own, so look there too.

---

[mac-keepawake](../README.md) is free and open source (MIT). Something here is wrong or out of date? [Open an issue](https://github.com/fainir/mac-keepawake/issues/new).

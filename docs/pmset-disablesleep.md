# What `sudo pmset -a disablesleep 1` does, and how to undo it

**Short answer:** it switches sleep off for the whole Mac, also with the lid closed, on power and on battery. It stays that way until you switch it back:

```bash
sudo pmset -a disablesleep 0
```

To see which of the two is on (no password needed):

```bash
pmset -g | grep SleepDisabled     # 1 = the Mac does not sleep, 0 = normal
```

## What to know before you use it

- **The lid no longer matters.** Close it and the Mac goes on working, with no external monitor. This is the one setting that does that.
- **The screen is a separate thing.** The display still goes dark and locks after its usual time. `sudo pmset -c displaysleep 0` changes that while the Mac is plugged in.
- **On battery it keeps draining,** lid closed or not. Plug in for a long job.
- **Heat.** A closed Mac that works gets warm. Leave it on a desk, never in a bag.
- **Check it again after a restart.** Apple does not say anywhere whether it survives one.
- **It is not in the manual.** `man pmset` does not mention `disablesleep` (looked up on macOS 27.3), so Apple can change it without notice.

## Does `caffeinate` keep a Mac awake with the lid closed?

No, do not count on it.

- `caffeinate -i` holds off idle sleep. Apple names closing the lid as one of the things that [can still put the Mac to sleep](https://developer.apple.com/documentation/iokit/kiopmassertiontypepreventuseridlesystemsleep).
- `caffeinate -s` works on power only, and it asks for a hold (`PreventSystemSleep`) that Apple's own header file marks as deprecated and not supported.
- `caffeinate -d` keeps the display on. It says nothing about the lid.

You can see what is holding your Mac awake with `pmset -g assertions`.

| | Idle | Lid closed | Ends |
|---|---|---|---|
| `caffeinate -i <command>` | stays awake | sleeps | when the command ends |
| `sudo pmset -a disablesleep 1` | stays awake | stays awake | when you set it back to `0` |
| [mac-keepawake](../README.md) | stays awake on power | stays awake on power | by itself when you unplug |

## Let it switch by itself

The trouble with `disablesleep 1` is forgetting to switch it back. [mac-keepawake](../README.md) sets it to `1` when you plug the Mac in and back to `0` on battery. The `keepawake` command holds it on battery until you press Ctrl+C. It also turns the backlight down while the lid is shut, and puts your old settings back when you uninstall it.

```bash
brew install fainir/tap/mac-keepawake
mac-keepawake-install      # once; asks for your password
```

Read [what it changes on your Mac](../README.md#what-it-changes-on-your-mac) first.

## My Mac does not sleep any more

1. Run `sudo pmset -a disablesleep 0`.
2. Check that `pmset -g | grep SleepDisabled` prints `0`.
3. If the Mac still stays awake, `pmset -g assertions` lists the programs that keep it awake.

See also: [how to keep Claude Code running with your laptop closed](claude-code-laptop-closed.md).

# SSBM Phillip Launcher

**Practice Super Smash Bros. Melee against Phillip**, the AI bots from
[slippi-ai](https://github.com/vladfi1/slippi-ai) by vladfi1: on your PC, or from a real Wii and CRT
with [SlippWii](https://github.com/2gifts/SlippWii). Pick a bot, press Start, play.

![SSBM Phillip Launcher](docs/screenshot-pc.png)

> SSBM Phillip Launcher is an unofficial, free and open-source launcher. It is not made by or
> affiliated with vladfi1, Project Slippi or Nintendo. The bots are vladfi1's; the launcher only
> downloads and runs them for you.

## What you need

- A Windows 10 or 11 PC.
- [Slippi Launcher](https://slippi.gg), set up with your Melee NTSC 1.02 ISO. (Open it and click
  **Play** once.) The bot plays in Slippi's Dolphin, Stable or Beta: whichever Slippi Launcher is
  set to.
- To play from a Wii: [SlippWii](https://github.com/2gifts/SlippWii) on the Wii, and a second, free
  Slippi account for the bot (see below).

## Install

1. Download **`SSBMPhillipLauncher-Setup-x.y.z.exe`** from
   [Releases](https://github.com/2gifts/SSBMPhillipLauncher/releases/latest) and run it.
2. Windows may say *"Windows protected your PC"*: the installer isn't signed. Click **More info**,
   then **Run anyway**.
3. Open **SSBM Phillip Launcher** from the Start menu or your desktop.

No admin rights needed. (Prefer no installer? The release also has a portable zip: extract it and
run `SSBM Phillip Launcher.exe`.)

## Pick a bot

The list on the left has every published bot:

- **Difficulty levels**, Bronze to **Super Grandmaster** (the strongest): one bot that plays 18
  characters. Choose its character under *Bot plays as*.
- **Character specialists**, such as *Fox vs Marth* or *Falco ditto*: trained for one matchup. Use
  *You play* to find the ones trained against your character.

A bot downloads the first time you start it (20 to 200 MB). To get them all at once, click
**Download all** under the list: you can keep playing while they download. Every bot has a human-like reaction
time of 18 to 24 frames, so it won't react inhumanly fast.

## Play on this PC

1. Choose **On this PC**, and the port your controller is in.
2. Press **Start**. Dolphin opens at the character screen.
3. In Dolphin, pick your character, press Start, and pick the stage. The bot picks its own
   character.

Your controller works as it does in your own Slippi Dolphin. No Slippi account or internet needed.

Close your own Slippi Dolphin first: only one can be open while the bot plays. (The launcher
offers to close it for you.)

## Play from your Wii (or another PC) over Slippi Direct

![Over Slippi Direct](docs/screenshot-direct.png)

The bot runs on your PC and plays you online, like any Slippi opponent.

1. Choose **Over Slippi Direct**, and type **your connect code**: the one your Wii (or other PC)
   plays with.
2. **The bot needs its own Slippi account**, a different one from yours. You can't search for
   yourself. Click **Set up** next to *Bot's account* and follow the steps:
   - In Slippi Launcher, log out and create a new free account (any name, like "MyPhillip").
   - Click **Use Slippi Launcher's account**.
   - Log back in to your own account in Slippi Launcher.

   You only do this once: the launcher keeps the bot's login on this PC.
3. Press **Start**. When the green **Ready!** box shows, go to **Online Play → Direct** on your Wii
   and enter the bot's code shown there.

The bot searches for you again after every game. On the Wii, SlippWii plays the bot smoothly: the
bot sends its inputs early, so your Wii doesn't wait on it.

**Please use Direct only.** Never bring bots to Slippi's Ranked or Unranked: that's vladfi1's and
the Slippi community's rule.

## Settings (⚙)

- **Melee ISO**: leave empty to use Slippi Launcher's.
- **Bot's stage pick** (over Slippi Direct): Battlefield by default. Bots play Pokémon Stadium
  poorly.
- **Over Slippi Direct**: save replays, minimize the bot's Dolphin, and the bot's input delay. The
  default of 15 frames gives the smoothest online games and doesn't change your own delay.

## Problems?

- **The yellow box says something is missing:** do what it says (install Slippi Launcher, or set
  your ISO), then come back.
- **"Slippi Dolphin is open" / the bot is stuck before the character screen:** close every other
  Slippi Dolphin window (yours, or one a bot or tool opened), then press Stop and Start again.
- **Dolphin says "Required update available":** open Slippi Launcher and let it update Dolphin,
  then press Stop and Start again. The launcher uses the Dolphin of the release channel Slippi
  Launcher is set to (*Settings → Netplay Dolphin Release Channel*).
- **"That is your account":** the bot needs a second Slippi account (see above).
- Anything else: [open an issue](https://github.com/2gifts/SSBMPhillipLauncher/issues) with the log
  (**Show log** in the app, or the newest file in `%LOCALAPPDATA%\SSBMPhillipLauncher\logs`).

## Credits

- **Phillip / slippi-ai** by [vladfi1](https://github.com/vladfi1): the bots and everything that
  runs them. Watch it play on [twitch.tv/x_pilot](https://twitch.tv/x_pilot).
- **libmelee** by altf4 and vladfi1, and **Slippi** by Project Slippi.
- Licence: MIT (see [LICENSE](LICENSE)); the bundled libraries and their licences are in
  [THIRD_PARTY.md](THIRD_PARTY.md) and [licenses](licenses).

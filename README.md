# spicetify-hd-cover

A tiny [Spicetify](https://spicetify.app) extension that makes the **now-playing cover art sharp** in themes that enlarge it — like the spinning disc in **StarryNight** — plus a small Windows task that **reapplies Spicetify automatically after every Spotify update**.

## The problem

Spotify loads the now-playing cover in the bottom bar at **64 px**. Some themes (for example [StarryNight](https://github.com/spicetify/spicetify-themes/tree/master/StarryNight)) stretch that image to 220 px or more, so it looks blurry and pixelated.

this is fucking annoying but i made a solution

`hd-cover.js` asks Spotify for the large cover of the current track (`image_xlarge_url`, 640 px) and swaps it in. It works with any theme, and it doesn't modify the theme itself.

## Install (Windows)

Requirements: Spotify from [spotify.com](https://www.spotify.com/download) (not the Microsoft Store) and [Spicetify](https://spicetify.app) already installed.

Open PowerShell (no admin needed) and paste:

```powershell
iwr -useb https://raw.githubusercontent.com/dd-ttt/spicetify-hd-cover/main/install.ps1 | iex
```

This will:

1. download `hd-cover.js` into your Spicetify `Extensions` folder and enable it;
2. create a scheduled task, **"Spicetify auto"**, that checks every 15 minutes whether Spotify has updated and, if so, runs `spicetify backup apply`.

### Manual install

1. Copy `hd-cover.js` to `%APPDATA%\spicetify\Extensions\`
2. Run:
   ```powershell
   spicetify config extensions hd-cover.js
   spicetify apply
   ```

## How auto-reapply works

When Spicetify is applied, Spotify's `Apps\xpui.spa` file is unpacked and removed. A Spotify update puts it back. The task looks for that file and, if it's there, runs `spicetify backup apply`. Each run that reapplies is logged in `%LOCALAPPDATA%\spicetify-auto\log.txt`.

> If a brand-new Spotify version isn't supported by Spicetify yet, wait for a Spicetify update and run `spicetify update`.

## Uninstall

```powershell
iwr -useb https://raw.githubusercontent.com/dd-ttt/spicetify-hd-cover/main/uninstall.ps1 | iex
```

## Credits

- [Spicetify](https://github.com/spicetify/cli)
- [StarryNight theme](https://github.com/spicetify/spicetify-themes/tree/master/StarryNight) by b-chen00

## License

[MIT](LICENSE)

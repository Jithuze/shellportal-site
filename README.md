# ShellPortal

An SSH terminal for Ubuntu with saved client profiles, SFTP, port forwarding and auto-reconnect.

This project is the download page, published with GitHub Pages.

## Install

Download `shellportal.deb`, open a terminal in that folder and run:

```bash
sudo apt install ./shellportal.deb
```

To update, quit ShellPortal and install the newer file the same way. Your servers and settings are kept.

## Publish a new version

```bash
./update.sh
git add .
git commit -m "Update ShellPortal"
git push
```

`update.sh` copies the newest installer into `docs/` and updates the version, size and checksum on the page.

## Files

- `docs/`: the website. Everything in it is public.
- `update.sh`: puts a new installer on the page

The page uses the Red Hat Text and Red Hat Mono fonts (SIL Open Font License, `docs/fonts/LICENSE.txt`).

## Developer

Abijith Madhav A, code.jithuze@gmail.com

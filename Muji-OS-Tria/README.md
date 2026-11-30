# Muji OS Tria — MJN Systems

A fresh visual rebuild baseline: Debian 13 (Trixie), XFCE, Plank bottom-centered dock, white workspace, soft cool-white gradient wallpaper, navy typography, cyan interaction accents and restrained Tria yellow.

## Brand artwork
The Tria logo artwork and MJN Systems artwork are kept as supplied. They are not redrawn or recolored. The wallpaper uses a white base and the provided Tria logo artwork with the MJN Systems logo below it.

## Cloud build on GitHub
1. Create a GitHub repository and upload the contents of this folder, keeping all paths.
2. Open **Actions** → **Build Muji OS Tria** → **Run workflow**.
3. Wait for the Debian Trixie container build on GitHub's runner.
4. Download the **Muji-OS-Tria-ISO** artifact from the completed run.
5. After testing, push a version tag to publish a GitHub Release attachment.

The workflow uses Docker on the GitHub-hosted runner. You do not need WSL, Linux, a VM or local compilation.


## Desktop design
- Plank centered at the bottom, with zoom hover.
- Slim XFCE panel for system tray, clock and Show Desktop.
- GTK3 light theme with rounded controls and subtle cool gradients.
- Picom shadows and optional dual-kawase blur (X11/compositor dependent).
- White wallpaper/login/installer styling; navy, cyan and yellow accents.

## Engineering status
This repository is an unvalidated cloud-build baseline, not a certified or tested finished OS. Calamares partitioning, installation modules, bootloader handoff, Secure Boot, live-session persistence, network/firmware and hardware compatibility must be tested. The installer settings are a branded configuration starter and may need adjustments to match the installed Calamares modules. A build's package versions and ISO size change with Debian repositories. Do not install on a machine with important data before testing in a disposable environment and confirming the partition choices.

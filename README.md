![Classic ODE Sunset Banner](assets/sunset_banner.gif)

# Classic ODE & Flashcart Sunset & Aqua Blue Suite

One-click PowerShell SD card builders, native 256x192 & 320x240 Sunset/Aqua artwork, and beginner setup guides for **Nintendo DS / DSi (Unlaunch + R4)**, **PlayStation 1 (xStation / FreePSXBoot)**, **SEGA Saturn (Saroo / Fenrir)**, and **EverDrive / EZ-Flash** cartridge hardware.

Read **[COMPLETE_MASTER_GUIDE.md](COMPLETE_MASTER_GUIDE.md)** for full step-by-step instructions.

## Quick Start
.\scripts\deploy_classic_ode.ps1 -Target dsi -Drive E: *(supports dsi, 
4, ps1_xstation, saturn_saroo, everdrive)*.


## Universal Zero-Data, Zero-Admin Console Streaming
See [ZERO_DATA_TRANSFER_METHODS.md](ZERO_DATA_TRANSFER_METHODS.md) and run `ZeroData-Universal-Streamer.ps1` (global alias `stream`) to deduplicate files by SHA-256 and stream them over an offline hotspot without Admin rights.







## Wireless Over-The-Air (OTA) Firmware & Homebrew Updates (`update`)
Update custom firmware and core receiver apps wirelessly over your local Wi-Fi or 2.4 GHz Windows Mobile Hotspot **without removing SD cards** and **without affecting installed games, saves, or themes**:

1. **Open the FTP receiver on your console:**
   - **Nintendo 3DS / 2DS:** Launch **ftpd** (port `5000`).
   - **Nintendo Switch:** Open **DBI** -> **Run FTP server** (port `6000`).
   - **PS Vita:** Open **VitaShell** and press **Select** (port `1337`).
2. **Run `update` in PowerShell:**
   ```powershell
   update                 # Auto-detects any active console on your hotspot/LAN and updates CFW
   update -Console 3DS    # Targets Nintendo 3DS (updates Luma3DS boot.firm & boot.3dsx)
   update -Console Switch # Targets Nintendo Switch (updates Atmosphere)
   update -Console Vita   # Targets PS Vita (stages latest VitaShell.vpk)
   ```
3. **Reboot the console:** Your games, save data, and Home Menu layout remain 100% untouched.

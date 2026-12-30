<div align="center">

# 🎮 RedMagic Game Space Custom Mode

**Magisk / KernelSU module that brings the hidden Custom performance mode back to RedMagic 11 Pro Game Space**

[![Android](https://img.shields.io/badge/Android-16-3DDC84?style=for-the-badge&logo=android&logoColor=white)](#)
[![Device](https://img.shields.io/badge/Device-RedMagic%2011%20Pro%20(NX809J)-FF6C37?style=for-the-badge&logo=qualcomm&logoColor=white)](#)
[![Status](https://img.shields.io/badge/Status-Active%20%2F%20Working-brightgreen?style=for-the-badge)](#)
[![Stack](https://img.shields.io/badge/Stack-Magisk%20%2F%20KernelSU-blueviolet?style=for-the-badge)](#)
[![Version](https://img.shields.io/badge/Version-1.0-8A2BE2?style=for-the-badge)](#)
[![Author](https://img.shields.io/badge/Author-Clenix%20%2F%20Kahraman-111827?style=for-the-badge)](https://github.com/KahramanEdit)

</div>

---

## 📌 Overview

**RedMagic Game Space Custom Mode** is a small **Magisk / KernelSU module** for **RedMagic 11 Pro (NX809J, Android 16)**.

The stock firmware ships a fourth performance profile next to **Eco / Balance / Rise** — but the firmware
keeps it switched off on this build, so the Game Space panel only ever shows three. This module turns the
shipped profile on so it shows up in the panel again.

The custom profile is **Özel / Custom** and sits next to Eco, Balance and Rise in the in-game performance panel.

---

## 🔄 Version

**Version:** `1.0 — First release`

### Release Notes (v1.0)

```text
- Turns the firmware's built-in Custom performance profile on at boot
- Panel now shows Özel / Custom next to Eco, Balance and Rise
- Verified on device: RedMagic 11 Pro, REDMAGICOS 11.0.18_GB
```

---

## 🎯 Why I Built This

On REDMAGICOS 11.0.18_GB the game performance panel offers **Eco**, **Balance** and **Rise** — the Custom
slot that exists in the firmware's own UI resources never appears.

Setting the flag by hand only works for a moment: the framework reads the feature state **once at boot**
and then serves the cached value to every app, so killing the Game Space processes does not bring the
profile back. That is why this has to be a boot-time module and not a manual command.

Theory is one thing, behaviour is another — the feature had to be proven against the live device before
anything was wired up.

---

## ⚙️ How It Works

The module writes the firmware feature flag **before the Android framework initialises**, and re-applies it
once the boot completes as a safety net. Because the value is correct before the framework ever reads it,
the cached state is correct too and the Custom profile is exposed to Game Space.

| Stage | What it does |
|---|---|
| Early boot | Sets the feature flag before the framework starts |
| Boot completed | Re-applies the same flag 5 seconds after `sys.boot_completed` |
| Rest of the boot | Does nothing — no daemon, no loop, no watchdog |

The exact property and the script contents live inside the module ZIP.

### Ruled out

| Item | Verdict |
|---|---|
| Changing the value at runtime | ❌ the framework caches the feature state at boot; a runtime change is ignored |
| Killing Game Space / Game Assist processes | ❌ the cache lives in the system server, not in the apps |
| A separate "custom mode" feature switch | 🗑️ absent — the shipped one is reused |
| Editing the performance tuning tables | ❌ not needed, the profile is already complete in the firmware |
| Panel position overlay | ❌ cosmetic only, not required for the profile to appear |

---

## ✨ Key Features

| Feature | Description |
|---|---|
| **Custom profile** | Özel / Custom appears in the in-game performance panel |
| **Zero runtime cost** | Two one-shot writes, no daemon |
| **No system files touched** | Only a boot-time property is set |
| **Trivial to remove** | Delete the module folder, reboot |
| **Tested on device** | Verified on RedMagic 11 Pro, REDMAGICOS 11.0.18_GB |
| **Companion APK** | Optional LSPosed module that removes two leftover blemishes of the hidden profile |

---

## 🚀 Installation

### 1. Install

Download the ZIP from the Releases page, then in **Magisk / KernelSU Manager**:

1. Modules → **Install from storage**
2. Pick `RedMagic-GameSpace-CustomMode-v1.0.zip`
3. **Reboot** (required — the flag has to be set before the framework starts)

### 2. Verify

Open Game Space → start a game → open the performance panel. **Özel / Custom** should be listed next to
Eco, Balance and Rise.

To confirm the module unpacked correctly:

```bash
su -c "ls /data/adb/modules/redmagic_zperf_custommode_boot"
```

### 3. Companion APK (optional)

Turning the hidden profile on also exposes two gaps the firmware left behind on this build:

- opening the **settings panel** while Özel / Custom is active closes Game Space instead of showing the tuning page;
- in **landscape**, the four mode buttons drift out of place.

`GameSpaceCustomFix-v1.0.apk` is a small **LSPosed** module that closes both gaps without touching any
system file. It only acts on the Game Space and Game Assist processes.

1. Install the APK (release asset or the copy in this repository).
2. LSPosed Manager → enable **GameSpace Custom Fix**.
3. Scope: **Game Space** + **Game Assist**.
4. Reboot.

---

## 📂 Repository Structure

```text
RedMagic-GameSpace-CustomMode/
├── module.prop
├── system.prop
├── post-fs-data.sh
├── service.sh
├── GameSpaceCustomFix-v1.0.apk
├── LICENSE
└── README.md
```

---

## 🛠️ Context

```text
Device:    RedMagic 11 Pro (NX809J) · Android 16
SoC:       Snapdragon 8 Elite Gen 5 (SM8850)
Root:      Magisk / KernelSU + Zygisk
Tested:    REDMAGICOS 11.0.18_GB
```

---

## ⚠️ Disclaimer & No Liability

**Use at your own risk.**

The developer accepts **NO responsibility** for bootloops, broken system apps, lost data, voided warranties, bans in anti-cheat games, or other consequences. The module only sets a boot-time feature flag, but it does touch the boot stage — always keep a working module-disable method available (e.g. Magisk Safe Mode or `touch /data/adb/modules/redmagic_zperf_custommode_boot/disable` while booted in recovery).

> ⚠️ **Note:** A fourth performance profile exposes a mode the manufacturer chose not to offer on this
> build. Expect extra heat and battery drain while it is active — that is the nature of the profile, not a bug.

---

**Author:** Clenix / Kahraman ([KahramanEdit](https://github.com/KahramanEdit))
*Built on-device in Termux ARM64*

**Repository:** https://github.com/KahramanEdit/RedMagic-GameSpace-CustomMode

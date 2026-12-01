# 🕷️ Spider-Man Windows Folder Icon Pack

A complete, baseline-aligned **19-icon Windows 10/11 folder customization pack** featuring multi-resolution `.ico` files (7 native RGBA layers from `16×16` to `256×256`), transparent `.png` assets, and automated Windows setup scripts.

![Spider-Man Folder Icon Pack Preview](./preview.png)

## ✨ Features
- **True Multi-Resolution `.ico` Files:** Every icon embeds `256×256`, `128×128`, `64×64`, `48×48`, `32×32`, `24×24`, and `16×16` 32-bit RGBA layers for crisp rendering in Windows Explorer across Details, List, Medium, Large, and Extra-Large views.
- **Native Baseline Alignment:** Pre-aligned to match standard Windows Explorer folder proportions without clipping or floating.
- **4 Distinct Style Collections (19 Icons Total):**
  - `01_Original_HD_Set` — Classic 2D, 3D Open with Files, 3D Half-Open, Textured 2D
  - `02_2D_Flat_Styles` — Standard Closed, Open with Documents, Zip Archive, Shortcut/Network, Empty Back Flap
  - `03_3D_Perspective` — Closed 3D (Right), Open 3D with Files, Angled Left 3D, Open Full Perspective, Compact/Taskbar 3D
  - `04_Specialty_Modern_OS` — Webbed Variant, Fluent Glassmorphic, Selected State Glow, Cyber Carbon Fiber, Spider-Suit Texture
- **Dynamic Empty vs. Full Automation:** Includes PowerShell and Registry scripts to assign different icons to empty folders vs. populated folders automatically.

---

## 🚀 Quick Installation

> **Important:** Extract or clone this repository to a **permanent location** on your drive (for example, `C:\Icons\spiderman-windows-folder-icons\`) before applying icons. Moving or deleting the folder afterward will cause Windows to lose the icon paths.

### Option 1: Change System-Wide Default Folders (Windows 10 & 11)
Replaces the default yellow folder icon globally across Windows Explorer:
1. Open the `scripts/` folder.
2. Right-click **`Apply_Global_System_Icons.bat`** and select **Run as administrator**.
3. Choose between **2D Flat** or **3D Perspective** styles when prompted. File Explorer will automatically refresh its icon cache.

### Option 2: Auto-Assign Icons Based on Empty vs. Non-Empty Folders
Scans your user directories (`Desktop`, `Documents`, `Downloads`, `Pictures`, `Music`, `Videos`) and applies:
- **Empty folders**  `05_Empty_Back_Flap.ico` (or `01_Closed_3D_Angled_Right.ico`)
- **Folders with files**  `02_Open_With_Documents.ico` (or `02_Open_3D_With_Files.ico`)

Run **`scripts/Apply_By_Folder_Content.ps1`** in PowerShell:
```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\scripts\Apply_By_Folder_Content.ps1
```

### Option 3: Single Folder Customization (Drag & Drop or Manual)
- **Drag & Drop:** Drag any folder directly onto `scripts/Apply_Single_Folder.bat` and pick an icon number (1-19).
- **Manual:** Right-click any folder -> Properties -> Customize -> Change Icon... -> Browse... and select any `.ico` file inside `ICO_Windows_Icons/`.

---

## 🔄 How to Revert to Default Windows Icons
To undo all global Registry and desktop.ini customizations and restore the stock yellow Windows folder icons, right-click `scripts/Revert_Default_Icons.bat` and select **Run as administrator**.

## 📝 Disclaimer
This is an unofficial fan-made desktop customization project. Spider-Man and all related emblems are trademarks of Marvel Characters, Inc.

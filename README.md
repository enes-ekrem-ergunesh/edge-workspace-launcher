# 🧭 Edge Workspace Launcher

A simple Bash script that lets you open Microsoft Edge workspaces directly from the terminal — with optional flags for GPU disabling, background mode, and automatic new tab creation.

---

## 🚀 Features

- Launch any Edge workspace by name
- Supports multiple profiles
- Auto-installs jq if missing
- Optional:
  - Disable GPU rendering
  - Run in background
  - Open a new tab or custom URL

---

## 📦 Installation

Clone the repository:
```bash
git clone https://github.com/<your-username>/edge-workspace-launcher.git
cd edge-workspace-launcher
chmod +x edge-workspace.sh
```

(Optional) Move it to your PATH for global use:
```bash
sudo mv edge-workspace.sh /usr/local/bin/edgews
```

Now you can run it anywhere with:
```bash
edgews "Workspace Name" "Profile Name"
```

---

## ⚙️ Usage

```bash
./edge-workspace.sh <workspace_name> [profile_name]
```

### Examples
```bash
# Using default profile
./edge-workspace.sh "My Workspace"

# Using a specific profile
./edge-workspace.sh "My Workspace" "Profile 1"
```

---

## 🧩 Finding Your Profile Name

Profiles are stored in `~/.config/microsoft-edge/`

Typical names:
- Default (main profile)
- Profile 1
- Profile 2

You can check the folder names directly:
```bash
ls ~/.config/microsoft-edge/
```

---

## 🌐 Opening a New Tab (Optional)

In the script’s config section:
```bash
NEW_TAB=true
NEW_TAB_URL="edge://newtab" # Opens Edge's default New Tab page 
```

Or set a custom URL:
```bash
NEW_TAB_URL="https://example.com"
```

---

## 🧠 Example Output
```bash
$ ./edge-workspace.sh "My Workspace" "Profile 1"
🚀 Launching workspace "My Workspace"
   → Profile: Profile 1
   → ID: 35as532d-m4f2-8341-9g4s-zb1234h5j6k7
   → GPU disabled: true
   → Background: true
```

---

## 🛠 Requirements
- Linux with Microsoft Edge installed
- jq (auto-installed if missing)

---

## 💡 Tip
You can add an alias to your shell for quick access:
```bash
alias edgews="bash /path/to/edge-workspace-launcher/edge-workspace.sh"
```

Then simply run:
```bash
edgews "Workspace Name"
```

---

🧑‍💻 Created by  [Enes Ekrem Ergunesh](https://github.com/enes-ekrem-ergunesh)

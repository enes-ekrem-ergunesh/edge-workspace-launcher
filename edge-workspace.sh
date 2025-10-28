#!/bin/bash

# === CONFIGURATION ===
DISABLE_GPU=true
RUN_IN_BACKGROUND=true
NEW_TAB=false
NEW_TAB_URL="edge://newtab"  # default UI-style new tab (change if desired)

# --- Read arguments ---
WORKSPACE_NAME="$1"
PROFILE_NAME="${2:-Default}"  # default to "Default" if not given

# --- Validate arguments ---
if [[ -z "$WORKSPACE_NAME" ]]; then
  echo "Usage: $0 <workspace_name> [profile_name]"
  exit 1
fi

CACHE_PATH="$HOME/.config/microsoft-edge/$PROFILE_NAME/Workspaces/WorkspacesCache"

# --- Check if jq is installed ---
if ! command -v jq >/dev/null 2>&1; then
  echo "jq not found. Installing..."
  if command -v apt >/dev/null 2>&1; then
    sudo apt update && sudo apt install -y jq
  elif command -v dnf >/dev/null 2>&1; then
    sudo dnf install -y jq
  elif command -v pacman >/dev/null 2>&1; then
    sudo pacman -Sy jq --noconfirm
  else
    echo "Error: package manager not supported. Please install jq manually."
    exit 1
  fi
fi

# --- Read workspace ID ---
workspace_id=$(jq -r --arg name "$WORKSPACE_NAME" '.workspaces[] | select(.name == $name) | .id' "$CACHE_PATH" 2>/dev/null)

# --- Check if found ---
if [[ -n "$workspace_id" && "$workspace_id" != "null" ]]; then

  # --- Build the base launch command ---
  CMD="microsoft-edge --profile-directory=\"$PROFILE_NAME\" --launch-workspace=\"$workspace_id\""

  # Disable GPU if flag is true
  if [[ "$DISABLE_GPU" == true ]]; then
    CMD+=" --disable-gpu"
  fi

  # --- Add new tab if requested ---
  if [[ "$NEW_TAB" == true ]]; then
    if [[ -n "$NEW_TAB_URL" ]]; then
      CMD+=" \"$NEW_TAB_URL\""
    else
      CMD+=" about:blank"
    fi
  fi

  # Run in background if flag is true
  if [[ "$RUN_IN_BACKGROUND" == true ]]; then
    CMD+=" >/dev/null 2>&1 &"
  fi

  echo "🚀 Launching workspace \"$WORKSPACE_NAME\""
  echo "   → Profile: $PROFILE_NAME"
  echo "   → ID: $workspace_id"
  echo "   → GPU disabled: $DISABLE_GPU"
  echo "   → Background: $RUN_IN_BACKGROUND"

  eval "$CMD"
else
  echo "❌ No workspace found with name '$WORKSPACE_NAME'"
  exit 1
fi

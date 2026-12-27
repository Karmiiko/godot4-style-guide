#!/bin/bash

# ============================================================================
# Godot 4 Project Directory Setup Script
# Based on Unreal Engine 5 best practices mapping
# ============================================================================

# Configuration
PROJECT_DIR=$1

if [ ! -d "${PROJECT_DIR}" ]; then
    echo "Not a valid Godot Project Directory"
    exit 1
fi

# ============================================================================
# Function: Create Single Directory
# Usage: mkdir_directories(project_dir dir_path)
# ============================================================================
mkdir_directories() {
    local project_root="$1"
    local dir_path="$2"
    mkdir -p "${project_root}/${dir_path}"
}

echo "Creating Godot 4 directory structure in: ${PROJECT_DIR}"
echo ""

# You may not need all of these, but folders are cheap

# ========================================================================
# addons/ - addons directory
# ========================================================================
echo "Creating addons/ directory..."
mkdir_directories "${PROJECT_DIR}" "addons"

# ========================================================================
# art/ - art assets
# ========================================================================
# ------------------------------------------------------------------------
# art/animations - art animations directory
# ------------------------------------------------------------------------
echo "Creating art/animations/ directory..."
mkdir_directories "${PROJECT_DIR}" "art/animations"

# ------------------------------------------------------------------------
# art/characters - art characters assets directory
# ------------------------------------------------------------------------
echo "Creating art/characters/common directory..."
mkdir_directories "${PROJECT_DIR}" "art/characters/common"

# ------------------------------------------------------------------------
# art/environment - art environment assets directory
# ------------------------------------------------------------------------
echo "Creating art/environment/ambient/ directory..."
mkdir_directories "${PROJECT_DIR}" "art/environment/ambient"

echo "Creating art/environment/foliage directory..."
mkdir_directories "${PROJECT_DIR}" "art/environment/foliage"

echo "Creating art/environment/rocks/ directory..."
mkdir_directories "${PROJECT_DIR}" "art/environment/rocks"

echo "Creating art/environment/trees/ directory..."
mkdir_directories "${PROJECT_DIR}" "art/environment/trees"

# ========================================================================
# core/ - core directory
# ========================================================================
# ------------------------------------------------------------------------
# core/ai - core ai directory
# ------------------------------------------------------------------------
echo "Creating core/ai/actions/ directory..."
mkdir_directories "${PROJECT_DIR}" "core/ai/actions"

echo "Creating core/ai/blackboard/ directory..."
mkdir_directories "${PROJECT_DIR}" "core/ai/blackboard"

echo "Creating core/ai/behaviour_tree/ directory..."
mkdir_directories "${PROJECT_DIR}" "core/ai/behaviour_tree"

# ------------------------------------------------------------------------
# core/characters - core characters directory
# ------------------------------------------------------------------------
echo "Creating core/characters/player/ directory..."
mkdir_directories "${PROJECT_DIR}" "core/characters/player"

echo "Creating core/characters/enemies/ directory..."
mkdir_directories "${PROJECT_DIR}" "core/characters/enemies"

# ------------------------------------------------------------------------
# core/gameplay_mechanics - core gameplay_mechanics directory
# ------------------------------------------------------------------------
echo "Creating core/gameplay_mechanics/ directory..."
mkdir_directories "${PROJECT_DIR}" "core/gameplay_mechanics"

# ------------------------------------------------------------------------
# core/engine - core engine directory
# ------------------------------------------------------------------------
echo "Creating core/engine/ directory..."
mkdir_directories "${PROJECT_DIR}" "core/engine"

# ------------------------------------------------------------------------
# core/interactables - core interactables directory
# ------------------------------------------------------------------------
echo "Creating core/interactables/ directory..."
mkdir_directories "${PROJECT_DIR}" "core/interactables"

# ------------------------------------------------------------------------
# core/pickups - core pickups directory
# ------------------------------------------------------------------------
echo "Creating core/pickups/ directory..."
mkdir_directories "${PROJECT_DIR}" "core/pickups"

# ------------------------------------------------------------------------
# core/plugins - core plugins directory
# ------------------------------------------------------------------------
echo "Creating core/plugins/ directory..."
mkdir_directories "${PROJECT_DIR}" "core/plugins"

# ------------------------------------------------------------------------
# core/resourcecs - core resources directory
# ------------------------------------------------------------------------
echo "Creating core/resources/ directory..."
mkdir_directories "${PROJECT_DIR}" "core/resources"

# ------------------------------------------------------------------------
# core/weapons - core weapons directory
# ------------------------------------------------------------------------
echo "Creating core/weapons/ directory..."
mkdir_directories "${PROJECT_DIR}" "core/weapons"

# ------------------------------------------------------------------------
# core/utils - core utils directory
# ------------------------------------------------------------------------
echo "Creating core/utils/ directory..."
mkdir_directories "${PROJECT_DIR}" "core/utils"

# ========================================================================
# docs/ - documentation
# ========================================================================
echo "Creating docs/ directory..."
mkdir_directories "${PROJECT_DIR}" "docs"

# ========================================================================
# maps/ - main game scenes
# ========================================================================
echo "Creating maps/ directory..."
mkdir_directories "${PROJECT_DIR}" "maps"

# ========================================================================
# material_library/ - custom material library
# ========================================================================
# ------------------------------------------------------------------------
# material_library/common - common materials library
# ------------------------------------------------------------------------
echo "Creating material_library/common directory..."
mkdir_directories "${PROJECT_DIR}" "material_library/common"

# ------------------------------------------------------------------------
# material_library/debug - debug materials library
# ------------------------------------------------------------------------
echo "Creating material_library/debug directory..."
mkdir_directories "${PROJECT_DIR}" "material_library/debug"

# ------------------------------------------------------------------------
# material_library/metal - metal materials library
# ------------------------------------------------------------------------
echo "Creating material_library/metal directory..."
mkdir_directories "${PROJECT_DIR}" "material_library/metal"

# ------------------------------------------------------------------------
# material_library/paint - paint materials library
# ------------------------------------------------------------------------
echo "Creating material_library/paint directory..."
mkdir_directories "${PROJECT_DIR}" "material_library/paint"

# ------------------------------------------------------------------------
# material_library/weathering - weathering materials library
# ------------------------------------------------------------------------
echo "Creating material_library/weathering directory..."
mkdir_directories "${PROJECT_DIR}" "material_library/weathering"

# ========================================================================
# placecables/ - placecables scene library
# ========================================================================
echo "Creating placecables/pickups..."
mkdir_directories "${PROJECT_DIR}" "placecables/picups"

# ========================================================================
# shaders/ - Custom shaders library
# ========================================================================
echo "Creating shaders/common/..."
mkdir_directories "${PROJECT_DIR}" "shaders/common"

# ========================================================================
# sounds/ - game sounds library
# ========================================================================
# ------------------------------------------------------------------------
# sounds/music - music directory
# ------------------------------------------------------------------------
echo "Creating sounds/music/..."
mkdir_directories "${PROJECT_DIR}" "sounds/music"

# ------------------------------------------------------------------------
# sounds/sfx - sounds effects directory
# ------------------------------------------------------------------------
echo "Creating sounds/sfx..."
mkdir_directories "${PROJECT_DIR}" "sounds/sfx"

# ------------------------------------------------------------------------
# sounds/voiceovers - voiceovers directory
# ------------------------------------------------------------------------
echo "Creating sounds/voiceovers/..."
mkdir_directories "${PROJECT_DIR}" "sounds/voiceovers"

# ========================================================================
# ui/ - ui game assets
# ========================================================================
# ------------------------------------------------------------------------
# ui/main_menu - main menu ui elements
# ------------------------------------------------------------------------
echo "Creating ui/main_menu/ directory..."
mkdir_directories "${PROJECT_DIR}" "ui/main_menu"

# ------------------------------------------------------------------------
# ui/in_game - in game ui elements
# ------------------------------------------------------------------------
echo "Creating ui/in_game/..."
mkdir_directories "${PROJECT_DIR}" "ui/in_game"

# ------------------------------------------------------------------------
# ui/themes - ui themes directory
# ------------------------------------------------------------------------
echo "Creating ui/themes/..."
mkdir_directories "${PROJECT_DIR}" "ui/themes"

# ========================================================================
# vfx/ - visual effects assets library
# ========================================================================
# ------------------------------------------------------------------------
# vfx/common - common vfx elements
# ------------------------------------------------------------------------
echo "Creating vfx/common/..."
mkdir_directories "${PROJECT_DIR}" "vfx/common"

# ------------------------------------------------------------------------
# vfx/particle_systems - particle system vfx elements
# ------------------------------------------------------------------------
echo "Creating vfx/particle_systems/..."
mkdir_directories "${PROJECT_DIR}" "vfx/particle_systems"

echo ""
echo "✓ Godot 4 directory structure created successfully!"
echo ""
echo "Total directories created: $(find "${PROJECT_DIR}" -type d | wc -l)"

# Godot 4 Style Guide

Heavenly (yeah) inspired in Allar Unreal Style Guide: https://github.com/Allar/ue5-style-guide/tree/main

I'm an artist so I won't cover code, there are already several examples for that on the internet.

## Asset Prefixes

Each asset type follows a prefix system to ensure quick identification and project consistency, It could be possible to just use suffixes (.skeleton) but Godot is inconsistent when it comes to that.
Below is the list of some prefixes (non-exhaustive):

| Asset Type | Prefix | Sufix | Example |
|---------------------------------------|-----------|-------------------------------|----------------------------------|
| **AI Behaviour Tree** | `bt_` | | `bt_patrol.tres` |
| **AI Behaviour Tree Action** | `bta_` | | `bta_attack_enemy.tres` |
| **AI Blackboard** | `bb_` | | `bb_enemy_behaviour.tres` |
| **Animation Library** | `al_` | | `al_player_anims.animlib` |
| **Animation** | `a_` | | `a_run.tscn` |
| **Audio Stream** | `as_` | | `as_explosion.ogg` |
| **Curve** | `c_` | | `c_health_curve.tres` |
| **Environment** | `env_` | | `env_skybox.tres` |
| **Font** | `f_` | | `f_open_sans.ttf` |
| **GDScript** | ``        |                               | `character_movement.gd`         | | **Material**                          | `` | | `global_character.material` |
| **MeshLibrary** | `ml_` | | `ml_modular_pieces.meshlib` |
| **Particle System** | `ps_` | | `ps_birds.tscn` |
| **Plugin** | `pl_` | | `pl_custom_inspector.gd` |
| **Resource** | `r_` | | `r_living_entity.tres` |
| **Shader Code** | `sh_` | | `sh_cell_shading.gdshader` |
| **Shader Visual** | `vs_` | | `vs_terrain_triplanar.tres` |
| **Scene** | `sc_` | | `sc_main_menu.tscn` |
| **Skeletal Mesh** | `sk_` | | `sk_shadow_the hedgehog.glb` |
| **Static Mesh** | `sm_` | | `sm_tree_1.glb` |
| **Sprite** | `spr_` | | `spr_character.png` |
| **Texture** | `t_` | `_d`, `_r`, `_n`, `_m`, `_ao`, `_orm` | `t_shadow_the_hedgehog_d.png` |
| **Texture Atlas** | `ta` | | `ta_environment.png` |
| **Theme** | \`\` | | `main_menu.theme` |
| **Tile Map** | `tm_` | | `tm_level_1.tscn` |
| **Tile Set** | `ts_` | | `ts_forest.tres` |

If ur asking why there's behaviour tree, search assetlib for **LimboAI**.

## Example Project Content Structure

Following [Godot style guide for folder structure](https://docs.godotengine.org/en/stable/tutorials/best_practices/project_organization.html#style-guide):

> Use **snake_case** for folder and file names (with the exception of C# scripts). This sidesteps case sensitivity issues that can crop up after exporting a project on Windows. C# scripts are an exception to this rule, as the convention is to name them after the class name which should be in PascalCase.

> Use **PascalCase** for node names, as this matches built-in node casing.

> In general, keep third-party resources in a top-level addons/ folder, even if they aren't editor plugins. This makes it easier to track which files are third-party. There are some exceptions to this rule; for instance, if you use third-party game assets for a character, it makes more sense to include them within the same folder as the character scenes and scripts.

```
|-- addons
|-- art
|	|-- animations
|	|	|-- as_run.tscn
|	|-- characters
|	|	|-- shadow_the_hedgehog
|	|	|	|-- sk_shadow_the_hedgehog.fbx
|	|	|	|-- m_shadow_the_hedgehog.tres
|	|	|	|-- t_shadow_the_hedgehog_d.png
|	|-- environment
|	|	|-- ambient
|	|	|-- foliage
|	|	|	|-- sm_flower_1.glb
|	|	|	|-- t_flower_1_d.png
|	|	|-- rocks
|	|	|	|-- sm_rock.glb
|	|	|-- trees
|-- core
|	|-- ai
|	|	|-- actions
|	|	|	|-- bta_patrol.tres
|	|	|	|-- bta_walk_to_point.tres
|	|	|-- black_board
|	|	|	|-- bb_enemy_variables.tres
|	|	|-- behaviour_tree
|	|	|	|-- bt_enemy_ai.tres
|	|-- characters
|	|	|-- player
|	|	|	|-- sc_player.tscn
|	|	|-- enemies
|	|-- gameplay_mechanics
|	|	|-- player_controller.gd
|	|	|-- combat_system.gd
|   |	|-- camera_system.gd
|   |-- engine
|   |	|-- dialog_system.gd
|   |	|-- game_instance.gd
|   |-- interactables
|   |-- pickups
|   |-- plugins
|   |-- resources
|   |	|-- r_living_entity.tres
|   |	|-- r_equipment.tres
|   |	|-- r_save_file_tres
|   |-- weapons
|	|	|-- common
|	|	|	|-- reload.gd
|   |	|-- ranged_weapon.gd
|	|-- utils
|-- docs
|   |-- README.md
|   |-- design_documentation.md
|-- maps
|   |-- sc_main_menu.tscn
|	|-- sc_level_1.tscn
|-- material_library
|   |-- common
|   	|-- global_character.material
|   	|-- vs_terrain_triplanar.tres
|	|-- debug
|	|-- metal
|	|-- paint
|	|-- weathering
|-- placeables
|   |-- pickups
|   |-- sc_sign.tscn
|   |-- sc_chest.tscn
|   shaders
|   |-- common
|   |	|-- sh_cell_shading.gdshader
|-- sounds
|   |-- music
|   |	|-- a_club_classics.ogg
|   |-- sfx
|   |	|-- a_explosion.ogg
|   |	|-- environment
|   |		|-- a_waterfall.ogg
|   |-- voiceovers
|-- ui
|   |-- main_menu
|   |	|-- t_title_screen.png
|   |-- in_game
|   |	|-- sc_life_bar.tscn
|   |	|-- t_life_bar.png
|   |-- themes
|   	|-- inventory.theme
|   	|-- main_menu.theme
'-- vfx_library
    |-- common
    |	|-- t_star.png
    |-- particle_systems
    	|-- ps_birds.tscn
	    |-- ps_fire_trail.tscn
	    |-- level_up
	    |  |-- t_level_up.png
	    |  |-- ps_level_up.tscn
	    |-- shadow_the_hedgehog
	        |-- ps_heckler_koch_mp5a3.tscn
```

I hope this gives you a general idea of how to separate your project, I'm open for sugestions, thank you for the reading.

## Usage of the directory setup script

A directory setup bash script is provided as `setup_godot_directories.sh`. First setup a blank godot project either through the cli or gui. Make sure the script is executable with:

```bash
chmod +x setup_godot_directories.sh
```

Then you can run the script using the command:

```bash
bash setup_godot_directories.sh <path/to/godot/project>
```

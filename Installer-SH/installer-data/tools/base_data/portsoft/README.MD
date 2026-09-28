# PortSoft Specifications v0.4

## PortSoft Basic Rules

1) Portable independent software is preferred.
2) Directory Structure: `portsoft/arch/program`

`portsoft` - Main portsoft directory\
`arch` - Software architecture, for example x86/x86_64/amd64/arm64/aarch64/script/other...\
`program` - Directory with a specific program, for example ChimbaBench\
`HOME` - the user's home directory (e.g. /home/username)

* User side "portsoft":\
`Path: HOME/portsoft`\
`Owner and rights: Not specified`

* System side "portsoft":\
`Path: /portsoft`\
`Rights: 755 (root read/write, others read-only)`\
`Owner-group: root:root`

* System side "program":\
`Path: /portsoft/arch/program`\
`Owner and rights*: root:root 755`\
`* - At the discretion of the software developer/packer, it is possible to set other access rights to the application directory, or internal directories if necessary.`

## System Integration Directory

This section describes the unified integration catalog, which brings together catalogs scattered throughout the system, making them easier to access and work with.

- Directory: `portsoft/integration`

Note 1: Instead of directories, symbolic links to system directories can be used.\
Note 2: The example shows the standard directory paths used by default in most Linux distributions.\
Note 3: Environment variables like XDG_CONFIG_HOME/XDG_DATA_HOME can be used to determine the actual location of system directories if the default paths have been changed in the operating system.

Integration directory structure (USER):\

Format: `| DirectoryName (link to) |`

- desktop-directories (HOME/.local/share/desktop-directories)
- applications (HOME/.local/share/applications)
- autostart (HOME/.config/autostart)
- menus (HOME/.config/menus)
- icons (HOME/.local/share/icons)
- fonts (HOME/.fonts)`*`
- themes (HOME/.themes)`*`
- mime (HOME/.local/share/mime)
- bin (HOME/.local/bin)

`* - The "HOME/.local/share/fonts" and "HOME/.local/share/themes" directories are not supported by all desktop environments, so they can only be used if they exist and are working.`

Integration directory structure (SYSTEM):

- desktop-directories (/usr/share/desktop-directories)
- applications (/usr/share/applications)
- autostart (/etc/xdg/autostart)
- menus (/etc/xdg/menus)
- icons (/usr/share/icons)
- fonts (/usr/share/fonts)
- themes (/usr/share/themes)
- mime (/usr/share/mime)
- bin (/usr/bin)

## Examples

* Directory for scripts and software without executable binaries:\
`/portsoft/script`\
`/portsoft/script/python_thing/main.py`\
`/portsoft/script/bash_thing/change_bg.sh`

* Directory for other non-software things:\
`/portsoft/other`\
`/portsoft/other/very_nice_icon_pack_v11/purple/some_purple_icons.png`

## Changelog
`-= v0.4 - 2026 =-`\
 Refactoring.\
 Added "System Integration Directory".

`-= v0.3 - 2025 =-`\
 Removed ".local" from portsoft user directory path, the dot could cause problems with some applications.

## Authors
Андрей Цымбалов (Chimbal)

#!/usr/bin/env bash
# Script version 1.0

PathToScript="$( dirname "$(readlink -f "$0")")"
pause=""

echo -e "WARNING! Check settings!"
read pause

InstallerSH_SourceFolder="$PathToScript/Installer-SH"
OutputFolder="$PathToScript/Output"

SoftwareFiles="$PathToScript/SoftwareFiles"
SoftwareIcon="$SoftwareFiles/io.github.thetumultuousunicornofdarkness.cpu-x.png"
SoftwareExecutableFolder=""
SoftwareExecutableName="AppRun"

SoftwareName="CPU-X"
SoftwareVersion="5.4.1"
SoftwareReleaseDate="2026-09-27"
SoftwareCategory="System"
SoftwarePlatform="Linux"
SoftwareSize="~90 MiB"
SoftwareLicense="Freeware - Open Source (GPL-3.0)"
SoftwareMaintainer="Chimbal (Андрей Цымбалов)"
SoftwareDeveloper="The Tumultuous Unicorn Of Darkness"
SoftwareURL='https://github.com/TheTumultuousUnicornOfDarkness/CPU-X\n       https://github.com/Shedou/Installer-SH'
SoftwareDescription="\  CPU-X is a Free software that gathers information on CPU, motherboard and more."
SoftwareDescriptionRu="\  CPU-X — это свободная программа, которая собирает информацию о процессоре,\n   материнской плате и других компонентах."

SoftwareAddCategories="chi-info;System;"

SoftwarePlatform="x86_64"
SoftwareArchitecture="x86_64"
SoftwareBaseName="cpux"
SoftwareBaseVersion="541"
InstallerVersionString="ISH29"

IsTerminal="false"
IsTerminalPause="false"
IsMultiArch="false"

FinalOutputFolder="$OutputFolder/$SoftwareName-$SoftwareVersion-$SoftwarePlatform-$InstallerVersionString"

### -------------------------------------------- ###
### Копирование и предварительная чистка шаблона ###

echo -e "Copy template from\n $InstallerSH_SourceFolder\nto\n $FinalOutputFolder"
cp -rf "$InstallerSH_SourceFolder/." "$FinalOutputFolder"

echo -e "Removing unnecessary files..."

FilesToDelete=(
"$FinalOutputFolder/installer-data/program_files.tar.xz"
"$FinalOutputFolder/installer-data/system_files.tar.xz"
"$FinalOutputFolder/installer-data/system_files/xfce4/helpers/UNIQUE_APP_FOLDER_NAME.desktop"
"$FinalOutputFolder/installer-data/program_files/program/bin"
"$FinalOutputFolder/installer-data/program_files/icons/icons.kra"
)

function _remove_file { local file="$1"
	if [ -e "$file" ]; then
		if rm -rf "$file"; then
			:
		else
			echo -e "Error removing file..."
		fi
	fi
}

for i in "${!FilesToDelete[@]}"; do
	_remove_file "${FilesToDelete[$i]}"
done

### ----------------------------------------------- ###
### Копирование файлов программы в конечный каталог ###

echo -e "Copying program files..."

cp -rf "$SoftwareFiles/." "$FinalOutputFolder/installer-data/program_files/program"
cp -rf "$SoftwareIcon" "$FinalOutputFolder/installer-data/program_files/icons/icon.png"

### ---------------------------------------- ###
### Заполнение информации и настройка файлов ###
echo -e "Configuring files..."

sed -i "0,/ExeFolderPath=.*/ s|ExeFolderPath=.*|ExeFolderPath=\"$SoftwareExecutableFolder\"|" "$FinalOutputFolder/installer-data/program_files/launcher"
sed -i "0,/ExecutableName=.*/ s|ExecutableName=.*|ExecutableName=\"$SoftwareExecutableName\"|" "$FinalOutputFolder/installer-data/program_files/launcher"

sed -i "0,/Info_Name=.*/ s|Info_Name=.*|Info_Name=\"$SoftwareName\"|" "$FinalOutputFolder/installer.sh"
sed -i "0,/AppVersion=.*/ s|AppVersion=.*|AppVersion=\"$SoftwareVersion\"|" "$FinalOutputFolder/installer.sh"
sed -i "0,/Info_Version=.*/ s|Info_Version=.*|Info_Version=\"v$SoftwareVersion\"|" "$FinalOutputFolder/installer.sh"
sed -i "0,/Info_Release_Date=.*/ s|Info_Release_Date=.*|Info_Release_Date=\"$SoftwareReleaseDate\"|" "$FinalOutputFolder/installer.sh"
sed -i "0,/Info_Category=.*/ s|Info_Category=.*|Info_Category=\"$SoftwareCategory\"|" "$FinalOutputFolder/installer.sh"
sed -i "0,/Info_Installed_Size=.*/ s|Info_Installed_Size=.*|Info_Installed_Size=\"$SoftwareSize\"|" "$FinalOutputFolder/installer.sh"
sed -i "0,/Info_Platform=.*/ s|Info_Platform=.*|Info_Platform=\"$SoftwarePlatform\"|" "$FinalOutputFolder/installer.sh"
sed -i "0,/Info_Licensing=.*/ s|Info_Licensing=.*|Info_Licensing=\"$SoftwareLicense\"|" "$FinalOutputFolder/installer.sh"
sed -i "0,/Info_Maintainer=.*/ s|Info_Maintainer=.*|Info_Maintainer=\"$SoftwareMaintainer\"|" "$FinalOutputFolder/installer.sh"
sed -i "0,/Info_Developer=.*/ s|Info_Developer=.*|Info_Developer=\"$SoftwareDeveloper\"|" "$FinalOutputFolder/installer.sh"
sed -i "0,/Info_URL=.*/ s|Info_URL=.*|Info_URL=\"$SoftwareURL\"|" "$FinalOutputFolder/installer.sh"
sed -i "0,/Info_Description_Default=.*/ s|Info_Description_Default=.*|Info_Description_Default=\"$SoftwareDescription\"|" "$FinalOutputFolder/installer.sh"

sed -i "0,/Info_Description=.*/ s|Info_Description=.*|Info_Description=\"$SoftwareDescriptionRu\"|" "$FinalOutputFolder/locales/ru_RU"

sed -i "0,/Additional_Categories=.*/ s|Additional_Categories=.*|Additional_Categories=\"$SoftwareAddCategories\"|" "$FinalOutputFolder/installer.sh"
sed -i "0,/Program_Architecture=.*/ s|Program_Architecture=.*|Program_Architecture=\"$SoftwareArchitecture\"|" "$FinalOutputFolder/installer.sh"
sed -i "0,/Unique_App_Base_Name=.*/ s|Unique_App_Base_Name=.*|Unique_App_Base_Name=\"$SoftwareBaseName\"|" "$FinalOutputFolder/installer.sh"
sed -i "0,/Unique_App_Base_Version=.*/ s|Unique_App_Base_Version=.*|Unique_App_Base_Version=\"$SoftwareBaseVersion\"|" "$FinalOutputFolder/installer.sh"

sed -i "0,/Multi_Arch=.*/ s|Multi_Arch=.*|Multi_Arch=\"$IsMultiArch\"|" "$FinalOutputFolder/installer.sh"
sed -i "0,/MultiArch=.*/ s|MultiArch=.*|MultiArch=\"$IsMultiArch\"|" "$FinalOutputFolder/installer-data/program_files/launcher"
sed -i "0,/ISHTerminalPause=.*/ s|ISHTerminalPause=.*|ISHTerminalPause=\"$IsTerminalPause\"|" "$FinalOutputFolder/installer-data/program_files/launcher"
sed -i "0,/Terminal=.*/ s|Terminal=.*|Terminal=\"$IsTerminal\"|" "$FinalOutputFolder/installer-data/system_files/desktop/UNIQUE_APP_FOLDER_NAME.desktop"
sed -i "0,/Terminal=.*/ s|Terminal=.*|Terminal=\"$IsTerminal\"|" "$FinalOutputFolder/installer-data/system_files/menu/apps/UNIQUE_APP_FOLDER_NAME/UNIQUE_APP_FOLDER_NAME.desktop"

### --------------------------------------- ###
### Упаковка и подготовка к распространению ###

echo -e "Packing archives..."
"$FinalOutputFolder/installer.sh" -silent -apk
echo -e "Cleaning..."
"$FinalOutputFolder/installer.sh" -silent -clean
echo -e "Packing final tar-archive..."
"$FinalOutputFolder/installer.sh" -silent -tpk
echo -e "Please check $FinalOutputFolder.tar..."



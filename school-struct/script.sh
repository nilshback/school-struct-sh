#!/bin/bash

cgrey="\033[38;5;245m"
cyellow="\033[33m"
cred="\033[91m"
cgreen="\033[32m"
clgreen="\033[92m"
cblue="\033[94m"
clbue="\033[96m"
creset="\033[0m"

classes=()
months=("1jan" "2feb" "3mar" "4apr" "5may" "6jun" "7jul" "8aug" "9sep" "10oct" "11nov" "12dec")

cclasses=0

echo -e "${cblue} School structurizer (script.sh) ${creset} | ${clbue} Hello! This script will create classes as folders for you, that embed all months. ${creset}"
echo -e "${cgrey} NOTE: Ensure you have a preset destination in which we will structurize your classes. Otherwise we will just create a new folder. ${creset}"
echo -e "${cgrey} NOTE: Every class folder automatically contains 13 subfolders: 12 for the months and 1 archive folder. You will also find 1 .txt file which serves for credits. ${creset}"

read -p "Type destination folder name (if not exist, we will create a new folder) (in this dir): " dest

if [[ ! -d "${dest}" ]]; then
    echo -e "${cyellow} Destination does not exist. Creating it... ${creset}"
    mkdir -p "${dest}"
    echo -e "${clgreen} Created new folder ${dest} ${creset}"
else
    echo -e "${clgreen} Editing folder ${dest} ${creset}"
fi

while true; do
    read -p "What classes you like to add? (Type 'complete' to finish): " nclass
    
    if [[ "${nclass}" == "complete" ]]; then
        if [[ ${#classes[@]} -eq 0 ]]; then
            echo -e "${cyellow} Enter at least 1 new class ${creset}"
            continue
        fi

        break
    fi

    if [[ -z "${nclass}" ]]; then
        echo -e "${cred} Empty input ${creset}"
        continue
    fi

    if [[ "${nclass}" == *" "* ]]; then
        echo -e "${cyellow} A class name cannot contain spaces. ${creset}"
        continue
    fi

    classes+=("${nclass}")
done

for class in "${classes[@]}"; do
    clpath="${dest}/${class}"

    if [[ -d "${clpath}" ]]; then
        echo -e "${cred} Folder for ${class} is already present. ${creset}"
        continue
    fi

    echo -e "${clgreen} Creating new folder for ${class} ${creset}"
    mkdir -p "${clpath}"
    mkdir -p "${clpath}/0archives"

    cp "credits.txt" "${clpath}"

    for month in "${months[@]}"; do
        mkdir -p "${clpath}/${month}"
    done

    cclasses=$((cclasses + 1))
done

echo -e "${cgreen} Done! Created ${cclasses} new class(es) and $((${cclasses} * (12 + 1))) subfolder(s) ${creset}"
echo -e "${clbue} Structure: ${dest} ${creset}"
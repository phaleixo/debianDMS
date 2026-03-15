#!/usr/bin/env bash

### Initial message
echo -e "\n       ############################################################"
echo -e "       #                 Change firefox ESR to Current            #"
echo -e "       ############################################################ \n"
echo "For more information, visit the project link:"
echo "https://github.com/phaleixo/DebianDMS"

### Confirm script execution
read -p "Do you want to proceed? (y/n): " response
[[ "$response" != "y" ]] && inform "Operation canceled by the user." && exit 0

### check if the distribution is compatible
if [[ $(lsb_release -cs) = "trixie" ]]
then
	echo ""
	echo -e "\e[32;1mDebian 13 Distribution.\e[m"
	echo ""
	echo "Continuing with the script..."
	echo ""
else
	echo -e "\e[31;1mDistribution not approved for use with this script.\e[m"
	exit 1
fi

### check if there is an internet connection.
if ping -q -c 3 -W 1 1.1.1.1 >/dev/null;
then
  	echo ""
	echo -e "\e[32;1mInternet connection OK.\e[m"
	echo ""
	echo "Continuing with the script..."
	echo ""
else
  	echo -e "\e[31;1mYou are not connected to the internet. Check your network or Wi-Fi connection before proceeding.\e[m"
	exit 1
fi

### Check for sudo privileges
sudo -v || (inform "sudo may not be installed or the user may not have sudo permissions." && exit 1)

### install Curl if not installed
if ! command -v curl &> /dev/null
then
    echo -e "\e[33;1mCurl is not installed. Installing Curl...\e[m"
    sudo apt update && sudo apt install curl -y
else
    echo -e "\e[32;1mCurl is already installed.\e[m"
fi  

### install Dank Material Shell if not installed
if ! command -v dms &> /dev/null
then
    echo -e "\e[33;1mDank Material Shell is not installed. Installing Dank Material Shell...\e[m"
    curl -fsSL https://install.danklinux.com | sh
else
    echo -e "\e[32;1mDank Material Shell is already installed.\e[m"
fi  
### install dms greeter if not installed
    dms greeter install
    dms greeter sync
    sudo systemctl disable gdm lightdm sddm
    sudo systemctl enable greetd
    sudo systemctl start greetd

### remove dms gdm lightdm sddm
    sudo apt remove gdm lightdm sddm -y


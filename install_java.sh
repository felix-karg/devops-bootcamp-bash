#!/bin/bash


#Update apt
echo "Update apt..."
apt update

#Check for latest version
echo "Check for latest Java version..."
version=$(
        apt list 'openjdk-*-jre-headless' 2>/dev/null | #list all versions
        cut -d/ -f1 |                                   #extract substring before first '/'
        sort -V |                                       #sort result
        tail -n1                                        #give back only last result (with highest version number)
)
echo "Latest version is $version"

#Install
apt install "$version"

#Check if java is installed
if java -version; then
        echo "Java installed successfully"
        version_number=$(
                java -version 2>&1 |
                grep -oP '(?<=version ")[0-9]+'
        )
        if [ $version_number -lt 11 ]; then
                echo "You installed Java version $version_number, which is an older version (<11)."
        else
                echo "You installed Java version $version_number, which is a newer version (>=11)."
        fi
else
        echo "Error: Java not installed successfully!"
fi

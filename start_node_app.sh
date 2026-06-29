#!/bin/bash

# Install NodeJS and NPM
apt update
apt install nodejs
apt install npm

node_version=$(nodejs --version)
npm_version=$(npm --version)

echo "NodeJS version $node_version installed."
echo "NPM version $npm_version installed."

# Download and unzip artifact
wget https://node-envvars-artifact.s3.eu-west-2.amazonaws.com/bootcamp-node-envvars-project-1.0.0.tgz
gunzip bootcamp-node-envvars-project-1.0.0.tgz
tar -xf bootcamp-node-envvars-project-1.0.0.tar

# Set environment variables
export APP_ENV=dev
export DB_USER=myuser
export DB_PWD=mysecret

# Run application
cd package
npm install
node server.js &

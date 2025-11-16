#!/bin/sh
cd /usr/src/app

echo "Installing dependencies..."
npm install

echo "Starting app with nodemon..."
nodemon index.js &
echo $! > nodemon.pid

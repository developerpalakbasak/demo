#!/bin/sh
cd /usr/src/app

if [ -f nodemon.pid ]; then
  echo "Stopping existing server..."
  kill $(cat nodemon.pid)
  rm nodemon.pid
fi

echo "Restarting app..."
nodemon index.js &
echo $! > nodemon.pid

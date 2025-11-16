#!/bin/sh
cd /usr/src/app

if [ -f nodemon.pid ]; then
  echo "Stopping nodemon process..."
  kill $(cat nodemon.pid)
  rm nodemon.pid
  echo "Server stopped."
else
  echo "No running server found."
fi

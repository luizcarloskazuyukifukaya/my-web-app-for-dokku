#!/bin/bash
PORT=3000
IP=$(hostname -I | awk '{print $1}')
echo "Starting web app..."
echo "You can access the app from other PCs at: http://$IP:$PORT"
node server.js

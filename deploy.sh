#!/bin/bash
set -e

multipass transfer index.html myserver:/home/ubuntu/index.html
multipass exec myserver -- sudo apt-get update
multipass exec myserver -- sudo apt-get install -y nginx
multipass exec myserver -- sudo cp /home/ubuntu/index.html /var/www/html/index.html
multipass info myserver

#!/bin/sh

# Environment variable
IT_TOOLS_CONTAINER='It-Tools'

case "$1" in
  start)
    # Starting forgejo
    echo "it-tools-adm: Starting service..."
    docker start $IT_TOOLS_CONTAINER
    sleep 3
    ;;
  stop)
    # Stopping forgejo
    echo "it-tools-adm: Stopping service..."
    docker stop $IT_TOOLS_CONTAINER
    sleep 3
    ;;
  reload)
    # Reloading forgejo
    echo "it-tools-adm: Reloading service..."
    docker stop $IT_TOOLS_CONTAINER
    sleep 6
    docker start $IT_TOOLS_CONTAINER
    sleep 3
    ;;
  *)
    echo "usage: $0 {start|stop|reload}"
    exit 1
    ;;
esac

exit 0

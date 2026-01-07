#!/bin/sh

echo "it-tools-adm: --== pre-uninstall ==--"

# Environment variables
IT_TOOLS_VERSION=$(cat "$APKG_PKG_DIR"/it_tools_version)
IT_TOOLS_CONTAINER=$(docker container ls -a | grep "It-Tools" | awk '{print $1}')
IT_TOOLS_IMAGE=$(docker images | grep corentinth/it-tools | grep $IT_TOOLS_VERSION | awk '{print $3}')

# Force shutdown of the container and delete it
echo "it-tools-adm: Stopping and removing container"
echo "    - $IT_TOOLS_CONTAINER"
if [ -n "$IT_TOOLS_CONTAINER" ]; then
  docker kill "$IT_TOOLS_CONTAINER"
  sleep 2
  docker rm -f "$IT_TOOLS_CONTAINER"
fi

# REMOVE docker image on uninstalling & updating
echo "it-tools-adm: Removing docker image"
echo "it-tools-adm: Image ID: $IT_TOOLS_IMAGE"
if [ -n "$IT_TOOLS_IMAGE" ]; then
  docker rmi -f "$IT_TOOLS_IMAGE"
fi

exit 0

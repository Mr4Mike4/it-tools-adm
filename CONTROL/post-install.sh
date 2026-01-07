#!/bin/sh

echo "it-tools-adm: --== post-install ==--"

# Environment variables
IT_TOOLS_VERSION=$(cat "$APKG_PKG_DIR"/it_tools_version)
IT_TOOLS_CONTAINER='It-Tools'
IT_TOOLS_IMAGE="corentinth/it-tools:$IT_TOOLS_VERSION"


# Installing creating container
echo "it-tools-adm: Creating container"

docker create -i -t --name=$IT_TOOLS_CONTAINER \
  --publish 48380:80 \
  --restart unless-stopped \
  "$IT_TOOLS_IMAGE"

echo "it-tools-adm: Installation/Update complete"

# Starting container
echo "it-tools-adm: Starting container"
docker start $IT_TOOLS_CONTAINER

exit 0

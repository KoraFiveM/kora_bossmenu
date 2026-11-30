#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")/../.."
"${LUA:-lua}" .workspace/test/logging.lua
"${LUA:-lua}" .workspace/test/client.lua
"${LUA:-lua}" .workspace/test/server.lua
"${LUA:-lua}" .workspace/test/contracts.lua

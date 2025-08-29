#!/bin/bash

DIR=$(cd $(dirname $0);pwd)
cd $DIR

git pull --recurse-submodules

echo "导出配置表..."
sh ../../tools/configExport.sh

echo "重新启动战斗服务器..."
docker-compose restart

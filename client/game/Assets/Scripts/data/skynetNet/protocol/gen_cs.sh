#! /bin/bash

# 当前脚本路径
CUR_DIR=$(cd $(dirname ${BASH_SOURCE[0]}) && pwd)

cd $CUR_DIR/../sprotodump

lua sprotodump.lua -cs $CUR_DIR/game.sproto -o $CUR_DIR/gen_cs/gamesproto.cs
echo "sproto to cs, done"

# 返回执行脚本目标
cd -
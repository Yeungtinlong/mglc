#!/bin/sh
DIR=$(cd $(dirname $0) && pwd )
cd $DIR
pwd
expect ./restartServer.expect
echo "执行重启中，稍后尝试登录..."
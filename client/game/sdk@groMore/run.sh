#!/bin/zsh
echo $(cd `dirname $0`; pwd)
cd `dirname $0`
cp -r ./podFiles/* ../../release/appstore/ios/
cd ../../release/appstore/ios/
pod install
open Unity-iPhone.xcworkspace

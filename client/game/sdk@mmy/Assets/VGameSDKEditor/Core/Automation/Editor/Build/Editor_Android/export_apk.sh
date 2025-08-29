#!/bin/sh

# 构建类型，Release 或 Debug
BuildType=$1

# 打印日志方法
# shellcheck disable=SC2112
function PrintLog() {
  echo "============== $1 =============="
}

# 检查是否传入了参数，如果传未传入参数则赋予默认值为Release
if [ ! "$1" ]; then
  PrintLog "BuildType is null，default release"
  BuildType="Release"
else
  PrintLog "BuildType is "${BuildType}
fi

# 当前脚本所在路径
CurrentScriptPath=$(dirname "$0")

# 当前脚本所在的相对路径
CurrentScriptRelativePath=Assets/VGameSDK/Core/Automation/Editor/Build/Editor_Android

# project path
# shellcheck disable=SC2039
PROJ_PATH=${CurrentScriptPath//${CurrentScriptRelativePath}//""}

# 去掉项目路径中最后一个字符"/"
PROJ_PATH=${PROJ_PATH%?}

# unity app path
UNITY_PATH=/Applications/Unity/Hub/Editor/2020.3.17f1c1/Unity.app/Contents/MacOS/Unity

# 构建日志的输出路径
LOG_PATH=$PROJ_PATH/BuildProductDir/Android/Log/BuildApk.log

# log日志输出目录
PrintLog "LOG_PATH = "${LOG_PATH}

PrintLog "Unity Build Apk Begin"

if [ ${BuildType} = "Release" ]; then
  # 构建release apk
  PrintLog "Build Release Apk"
  $UNITY_PATH -projectPath $PROJ_PATH -executeMethod ByteDance.Union.BuildApk.BuildRelease -logFile $LOG_PATH -batchMode -quit
else
  # 构建debug apk
  PrintLog "Build Debug Apk"
  $UNITY_PATH -projectPath $PROJ_PATH -executeMethod ByteDance.Union.BuildApk.BuildDebug -logFile $LOG_PATH -batchMode -quit
fi

PrintLog "Unity Build Apk Finished"

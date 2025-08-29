

### 导出Unity插件

1.打开UnityDemo，右键Assets目录，选择ExportPackage。

2.点击左下角None按钮，然后勾选Plugins/Android、StringmingAssets、Wb目录

3.最后点击Export按钮完成导出。命名格式为"DN_PLUGIN_UNITY_{$version}.unitypackage"

### 发布插件

1.登录oss，将插件放入oss://wbgui/UniWb/wb/目录。

2.插件的下载地址为http://gui.vigame.cn/UniWb/wb/插件文件名。然后修改github的发布文档。

### 注意事项

1.使用该插件后，Assets/Plugins/Android目录下的mainTemplate.gradle文件将失效。

如需添加自己的模块，Unity2019.3.0以上版本请修改Assets/Wb/Editor/Platform/Android/new/launcher/buid.gradle；Unity2019.3.0以下版本，请修改Assets/Wb/Editor/Platform/Android/old/build.gradle。

2.应用名称、图标等不会直接替换为需求单中的数值。打出母包后仍需使用出包工具出最终包。

### 下载地址
1.插件的下载地址为http://gui.vigame.cn/UniWb/wb/DN_PLUGIN_UNITY_x.x.x.unitypackage
比如版本2.1.2，则下载地址http://gui.vigame.cn/UniWb/wb/DN_PLUGIN_UNITY_2.1.2.unitypackage
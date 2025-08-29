namespace ByteDance.Union
{
    public static class VMenuName
    {
        // VGameSdk
        private const string SDK = "VGameSDK/";

        // 包管理菜单
        private const string PackageManagerMenu = SDK + "一键输出SDK/";

        // 最终包
        public const string SdkFinalPackage = PackageManagerMenu + "打出最终SDK包（SDK研发使用）";

        // 备份组件
        public const string BackupComponenet =  VPackageManager.MENU_OHAYOO_SDK_COMPONENT + "组件备份（Backup-Component）";

        // 构建菜单
        private const string BUILD = SDK + "一键打包（Rapid Packaging）/";

        // 构建Apk
        public const string BUILD_DEBUG_APK = BUILD + "输出APK/Debug版本";
        public const string BUILD_RELEASE_APK = BUILD + "输出APK/Release版本";


        // 参数面板
        private const string Params_Inspector = SDK + "参数配置（Parameter configuration）/";
        public const string Open_Params_Inspector = Params_Inspector + "打开参数面板（Open Parameters）";
        public const string DownloadAndroidConfig = Params_Inspector + "更新Android配置文件";

        
    }
}
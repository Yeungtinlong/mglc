using FairyGUI;

public class AudioUtils
{
    public const string uiUpgradeSound = "sound/ui_upgrade.mp3";
    
    /// <summary>
    /// 播放通用点击音效
    /// </summary>
    public static void playClickSound()
    {
        PackageItem gaozi = UIPackage.GetItemByURL(UIPackage.GetItemURL("Common", "1500001"));
        MainC.audio.playSound("automatic_fgui_sound/" + gaozi.owner.name + "_" + gaozi.file);
    }
}
using FairyGUI;

public class AudioUtils
{
    public const string uiUpgradeSound = "sound/ui_upgrade.mp3";

    // 列车停止
    public const string soundTrainStop = "sound/bgmbattlestop.mp3";

    // 关门
    public const string closethedoor = "sound/closethedoor.mp3";
    
    // 背景音乐
    public static string bgmMusic = "sound/bgm.mp3";
    public static string bgmBattleMusic = "sound/bgmbattle.mp3";
    
    /// <summary>
    /// 播放通用点击音效
    /// </summary>
    public static void playClickSound()
    {
        PackageItem sound = UIPackage.GetItemByURL(UIPackage.GetItemURL("Common", "1500001"));
        MainC.audio.playSound("automatic_fgui_sound/" + sound.owner.name + "_" + sound.file);
    }
    
    /// <summary>
    /// 播放复活音效
    /// </summary>
    public static void playReliveSound()
    {
        PackageItem sound = UIPackage.GetItemByURL(UIPackage.GetItemURL("Common", "1500002"));
        MainC.audio.playSound("automatic_fgui_sound/" + sound.owner.name + "_" + sound.file);
    }
}
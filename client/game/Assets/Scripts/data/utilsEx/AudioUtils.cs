using FairyGUI;
using ShineEngine;

public class AudioUtils
{
    public const string uiUpgradeSound = "sound/ui_upgrade.mp3";

    // 列车停止
    public const string soundTrainStop = "sound/bgmbattlestop.mp3";

    // 关门
    public const string closethedoor = "sound/closethedoor.mp3";
    
    // 首次启动/到达终点
    public const string trainhonk = "sound/trainhonk.mp3";
    
    // 背景音乐
    public static string bgmMusic = "sound/bgm.mp3";
    public static string bgmBattleMusic = "sound/bgmbattle.mp3";
    
    // fgui common目录下音效
    // 防御塔升级
    public static string commonSound1500003 = "1500003";
    // 怪物到达警告线
    public static string commonSound1500004 = "1500004";
    // 被挤爆
    public static string commonSound1500005 = "1500005";
    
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

    /// <summary>
    /// 播放fgui common目录下音效
    /// </summary>
    /// <param name="soundName"></param>
    public static void playFguiCommonSound(string soundName)
    {
        PackageItem sound = UIPackage.GetItemByURL(UIPackage.GetItemURL("Common", soundName));
        if (sound == null)
        {
            Ctrl.log(string.Format("播放fgui 音效失败, 未找到音效: {0}", soundName));
            return;
        }
        MainC.audio.playSound("automatic_fgui_sound/" + sound.owner.name + "_" + sound.file);
    }

    /// <summary>
    /// 播放unity目录下音效
    /// </summary>
    /// <param name="soundName"></param>
    public static void playUnitySound(string soundName)
    {
        MainC.audio.playSound(soundName);
    }
}
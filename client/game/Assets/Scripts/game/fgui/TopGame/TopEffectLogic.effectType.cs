/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;

public partial class TopEffectLogic : BaseLogic
{
    public const string gift_newPlayer_get = "effects/Prefabs/ui_gift_get.prefab";
    //宝箱装备分解
    public static readonly string[] box_equip_split = new string[]
    {
        "effects/Prefabs/ui_equip_split_grey.prefab",
        "effects/Prefabs/ui_equip_split_green.prefab",
        "effects/Prefabs/ui_equip_split_blue.prefab",
        "effects/Prefabs/ui_equip_split_purple.prefab"
    };
    // 战力提升
    public const string hero_power_change = "effects/Prefabs/ui_battle_power.prefab";
    //宝箱装备
    public static readonly string[] box_equip_qualitys = new string[]
    {
        "effects/Prefabs/ui_equip_getGray.prefab",
        "effects/Prefabs/ui_equip_getGreen.prefab",
        "effects/Prefabs/ui_equip_getBlue.prefab",
        "effects/Prefabs/ui_equip_getViolet.prefab",
        "effects/Prefabs/ui_equip_getOrange.prefab",
        "effects/Prefabs/ui_equip_getRed.prefab",
    };

    //宝箱装备
    public static readonly string[] box_equip_qualityNews = new string[]
    {
        "effects/Prefabs/ui_equip_getGray_1.prefab",
        "effects/Prefabs/ui_equip_getGreen_1.prefab",
        "effects/Prefabs/ui_equip_getBlue_1.prefab",
        "effects/Prefabs/ui_equip_getViolet_1.prefab",
        "effects/Prefabs/ui_equip_getOrange_1.prefab",
        "effects/Prefabs/ui_equip_getRed_1.prefab",
    };

    /// <summary>
    /// 段位特效
    /// </summary>
    public const string ui_godDanEffect = "effects/Prefabs/ui_godDan_$1.prefab";

    /// <summary>
    /// 宝箱升级
    /// </summary>
    public const string ui_boxLevelUp_1 = "effects/Prefabs/ui_boxLevelUp_1.prefab";
    /// <summary>
    /// 宝箱突破
    /// </summary>
    public const string ui_boxLevelUp_2 = "effects/Prefabs/ui_boxLevelUp_2.prefab";
}
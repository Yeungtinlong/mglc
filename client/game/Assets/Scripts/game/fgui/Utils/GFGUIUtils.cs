using System;
using FairyGUI;
using ShineEngine;
using UnityEngine;

public class GFGUIUtils
{
    public static void showWithTransform(Action<Action> hideOver)
    {
        int serialID = 0;
        serialID =
            SystemTransformSceneLogic.show(
                () =>
                {
                    hideOver(
                        () => { ThreadControl.addMainFunc((() => { SystemTransformSceneLogic.dispose(serialID); })); });
                });
    }

    /// <summary>
    /// 添加按下效果
    /// </summary>
    /// <param name="obj"></param>
    public static void addTouchEffect(GObject obj)
    {
        obj.onTouchBegin.Set((ctx) =>
        {
            obj.scale = new Vector2(obj.scaleX * ConstantUtils.btnScale, obj.scaleY * ConstantUtils.btnScale);
            ctx.CaptureTouch();
        });
        obj.onTouchEnd.Set(
            (ctx) => { obj.scale = new Vector2(1, 1); });
    }

    /// <summary>
    /// 播放默认打开UI音效
    /// </summary>
    public static void playUIOpenSound()
    {
        GameC.fgui.playCommonSound("ui_open");
    }

    /// <summary>
    /// 播放打开宝箱音效
    /// </summary>
    /// <param name="quality"></param>
    public static void playBoxOpenSound(int quality)
    {
        var soundName = "ui_box_1";
        // if (quality > GEquipmentQualityType.Epic)
        // {
        //     soundName = "ui_box_3";
        // }
        // else if (quality > GEquipmentQualityType.Good)
        // {
        //     soundName = "ui_box_2";
        // }

        GameC.fgui.playCommonSound(soundName);
    }

    /// <summary>
    /// 是否有二级界面显示
    /// </summary>
    /// <returns></returns>
    public static bool isBoardShow()
    {
        return GameC.fgui.getShowCount(EnumViewType.Board) > 0;
    }

    /// <summary>
    /// 是否有layer显示
    /// </summary>
    /// <param name="excluteName"></param>
    /// <returns></returns>
    public static bool isLayerShow(string excluteName)
    {
        return GameC.fgui.getShowCount(EnumViewType.Layer, excluteName) > 0;
    }
  
}
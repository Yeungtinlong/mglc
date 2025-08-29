/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;

public partial class ItemFloatingTextGroupLogic : ItemLogic
{
    private EffectFGUIPoolContainer poolEffectFguiPoolContainer;

    public override void onShow()
    {
        poolEffectFguiPoolContainer = new EffectFGUIPoolContainer();
        poolEffectFguiPoolContainer.registEffectPool("CommonFloatingText", "ItemFloatingText");
    }

    public void showFloatText(Vector3 pos, FloatTextData floatData)
    {
        long longVal = floatData.val;
        var tmpVal = Math.Abs(longVal);
        string text = null;
        if (floatData.isHeal)
        {
            text = "+" + tmpVal;
        }
        else if (floatData.isSuck)
        {
            text = "吸血+" + tmpVal;
        }
        else if (floatData.isParry)
        {
            text = "格挡-" + tmpVal;
        }
        else if (floatData.isDodge)
        {
            text = "闪避";
        }
        else
        {
            text = "-" + tmpVal;
        }

        ItemFloatingTextLogic itemFloatingTextLogic =
            poolEffectFguiPoolContainer.playEffect<ItemFloatingTextLogic>("CommonFloatingText", "ItemFloatingText");
        var floatText = itemFloatingTextLogic.model as ItemFloatingText;
        if (floatText.parent != model)
        {
            model.AddChildAt(floatText, model.numChildren);
        }
        else
        {
            model.SetChildIndex(floatText, model.numChildren);
        }

        floatText.itemTextInfo.numLb.text = text;
        string fontUrl = FontUrl.YellowFont;
        floatText.typeControl.selectedIndex = EnumBattleFloatType.num;
        floatText.stateControl.selectedIndex = EnumBattleFloatState.normal;
        if (floatData.isHeal)
        {
            fontUrl = FontUrl.GreenFont;
        }
        else
        {
            if (floatData.isCrit)
            {
                fontUrl = FontUrl.redFont;
                floatText.stateControl.selectedIndex = EnumBattleFloatState.crit;
            }
            else if (floatData.isDodge)
            {
                floatText.stateControl.selectedIndex = EnumBattleFloatState.dodge;
            }
            else if (floatData.isParry)
            {
                floatText.stateControl.selectedIndex = EnumBattleFloatState.parry;
            }
            else if (floatData.isSuck)
            {
                floatText.stateControl.selectedIndex = EnumBattleFloatState.suck;
                fontUrl = FontUrl.GreenFont;
            }
            else if (floatData.isReflect)
            {
                floatText.stateControl.selectedIndex = EnumBattleFloatState.reflect;
            }
        }

        floatText.itemTextInfo.numLb.font = fontUrl;
        floatText.position = pos;

        // if (playEffectType == 1)
        // {
        //     itemFloatingTextLogic.playFGUIAction(pos, isCrit, 1, (() =>
        //     {
        //         if (!itemFloatingTextLogic.IsDisposed())
        //         {
        //             poolEffectFguiPoolContainer.back(itemFloatingTextLogic);
        //         }
        //     }));
        // }
        // else if (playEffectType == 2)
        {
            itemFloatingTextLogic.playTweenAction(pos, floatData.isCrit , 1, (() =>
            {
                if (!itemFloatingTextLogic.IsDisposed())
                {
                    poolEffectFguiPoolContainer.back(itemFloatingTextLogic);
                }
            }));
        }
    }
}

public class EnumBattleFloatType
{
    public const int num = 0;
    public const int icon = 1;
}

public class EnumBattleFloatState
{
    public const int normal = 0;
    public const int crit = 1;
    public const int dodge = 2;
    public const int parry = 3;
    public const int suck = 4;
    public const int reflect = 5;
}

/// <summary>
/// 飘字数据
/// </summary>
public class FloatTextData
{
    // 数值
    public long val;
    
    // 是否治疗
    public bool isHeal;

    // 是否暴击
    public bool isCrit;

    // 是否格挡
    public bool isParry;
    
    // 是否闪避
    public bool isDodge;

    // 是否吸血
    public bool isSuck;

    // 是否反伤
    public bool isReflect;
}

/// <summary>
/// 字体路径
/// </summary>
public class FontUrl
{
    public const string redFont = "ui://d76p84j5qqr0eaaa9a";
    public const string GreenFont = "ui://d76p84j5qqr0eaaaao";
    public const string YellowFont = "ui://d76p84j5qqr0eaaaap";
    public const string BlueFont = "ui://d76p84j5qqr0eaaaan";
}
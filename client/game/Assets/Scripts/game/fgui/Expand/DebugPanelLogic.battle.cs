/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using System.Collections.Generic;
using System.Reflection;
using System.Text;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using SprotoType;
using UnityEngine;


public partial class DebugPanelLogic : BaseLogic
{
    public void battleTesting(SList<DebugItemInfo> list)
    {
        list.add(new DebugItemInfo()
        {
            name = "设置战斗关卡难度 0.1-无限大",
            newLine = false,
            des = $"请输入难度系数,当前难度系数：{AdventureSystemUtils.battleMonsterDifficulty}",
            onExecFunc = (info) =>
            {
                if (info.floatArgs == null || info.floatArgs.Length < 1)
                {
                    return;
                }

                AdventureSystemUtils.battleMonsterDifficulty = info.floatArgs[0];
                model.tipsLb.text = $"请输入难度系数,当前难度系数：{AdventureSystemUtils.battleMonsterDifficulty}";
            }
        });
    }

// #endif
}
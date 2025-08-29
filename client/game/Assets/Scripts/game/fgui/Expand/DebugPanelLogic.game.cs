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
    public void gameTesting(SList<DebugItemInfo> list)
    {
        list.add(new DebugItemInfo()
        {
            name = "获取资源",
            newLine = false,
            des = "请输入资源ID,数量(或者数量)",
            onExecFunc = (info) =>
            {
                model.tipsLb.text = info.des;
                if (info.args == null || info.args.Length < 1)
                {
                    return;
                }

                int resId = 0;
                int num = 0;
                if (info.args.Length == 1)
                {
                    num = info.args[0];
                }
                else if (info.args.Length == 2)
                {
                    resId = info.args[0];
                    num = info.args[1];
                }

                if (resId == 0)
                {
                    Type type = typeof(GResType);
                    FieldInfo[] field =
                        type.GetFields(BindingFlags.Public | BindingFlags.Static | BindingFlags.FlattenHierarchy);
                    foreach (var fieldInfo in field)
                    {
                        if (fieldInfo.Name == "size")
                        {
                            continue;
                        }

                        int value = (int) fieldInfo.GetValue(null);
                        if (!GPlayer.data.res.resDict.ContainsKey(value))
                        {
                            GPlayer.data.res.resDict[value] = new ResData(value, 0);
                        }
                    }

                    
                }
                else
                {
                    if (!GPlayer.data.res.resDict.ContainsKey(resId))
                    {
                        GPlayer.data.res.resDict[resId] = new ResData(resId, 0);
                    }
                }
            }
        });
        
        list.add(new DebugItemInfo()
        {
            name = "拉起广告",
            newLine = false,
            des = "请输入法宝id, 数量",
            onExecFunc = (info) =>
            {
                var _adType = 1;
                GameC.ad.showAd(_adType, ((playType) =>
                {
                    Ctrl.log("广告播放完成！");
                    
                }), (data =>
                {
                    TopTextInfoLogic.show(new TopTextInfoData()
                    {
                        info = data.message,
                    });
                }));
            }
        });
        
        list.add(new DebugItemInfo()
        {
            name = "清除今日数据",
            newLine = false,
            des = "",
            onExecFunc = (info) =>
            {
                var tmpTime = UserSystemUtils.getCurServerTimeMillis();
                tmpTime = tmpTime - TimeUtils.dayTime;
                GPlayer.data.user.timeData.curServerTime = tmpTime;
            }
        });
    }
// #endif
}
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
    public void performanceTesting(SList<DebugItemInfo> list)
    {
        list.add(new DebugItemInfo()
        {
            name = "内存占用总大小",
            newLine = false,
            des = "内存占用总大小",
            onExecFunc = (info) =>
            {
                UnityEngine.Object[]
                    allResources = Resources.FindObjectsOfTypeAll(typeof(UnityEngine.Object)); // 获取所有资源对象

                float totalSize = 0;
                foreach (UnityEngine.Object resource in allResources)
                {
                    if (resource is Texture2D texture2D && !StringUtils.isNullOrEmpty(resource.name))
                    {
                        // string path = AssetDatabase.GetAssetPath(texture2D);
                        // if (path.IndexOf("Assets") != -1)
                        {
                            float size = texture2D.width * texture2D.height * 4 / 1024.0f / 1024.0f;
                            totalSize += size;
                            if (size > 1)
                            {
                                Ctrl.log("[纹理] " + texture2D.name);
                            }
                        }
                    }
                }

                info.des = $"内存占用总大小：{totalSize}M";
            }
        });

        list.add(new DebugItemInfo()
        {
            name = $"低性能\n（{openLowPerformance}）",
            newLine = false,
            des = "低性能测试",
            onExecFunc = (info) =>
            {
                openLowPerformance = !openLowPerformance;
                info.btnModel.title = $"低性能\n（{openLowPerformance}）";
            }
        });
    }

// #endif
}
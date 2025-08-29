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


/// <summary>
/// debug信息
/// </summary>
public partial class DebugPanelData : IShowData
{
}

public partial class DebugPanelLogic : BaseLogic
{
    public bool guildExpeditionFlag = false;
// #if UNITY_EDITOR

    /// <summary>
    /// 冒险地点计数
    /// </summary>
    public static IntIntMap placeMap = new IntIntMap();

    public static int placeNum = 0;

    private bool isGuide = false;

    public static Action<bool> guideHandle = null;

    bool legendArenaSettle = false;

    private bool isAutoGetEquip = false;

    /// <summary>
    /// 开启低性能模式
    /// </summary>
    public static bool openLowPerformance = false;

    public class DebugItemInfo
    {
        public bool newLine = false;
        public string name = "";
        public string des = "";
        public Action<DebugItemInfo> onExecFunc;
        public int[] args;
        public float[] floatArgs;
        public GButton btnModel;
    }

    public override void onShow()
    {
        model.execBtn.onClick.Set(() => { });

        SList<DebugItemInfo> list = new SList<DebugItemInfo>();

        model.ctrlGroup.draggable = true;
        model.ctrlGroup.showBtn.onClick.Add((() => { model.show.selectedPage = "显示"; }));
        model.ctrlGroup.hideBtn.onClick.Add((() => { model.show.selectedPage = "隐藏"; }));

        model.point.draggable = true;
        addIntervalFunc((int dt) =>
        {
            var globalPos = model.point.LocalToGlobal(Vector2.zero);
            model.pos.setTextParams(globalPos.ToString(), GRoot.inst.GlobalToLocal(globalPos).ToString(),
                Stage.inst.GlobalToLocal(globalPos).ToString() 
                + $"\n 按下时间（区分快滑慢滑）：{LayerHeroLogic.touchTime}"
                + $"\n 滑动最大距离：{LayerHeroLogic.moveDistance}");

            var obj = Stage.inst.HitTest(Stage.inst.GlobalToLocal(globalPos) + new Vector2(0, 35), true);

            if (obj != null && obj.gOwner != null && obj.gOwner.name != "__ggph" && obj.gOwner.name != "")
            {
                model.touchMask.alpha = 0.4f;
                var globalPos2 = obj.LocalToGlobal(new Vector2(0, 0));
                model.touchMask.position = model.touchMask.parent.GlobalToLocal(globalPos2);
                model.touchMask.pivotAsAnchor = obj.gOwner.pivotAsAnchor;
                model.touchMask.size = obj.gOwner.size;
            }
            else
            {
                model.touchMask.alpha = 0;
            }

            model.targetName.text = obj?.gOwner?.name == null ? "" : obj?.gOwner?.name;
        }, 16);

        getDebugInfo(list);
        int index = 0;
        list.forEach(((DebugItemInfo info) =>
        {
            if (info.newLine)
            {
                model.list.AddChild(UIPackage.CreateObject("Expand", "debugLine"));
            }

            GButton btn = UIPackage.CreateObject("Expand", "debugBtn") as GButton;
            model.list.AddChild(btn);
            info.btnModel = btn;
            btn.title = info.name;
            btn.onClick.Set((() =>
            {
                string[] args = model.inputLb.text.Split(',');
                try
                {
                    try
                    {
                        info.args = Array.ConvertAll(args, int.Parse);
                    }
                    catch (Exception e)
                    {
                    }
                    
                    try
                    {
                        info.floatArgs = Array.ConvertAll(args, float.Parse);
                    }
                    catch (Exception e)
                    {
                    }
                    
                    info.onExecFunc(info);
                    model.tipsLb.color = Color.black;
                }
                catch (Exception e)
                {
                    model.tipsLb.color = Color.red;
                    if (model.inputLb.text.IndexOf("需要输入参数：") == -1)
                    {
                        info.onExecFunc(info);
                    }
                }

                model.tipsLb.text = info.des;
            }));
        }));
        model.list.ResizeToFit();
        addIntervalFunc((i =>
        {
            model.graphicsOnStage.setTextParams(Stage.inst.gameObject.GetComponent<StageEngine>().GraphicsOnStage
                .ToString());
            model.objectsOnStage.setTextParams(Stage.inst.gameObject.GetComponent<StageEngine>().ObjectsOnStage
                .ToString());
        }), 1000);

        addIntervalFunc(
            (i =>
            {
                model.useTime.setTextParams(ShineBehavious.timeDriverUpdate.ToString(),
                    ShineBehavious.timeDriverFixUpdate.ToString(),
                    ShineBehavious.timeDriverLateUpdate.ToString(),
                    SceneVariants.battleUseTime.ToString());
            }), 300);
    }

    /// <summary>
    /// 填充debug内容
    /// </summary>
    /// <param name="list"></param>
    public void getDebugInfo(SList<DebugItemInfo> list)
    {
        gameTesting(list);
        battleTesting(list);
        performanceTesting(list);
    }
// #endif
}
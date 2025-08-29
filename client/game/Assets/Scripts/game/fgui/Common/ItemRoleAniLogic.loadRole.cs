/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using ShineEngine;
using Spine;
using Spine.Unity;
using UnityEngine;
using Object = UnityEngine.Object;

public partial class ItemRoleAniLogic : ItemLogic
{
    /// <summary>
    /// 刷新界面
    /// </summary>
    /// <param name="npcType">类型（英雄或者怪物）</param>
    /// <param name="id">角色Id(英雄或者怪物)</param>
    /// <param name="aniName">动作名字</param>
    public void bindAnim(string resName, int npctype = 1, float scale = 1)
    {
        if (!string.IsNullOrEmpty(_resName) && _resName.Equals(resName))
        {
            return;
        }

        resetAnim();
        _resName = resName;

        var resPath = resName.Replace(".prefab", "");
        loadVersionAsset(resName, ((b, s, arg3) =>
        {
            if (resName != _resName)
            {
                return;
            }

            if (!b)
            {
                Ctrl.log("加载失败：" + resName);
                return;
            }
            bindAnim(arg3 as GameObject,npctype, scale);
        }));
    }

    /// <summary>
    /// 刷新界面
    /// </summary>
    /// <param name="npcType">类型（英雄或者怪物）</param>
    /// <param name="id">角色Id(英雄或者怪物)</param>
    /// <param name="aniName">动作名字</param>
    private void bindAnim(GameObject assetObj, int npctype = 1, float scale = 1)
    {
        GameObject roleObj = GameObject.Instantiate(assetObj);
        initGraph(model,roleObj);
        try
        {
            spineAni = roleObj.GetComponent<SkeletonAnimation>();
            
            if (spineAni!= null && DebugPanelLogic.openLowPerformance)
            {
                spineAni.UpdateTiming = UpdateTiming.ManualUpdate;
            }
            spineAni.transform.localScale = Vector3.one * (45 * scale);
            
            updateAnim();
            resetSpineSpeed();
        }
        catch (Exception e)
        {
            Ctrl.errorLog("loadVersionAsset " + e);
        }
    }
    
    /// <summary>
    /// 重置动画信息，取消绑定，销毁资源等
    /// </summary>
    public void resetAnim(bool isDestroy = false)
    {
        if (!string.IsNullOrEmpty(_resName))
        {
            unLoadVersionAsset(_resName);
            _resName = "";
        }

        if (spineAni != null)
        {
            spineAni.state.GetCurrent(0).Complete -= onComplete;
            GameObject.Destroy(spineAni.gameObject);
        }

        spineAni = null;
        spineAniRenderer = null;
        _targetAnim = BattleAnimationName.idle;
        _isLoop = true;
    }
    
    /// <summary>
    /// 获取fgui绑定对象
    /// </summary>
    /// <returns></returns>
    public GGraph initGraph(GComponent parent,GameObject gameObject)
    {
        // if (graph == null)
        {
            graph = model.roleLoader;
            graph.name = gameObject.name;
            graph.AddRelation(parent, RelationType.Center_Center);
            graph.SetHome(parent);
            GoWrapper gw = new GoWrapper(gameObject);
            gw.name = gameObject.name;
            gw.gameObject.name = gw.name;
            graph.SetNativeObject(gw);
            parent.AddChild(graph);
            graph.SetPivot(0.5f, 0.5f);
            graph.position = Vector3.zero;
            // gameObject.transform.localPosition = Vector3.zero;
        }
        return graph;
    }
}
/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using ShineEngine;
using Spine;
using Spine.Unity;
using UnityEngine;
using Object = UnityEngine.Object;

public partial class ItemSpineAnimLogic : ItemLogic
{
    private GGraph graph;

    /// <summary>
    /// 动画组件，只有加载完成后才会赋值，加载没有完成也不影响播放动画
    /// </summary>
    private SkeletonAnimation spineAni;

    /// <summary>
    /// 动画资源，想着卸载，内存释放
    /// </summary>
    private string _resName;

    /// <summary>
    /// 目标播放动作
    /// </summary>
    private string _targetAnim;

    /// <summary>
    /// 是否循环
    /// </summary>
    private bool _isLoop;

    private int spineUpdateIndex;

    /// <summary>
    /// 播放完成回调
    /// </summary>
    private Action playOver;

    public SkeletonAnimation getSkeletonAnimation()
    {
        return spineAni;
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        resetSpineSpeed();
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
        _targetAnim = "";
        _isLoop = true;
    }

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

            bindAnim(arg3 as GameObject, npctype, scale);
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
        initGraph(model, roleObj);
        try
        {
            spineAni = roleObj.GetComponent<SkeletonAnimation>();

            if (spineAni != null && DebugPanelLogic.openLowPerformance)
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
    /// 获取fgui绑定对象
    /// </summary>
    /// <returns></returns>
    public GGraph initGraph(GComponent parent, GameObject gameObject)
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

    /// <summary>
    /// 播放动画
    /// </summary>
    /// <param name="anim"></param>
    /// <param name="isLoop"></param>
    public void playAnim(string anim, bool isLoop = false, Action over = null, float startTime = 0)
    {
        if (_targetAnim == anim && (anim == BattleAnimationName.run || anim == BattleAnimationName.idle))
        {
            return;
        }

        _targetAnim = anim;
        _isLoop = isLoop;
        this.playOver = over;
        updateAnim(startTime);
    }

    /// <summary>
    /// 加载完成后，或者更新要播放的动画后，触发跟进播放目标动画，只有非loop动画才需要监听回调
    /// </summary>
    private void updateAnim(float startTime = 0)
    {
        if (spineAni != null)
        {
            if (!isHaveAbumationClip(_targetAnim))
            {
                return;
            }

            // Ctrl.log("播放动画：" + _targetAnim ,_isLoop,spineAni.name);
            TrackEntry trackEntry = spineAni.state.GetCurrent(0);
            if (trackEntry != null && !trackEntry.Loop && !trackEntry.IsComplete)
            {
                trackEntry.Complete -= onComplete;
            }

            var anim = spineAni.state.SetAnimation(0, _targetAnim, _isLoop);

            anim.TrackTime = startTime;


            if (!_isLoop)
            {
                anim.Complete += onComplete;
            }
        }
    }

    public void updateAnimScale(float timeScale)
    {
        if (spineAni != null)
        {
            spineAni.timeScale = timeScale;
        }
    }


    /// <summary>
    /// 播放某些动画后
    /// </summary>
    /// <param name="trackEntry"></param>
    private void onComplete(TrackEntry trackEntry)
    {
        trackEntry.Complete -= onComplete;
        this.playOver?.Invoke();
    }

    /// <summary>
    /// 是否有该动画片段
    /// </summary>
    public bool isHaveAbumationClip(string clipName)
    {
        if (spineAni != null)
        {
            return spineAni.skeleton.Data.FindAnimation(clipName) != null;
        }

        return false;
    }

    /// <summary>
    /// 返回当前正在播放的动画
    /// </summary>
    public string getCurrentAnim()
    {
        return _targetAnim;
    }

    public void resetSpineSpeed()
    {
        if (!DebugPanelLogic.openLowPerformance)
            return;
        if (spineUpdateIndex > 0)
        {
            removeIntervalFunc(spineUpdateIndex);
        }

        spineUpdateIndex = addIntervalFunc(updateSpine, 32);
    }

    void updateSpine(int v)
    {
        if (spineAni != null)
        {
            spineAni.UpdateMode = UpdateMode.EverythingExceptMesh;
            spineAni.Update((float) v / 1000);
            spineAni.LateUpdateMesh();
            spineAni.UpdateMode = UpdateMode.Nothing;
        }
    }
}
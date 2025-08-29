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
    private GGraph graph;

    /// <summary>
    /// 动画组件，只有加载完成后才会赋值，加载没有完成也不影响播放动画
    /// </summary>
    private SkeletonAnimation spineAni;

    /// <summary>
    /// 配合做受伤特效用
    /// </summary>
    private Renderer spineAniRenderer;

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

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        resetSpineSpeed();
    }

    /// <summary>
    /// 播放动画
    /// </summary>
    /// <param name="anim"></param>
    /// <param name="isLoop"></param>
    public void playAnim(string anim, bool isLoop = false)
    {
        if (_targetAnim == anim && (anim == BattleAnimationName.run || anim == BattleAnimationName.idle))
        {
            return;
        }

        _targetAnim = anim;
        _isLoop = isLoop;
        updateAnim();
    }

    /// <summary>
    /// 播放受伤特效
    /// </summary>
    /// <param name="val"></param>
    public void playBeHitEffect(float val)
    {
        if (spineAni == null)
        {
            return;
        }

        if (spineAniRenderer == null)
        {
            spineAniRenderer = spineAni.GetComponent<Renderer>();
        }

        if (spineAniRenderer != null)
        {
            spineAniRenderer.material.SetFloat("_FillPhase", val);
        }
    }

    /// <summary>
    /// 加载完成后，或者更新要播放的动画后，触发跟进播放目标动画，只有非loop动画才需要监听回调
    /// </summary>
    private void updateAnim()
    {
        if (spineAni != null)
        {
            if (!isHaveAbumationClip(_targetAnim))
            {
#if UNITY_EDITOR
                Ctrl.errorLog($"{spineAni.name} 缺少【{_targetAnim}】动画片段");
#endif
                return;
            }

            // Ctrl.log("播放动画：" + _targetAnim ,_isLoop,spineAni.name);
            TrackEntry trackEntry = spineAni.state.GetCurrent(0);
            if (trackEntry != null && !trackEntry.Loop && !trackEntry.IsComplete)
            {
                trackEntry.Complete -= onComplete;
            }

            var anim = spineAni.state.SetAnimation(0, _targetAnim, _isLoop);
            // if (_targetAnim.Equals("run"))
            {
                anim.TimeScale = GPlayer.data.adventure.speedRatio();
            }

            if (!_isLoop && _targetAnim != BattleAnimationName.dead)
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
    /// 播放某些非循环动画后，自动进入idle动画状态
    /// </summary>
    /// <param name="trackEntry"></param>
    private void onComplete(TrackEntry trackEntry)
    {
        trackEntry.Complete -= onComplete;
        spineAni.state.SetAnimation(0, BattleAnimationName.idle, true);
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
            spineAni.Update((float)v / 1000);
            spineAni.LateUpdateMesh();
            spineAni.UpdateMode = UpdateMode.Nothing;
        }
    }

    public override void onDispose()
    {
        base.onDispose();
        resetAnim();
    }
}
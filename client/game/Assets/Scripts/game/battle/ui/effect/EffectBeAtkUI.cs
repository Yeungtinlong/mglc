using System;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 序列帧手机特效
/// </summary>
public class EffectBeAtkUI : MonoBehaviour
{
    private Animator _ani;

    // 特效时长
    public float effectTime;
    
    /// <summary>
    /// 初始化
    /// </summary>
    public void checkInit()
    {
        if (_ani == null)
        {
            _ani = GetComponentInChildren<Animator>();
        }
    }

    /// <summary>
    /// 播放动画片段
    /// </summary>
    /// <param name="aniName"></param>
    public void playAniName(string aniName = "")
    { 
        checkInit();

        if (string.IsNullOrEmpty(aniName))
        {
            aniName = "effect_beatk";
        }
        
        var clip = getAnimationClip(aniName);
        if (clip == null)
        {
            Ctrl.errorLog(string.Format("播放受击特效动画失败, clipName: {0} 未找到", aniName));
            return;
        }

        if (clip.isLooping)
        {
            Ctrl.errorLog(string.Format("播放受击特效动画失败, clipName: {0} 是循环特效", aniName));
            return;
        }

        effectTime = clip.length;
        _ani.Play(aniName);
    }
    
    private void Update()
    {
        effectTime -= Time.deltaTime;
        if (effectTime <= 0)
        {
            BattleObjectPool.instance.backToPool(gameObject);
        }
    }
    
    /// <summary>
    /// 获取指定名称的动画片段
    /// </summary>
    /// <param name="clipName">动画片段名称</param>
    /// <returns>AnimationClip对象</returns>
    private AnimationClip getAnimationClip(string clipName)
    {
        RuntimeAnimatorController runtimeAnimatorController = _ani.runtimeAnimatorController;
        foreach (AnimationClip clip in runtimeAnimatorController.animationClips)
        {
            if (clip.name == clipName)
            {
                return clip;
            }
        }
        return null;
    }
}
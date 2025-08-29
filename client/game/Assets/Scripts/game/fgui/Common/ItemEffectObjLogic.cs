/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using Object = UnityEngine.Object;

public partial class ItemEffectObjLogic : ItemLogic
{
   private GameObject _effectObj = null;

    private string _effectType = "";

    private Action playOver;

    /// <summary>
    /// 加载特效
    /// </summary>
    public void loadEffect(string effectType, Action over = null)
    {
        _effectType = effectType;
        loadVersionAsset(effectType, (b, s, arg3) =>
        {
            if (_effectObj == null && b)
            {
                _effectObj = Object.Instantiate(arg3 as GameObject);
                GoWrapper wrapper = new GoWrapper(_effectObj);
                wrapper.supportStencil = true;
                model.effectObj.SetNativeObjectAndDestroyLast(wrapper);
                model.effectObj.visible = false;
            }

            over?.Invoke();
        });
    }

    /// <summary>
    /// 加载特效
    /// </summary>
    public void reLoadEffect(string effectType, Action over = null)
    {
        if (effectType == _effectType)
        {
            over?.Invoke();
            return;
        }
        
        _effectType = effectType;
        loadVersionAsset(effectType, (b, s, arg3) =>
        {
            if (b)
            {
                if (_effectObj != null)
                {
                    destoryObj();
                }
                _effectObj = Object.Instantiate(arg3 as GameObject);
                GoWrapper wrapper = new GoWrapper(_effectObj);
                wrapper.supportStencil = true;
                model.effectObj.SetNativeObjectAndDestroyLast(wrapper);
                model.effectObj.visible = false;
            }
            over?.Invoke();
        });
    }
    
    public void playEffect()
    {
        playEffect(null,0);
    }
    
    public void playEffect(float hideTime = 0)
    {
        playEffect(null,hideTime);
    }

    public void playEffect(GameObject effectObj, Action playOver = null)
    {
        destoryObj();
        _effectObj = Object.Instantiate(effectObj);
        GoWrapper wrapper = new GoWrapper(_effectObj); 
        wrapper.supportStencil = true;
        model.effectObj.SetNativeObjectAndDestroyLast(wrapper);
        playEffect(playOver);
    }

    /// <summary>
    /// 播放特效
    /// </summary>
    public void playEffect(Action playOver,float hideTime = 0)
    {
        this.playOver = playOver;
        if (_effectObj == null)
        {
            loadEffect(_effectType, () => { play(hideTime); });
        }
        else
        {
            play(hideTime);
        }
    }

    private void play(float hideTime = 0)
    {
        if (IsDisposed() || _effectObj == null)
        {
            return;
        }

        SList<ParticleSystem> particleSystems = new SList<ParticleSystem>();
        model.effectObj.visible = true;
        ParticleSystemUtils.getAllParticleSystems(ref particleSystems, _effectObj.transform);
        particleSystems.forEach(ps => { ps.Play(); });
        var time = hideTime != 0 ? hideTime : ParticleSystemUtils.getParticleSystemLength(_effectObj.transform);
        if (time > 0)
        {
            addTimeOutFunc(hideEffect, (int)(time * 1000));
        }
    }

    /// <summary>
    /// 隐藏特效
    /// </summary>
    public void hideEffect()
    {
        model.effectObj.visible = false;
        if (_effectObj != null)
        {
            SList<ParticleSystem> particleSystems = new SList<ParticleSystem>();
            ParticleSystemUtils.getAllParticleSystems(ref particleSystems, _effectObj.transform);
            particleSystems.forEach(ps => { ps.Stop(); });
        }

        playOver?.Invoke();
    }

    /// <summary>
    /// 设置缩放
    /// </summary>
    /// <param name="localScale"></param>
    public void setScale(Vector3 localScale)
    {
        if (_effectObj != null && _effectObj.transform.childCount > 0)
        {
            var childObj = _effectObj.transform.GetChild(0);
            childObj.localScale = localScale;
        }    
    }
    
    public void destoryObj()
    {
        if (_effectObj != null)
        {
            GameObject.DestroyImmediate(_effectObj);
        }
    }

    public string key { get; set; }

    public void onUse(AssetsObjectPool pool)
    {
    }

    public void clear()
    {
        _effectType = "";
        destoryObj();
    }
}
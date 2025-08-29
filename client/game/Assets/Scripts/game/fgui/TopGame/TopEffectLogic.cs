/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;

public partial class TopEffectData : IShowData
{
    public string effectName;
    public Vector2 pos;
}

public partial class TopEffectLogic : BaseLogic
{
    private static EffectPoolContainer poolEffectContainer = null;
    private static GameObject gamePoolScene;
    private EffectAssetsObject _effectObj;
    private GoWrapper wrapper;

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        config.isCenter = true;
        config.isNotFullScreen = true;
    }

    public static void showTopEffectLogic(TopEffectData effectData, Action<bool> showOver = null)
    {
        if (StringUtils.isNullOrEmpty(effectData.effectName))
        {
            return;
        }

        TopEffectLogic.show(effectData,showOver);
    }

    public override void onShow()
    {
        if (!StringUtils.isNullOrEmpty(showData.effectName))
        {
            showEffect3d();
        }
    }

    public void showEffect3d()
    {
        TopEffectLogic.registEffectPool();

        string effectName = showData.effectName.Replace(".prefab", "");
        if (!poolEffectContainer._poolDict.contains(effectName))
        {
            loadEffectObj(showData.effectName, () => { loadEffect(effectName); });
        }
        else
        {
            loadEffect(effectName);
        }
    }


    /// <summary>
    /// 加载特效
    /// </summary>
    public void loadEffect(string effectName)
    {
        _effectObj = poolEffectContainer.playEffect(effectName);
        if (_effectObj == null)
        {
            dispose(serialID);
            return;
        }

        _effectObj.isAutoBack = false;
        wrapper = new GoWrapper(_effectObj.gameObject);
        wrapper.supportStencil = true;
        model.effectObj.SetNativeObject(wrapper);
        model.effectObj.visible = false;
        play();
    }

    private void play()
    {
        SList<ParticleSystem> particleSystems = new SList<ParticleSystem>();
        model.effectObj.visible = true;
        var time = ParticleSystemUtils.getParticleSystemLength(_effectObj.transform);
        ParticleSystemUtils.getAllParticleSystems(ref particleSystems, _effectObj.transform);
        particleSystems.forEach(ps => { ps.Play(); });
        addTimeOutFunc(backPool, (int) ((time < 0 ? 1 : time) * 1000));
    }

    /// <summary>
    /// 放回对象池
    /// </summary>
    public void backPool()
    {
        model.effectObj.visible = false;
        wrapper.wrapTarget = null;
        if (_effectObj != null)
        {
            SList<ParticleSystem> particleSystems = new SList<ParticleSystem>();
            ParticleSystemUtils.getAllParticleSystems(ref particleSystems, _effectObj.transform);
            particleSystems.forEach(ps => { ps.Stop(); });
            _effectObj.transform.parent = gamePoolScene.transform;
            poolEffectContainer.back(_effectObj);
        }

        dispose(serialID);
    }

    /// <summary>
    /// 注册一个池子
    /// </summary>
    public static void registEffectPool()
    {
        if (poolEffectContainer != null)
        {
            return;
        }

        if (gamePoolScene == null)
        {
            gamePoolScene = new GameObject();
            gamePoolScene.name = "GamePoolScene";
        }

        poolEffectContainer = new EffectPoolContainer();
    }

    /// <summary>
    /// 加载一个资源
    /// </summary>
    /// <param name="effectName"></param>
    /// <param name="action"></param>
    public void loadEffectObj(string effectName, Action action)
    {
        AssetControl.loadVersionAsset(effectName, (b, s, arg3) =>
        {
            poolEffectContainer.registEffectPool(effectName.Replace(".prefab", ""), effectName);
            action?.Invoke();
        });
    }

    public override void onDispose()
    {
        base.onDispose();
    }
}
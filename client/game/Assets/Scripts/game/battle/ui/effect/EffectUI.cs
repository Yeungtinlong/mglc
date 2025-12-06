using System;
using UnityEngine;

public class EffectUI : MonoBehaviour
{
    [HideInInspector]
    private ParticleSystem[] particleSystems;

    // 是否自动回收
    [HideInInspector]
    public bool isAutoUse = false;

    [HideInInspector]
    public LineNewManager lineManager;

    public bool isInit;

    // 子弹Id
    public int bulletId;

    // 特效Id
    public int effectId;

    // 特效唯一标识
    public int effectSerialId;

    public Action overCb;
    private void Start()
    {
        init();
    }

    public void init()
    {
        if (isInit)
        {
            return;
        }
        
        var sortingEffectLayer = ConstantUtils.sortLayerEffect;
        if (effectId > 0)
        {
            var vfxConfig = GVfxTypeConfig.getG(effectId);
            if (!string.IsNullOrEmpty(vfxConfig.layer))
            {
                sortingEffectLayer = vfxConfig.layer;
            }
        }
        gameObject.layer = ConstantUtils.effectLayerId;
        if (particleSystems == null)
        {
            particleSystems = gameObject.GetComponentsInChildren<ParticleSystem>();
            if (particleSystems != null)
            {
                for (var i = 0; i < particleSystems.Length; i++)
                {
                    var renderer = particleSystems[i].GetComponent<ParticleSystemRenderer>();
                    particleSystems[i].gameObject.layer = ConstantUtils.effectLayerId;
                    if (renderer != null)
                    {
                        renderer.sortingLayerName = sortingEffectLayer;
                    }
                    particleSystems[i].Play();
                }
            }
        }

        // 线
        var lineArr = GetComponentsInChildren<LineRenderer>();
        for (var i = 0; i < lineArr.Length; i++)
        {
            lineArr[i].gameObject.layer = ConstantUtils.effectLayerId;
            lineArr[i].sortingLayerName = sortingEffectLayer;
        }
        
        // 拖尾
        var trailArr = GetComponentsInChildren<TrailRenderer>();
        for (var i = 0; i < trailArr.Length; i++)
        {
            trailArr[i].gameObject.layer = ConstantUtils.effectLayerId;
            trailArr[i].sortingLayerName = sortingEffectLayer;
        }
        
        lineManager = GetComponentInChildren<LineNewManager>();
        if (lineManager != null)
        {
            lineManager.init();    
        }
        else
        {
            var tmpLineManager = GetComponentInChildren<LineManager>();
            if (tmpLineManager != null)
            {
                lineManager = tmpLineManager.gameObject.AddComponent<LineNewManager>();
                lineManager.init();
            }
        }
        isInit = true;
    }
    
    void Update()
    {
        if (lineManager != null)
        {
            if (bulletId == 2001)
            {
                lineManager.bullet2001OnUpdate();
            }
            else
            {
                lineManager.onUpdate();
            }
        }
        
        if (!isAutoUse)
        {
            return;
        }
        
        bool allStopped = true;

        for (var i = 0; i < particleSystems.Length; i++)
        {
            if (!particleSystems[i].isStopped)
            {
                allStopped = false;
            }
        }

        if (allStopped) 
        {
            BattleObjectPool.instance.backToPool(gameObject);

            if (effectSerialId > 0)
            {
                BattleUIManager.instance.effectObjDict.Remove(effectSerialId);
                effectSerialId = 0;
            }
            overCb?.Invoke();
        }
    }

    public void setLineStartPos(Vector2 startPos)
    {
        if (lineManager != null)
        {
            lineManager.startPos = transform.InverseTransformPoint(startPos);
        }
    }
    
    public void setLinePos2(GameObject obj)
    {
        if (lineManager != null)
        {
            lineManager.pos2 = obj.transform;
        }
    }

    public void setBulletStartPos(Vector2 startPos)
    {
        if (lineManager != null)
        {
            lineManager.startPos = startPos;
        }
    }
}
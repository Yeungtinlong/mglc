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
                        renderer.sortingLayerName = ConstantUtils.sortLayerEffect;
                    }
                    particleSystems[i].Play();
                }
            }
        }

        var lineArr = GetComponentsInChildren<LineRenderer>();
        for (var i = 0; i < lineArr.Length; i++)
        {
            lineArr[i].gameObject.layer = ConstantUtils.effectLayerId;
            lineArr[i].sortingLayerName = "Effect";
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
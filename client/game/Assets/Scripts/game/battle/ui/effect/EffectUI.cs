using UnityEngine;

public class EffectUI : MonoBehaviour
{
    [HideInInspector]
    private ParticleSystem[] particleSystems;

    // 是否自动回收
    [HideInInspector]
    public bool isAutoUse = false;

    [HideInInspector]
    public LineManager lineManager;
    
    private void Start()
    {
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
                        renderer.sortingLayerName = "Effect" ;
                    }
                    particleSystems[i].Play();
                }
            }
        }
        
        lineManager = GetComponentInChildren<LineManager>();
    }
    
    void Update()
    {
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
}
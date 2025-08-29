using System;
using FairyGUI;
using ShineEngine;
using UnityEngine;

public class EffectAssetsObject : MonoBehaviour, IAssetsPoolObject
{
    private string _key;

    private GGraph graph;

    private AssetsObjectPool _inPool;

    private ParticleSystem[] particleSystems;
    
    private float[] particleSystemPlaybackSpeeds;

    /// <summary>
    /// 是否自动回收
    /// </summary>
    public bool isAutoBack = true;
    
    /// <summary>
    /// x轴缩放
    /// </summary>
    private float _scalePramV3X = 1;
    
    /// <summary>
    /// y轴缩放
    /// </summary>
    private float _scalePramV3Y = 1;
    
    public string key
    {
        set => _key = value;
        get => _key;
    }
    
    public GGraph curGraph
    {
        get => graph;
    }

    private void Start()
    {
        if (particleSystems == null)
        {
            particleSystems = gameObject.GetComponentsInChildren<ParticleSystem>();
        }
    }

    /// <summary>
    /// 获取粒子时长
    /// </summary>
    /// <param name="transform"></param>
    /// <returns></returns>
    public float getParticleSystemLength()
    {
        if (particleSystems == null)
        {
            particleSystems = transform.GetComponentsInChildren<ParticleSystem>();
        }

        float maxDuration = 0;
        for (int index = 0; index < particleSystems.Length; index++)
        {
            ParticleSystem ps = particleSystems[index];
            // ps.playbackSpeed 
            if (ps.loop)
                return -1;
            float dunration = 0f;
            dunration += getParticleSystemLength(ps);
            //是否有子关联
            int subEmittersCount = ps.subEmitters.subEmittersCount;
            float maxSubDuration = 0f;
            for (int i = 0; i < subEmittersCount; i++)
            {
                ParticleSystem particle = ps.subEmitters.GetSubEmitterSystem(i);
                float subDuration = getParticleSystemLength(particle);
                if (subDuration > maxSubDuration)
                    maxSubDuration = subDuration;
            }

            dunration += maxSubDuration;
            if (dunration > maxDuration)
            {
                maxDuration = dunration;
            }
        }

        return maxDuration;
    }

    /// <summary>
    /// 获取单个粒子时长
    /// </summary>
    /// <param name="ps"></param>
    /// <returns></returns>
    float getParticleSystemLength(ParticleSystem ps)
    {
        float dunration = 0f;
        if (ps != null && ps.enableEmission)
        {
            if (ps.loop)
            {
                return -1f;
            }

            if (ps.emissionRate <= 0)
            {
                dunration = ps.startDelay + ps.startLifetime;
            }
            else
            {
                dunration = ps.startDelay + Mathf.Max(ps.duration, ps.startLifetime);
            }
        }

        return dunration;
    }

    /// <summary>
    /// 获取fgui绑定对象
    /// </summary>
    /// <returns></returns>
    public GGraph initGraph(GComponent parent, int effectFlipType = EnumEffectFlipType.none,
        Vector3 pos = new Vector3())
    {
        if (graph == null)
        {
            transform.localScale = new Vector3(100, 100, 1);

            graph = new GGraph();
            graph.name = key;
            graph.AddRelation(parent, RelationType.Center_Center);
            graph.SetHome(parent);
            GoWrapper gw = new GoWrapper(gameObject);
            gw.name = key;
            gw.gameObject.name = gw.name;
            graph.SetNativeObject(gw);
            parent.AddChild(graph);
        }

        if (effectFlipType == EnumEffectFlipType.horizontalFlip)
        {
            graph.scaleX = -1;
        }
        else if (effectFlipType == EnumEffectFlipType.verticalFlip)
        {
            graph.scaleY = -1;
        }

        graph.position = pos;
        return graph;
    }

    void Update()
    {
        if (isAutoBack)
        {
            bool allStopped = true;

            for (var i = 0; i < particleSystems.Length; i++)
            {
                if (!particleSystems[i].isStopped)
                {
                    allStopped = false;
                }
            }

            if (allStopped && _inPool != null) 
            {
                _inPool.back(this);
            }
            else if (allStopped)
            {
                if (graph != null)
                {
                    graph.Dispose();
                }
                else
                {
                    Destroy(gameObject);
                }
            }
        }
        
    }

    public void clear()
    {
        _inPool = null;
        gameObject.SetActive(false);
    }

    public void onDestroy()
    {
        if (graph != null)
        {
            var gw = graph.displayObject as GoWrapper;
            if (gw != null && gw.wrapTarget != null)
            {
                gw.wrapTarget = null;
            }
            graph.Dispose();
        }
            
        Destroy(gameObject);
    }

    public void SetPos(Vector3 pos)
    {
        if (graph != null)
        {
            graph.position = pos;
        }
    }
    public void Active(bool flg)
    {
        gameObject.SetActive(flg);
    }

    public bool GetActive()
    {
        return gameObject.activeSelf;
    }
    
    public void setSpeedUp(float speedRate)
    {
        if (particleSystems == null)
        {
            particleSystems = gameObject.GetComponentsInChildren<ParticleSystem>();
        }

        for (var i = 0; i < particleSystems.Length; i++)
        {
            var tmpMain = particleSystems[i].main;
            tmpMain.simulationSpeed = speedRate;
        }
    }

    public void onUse(AssetsObjectPool pool)
    {
        isAutoBack = true;
        _inPool = pool;
        
        gameObject.SetActive(true);
        if (graph != null)
        {
            graph.SetScale(1, 1);
        }

        setTimeScale(1);
    }
    
    /// <summary>
    /// 设置X缩放
    /// </summary>
    /// <param name="scaleX"></param>
    public void setObjScaleX(float scaleX,float scaleY = 1,bool zFollowY = false) //z轴是否跟随y轴缩放
    {
        var y = transform.localScale.y / _scalePramV3Y * scaleY;
        var z = zFollowY ? y : transform.localScale.z;
        transform.localScale = new Vector3(transform.localScale.x / _scalePramV3X * scaleX, y, z);
        _scalePramV3X = scaleX;
        _scalePramV3Y = scaleY;
    }
    
    /// <summary>
    /// 设置X缩放
    /// </summary>
    /// <param name="scaleX"></param>
    public void setGraphScaleX(Vector2 scale)
    {
        if (graph == null)
        {
            return;
        }

        graph.scale = scale;
    }
    

    [Obsolete("Obsolete")]
    public void setTimeScale(float timeScale)
    {
        if (particleSystems == null)
        {
            return;
        }
        if (particleSystemPlaybackSpeeds == null)
        {
            particleSystemPlaybackSpeeds = new float[particleSystems.Length];
            for (int i = 0; i < particleSystems.Length; i++)
            {
                particleSystemPlaybackSpeeds[i] = particleSystems[i].playbackSpeed;
            }
        }
        
        for (int i = 0; i < particleSystems.Length; i++)
        {
            particleSystems[i].playbackSpeed = particleSystemPlaybackSpeeds[i] * timeScale;
        }
    }


}

/// <summary>
/// 特效翻转类型
/// </summary>
public class EnumEffectFlipType
{
    public const int none = 0;

    /// <summary>
    /// 横向反转
    /// </summary>
    public const int horizontalFlip = 1;

    /// <summary>
    /// 纵向反转
    /// </summary>
    public const int verticalFlip = 2;
}
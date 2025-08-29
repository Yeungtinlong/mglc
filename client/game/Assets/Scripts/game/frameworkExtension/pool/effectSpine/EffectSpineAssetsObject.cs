using System;
using FairyGUI;
using ShineEngine;
using Spine.Unity;
using UnityEngine;

public partial class EffectSpineAssetsObject : MonoBehaviour, IAssetsPoolObject
{
    private string _key;

    private GGraph graph;

    private AssetsObjectPool _inPool;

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

    private SkeletonAnimation skeletonAnimation;
    
    private ParticleSystem[] particleSystems;

    /// <summary>
    /// 回收倒计时
    /// </summary>
    private float _backDownTime;

    /// <summary>
    /// 移动动画id
    /// </summary>
    private int _moveTweenId;

    /// <summary>
    /// 获取fgui绑定对象
    /// </summary>
    /// <returns></returns>
    public GGraph initGraph(GComponent parent, Vector3 pos, int effectFlipType = EnumEffectFlipType.none,
        bool loop = false)
    {
        if (graph == null)
        {
            graph = new GGraph();
            graph.name = key;
            graph.AddRelation(parent, RelationType.Center_Center);
            graph.SetHome(parent);
            GoWrapper gw = new GoWrapper(gameObject);
            gw.name = key;
            gw.gameObject.name = gw.name;
            graph.SetNativeObject(gw);
            parent.AddChild(graph);
            skeletonAnimation = gameObject.GetComponentInChildren<SkeletonAnimation>();
            particleSystems = gameObject.GetComponentsInChildren<ParticleSystem>();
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
        gameObject.transform.localEulerAngles = Vector3.zero;
        _backDownTime = -1;
        if (skeletonAnimation != null)
        {
            var pathStrings = _key.Split('/');
            skeletonAnimation.ClearState();
            skeletonAnimation.state.SetAnimation(0, pathStrings[^1], loop);
            if (!loop)
            {
                var tempAni = skeletonAnimation.skeleton.Data.FindAnimation(pathStrings[^1]);
                if (tempAni != null)
                {
                    _backDownTime = tempAni.Duration;
                }
            }
        }
        else if (particleSystems != null)
        {
            if (!loop)
            {
                _backDownTime = getParticleSystemLength();
            }

            playParticleSystem();
        }
        
        

        return graph;
    }

    private void Update()
    {
        if (_backDownTime > 0)
        {
            _backDownTime -= Time.deltaTime;
            if (_backDownTime <= 0)
            {
                _inPool.back(this);
            }
        }
    }


    public void clear()
    {
        _inPool = null;
        gameObject.SetActive(false);
        if (_moveTweenId > 0)
        {
            Tween.normal.kill(_moveTweenId);
            _moveTweenId = 0;
        }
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

    public void onUse(AssetsObjectPool pool)
    {
        _inPool = pool;

        gameObject.SetActive(true);
        if (graph != null)
        {
            graph.SetScale(1, 1);
        }

        if (_moveTweenId > 0)
        {
            Tween.normal.kill(_moveTweenId);
        }
    }

    /// <summary>
    /// 设置X缩放
    /// </summary>
    /// <param name="scaleX"></param>
    public void setObjScaleX(float scaleX, float scaleY = 1, bool zFollowY = false) //z轴是否跟随y轴缩放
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

    /// <summary>
    /// 指定时间移动到指定位置
    /// </summary>
    /// <param name="pos"></param>
    /// <param name="time"></param>
    /// <param name="isBack"></param>
    public void moveTo(Vector3 pos, float time, bool isBack = false,bool isLookAt = false)
    {
        if (graph == null)
        {
            return;
        }
        
        var dicPos = pos - graph.position;
        var startPos = graph.position;
        if (isLookAt)
        {
            double angleRadians = Math.Atan2(pos.y - startPos.y, pos.x - startPos.x);
            double angleDegrees = angleRadians * (180 / Math.PI);
            gameObject.transform.localEulerAngles = new Vector3(0, 0, -(float)angleDegrees);
        }
        _moveTweenId = Tween.normal.create(0, 1, (int)(time * 1000), (pro) =>
        {
            try
            {
                graph.position = startPos + dicPos * pro;
            }
            catch (Exception e)
            {
                Tween.normal.kill(_moveTweenId);
                _moveTweenId = 0;
            }
        }, () =>
        {
            try
            {
                _moveTweenId = -1;
                if (isBack)
                {
                    _inPool.back(this);
                }
            }
            catch (Exception e)
            {
                Tween.normal.kill(_moveTweenId);
                _moveTweenId = 0;
            }
        });

    }
}
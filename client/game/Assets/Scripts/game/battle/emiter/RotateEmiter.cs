using ShineEngine;
using UnityEngine;

/// <summary>
/// 旋转发射器：发射可配置数量的大刀子弹，围绕主角旋转（这个发射器发射的子弹直接交给scene来旋转，子弹manager不负责处理了）
/// </summary>
public partial class RotateEmiter : BaseEmiter
{
    // 子弹数
    public int bulletNum;
    
    // 射程
    public float range;

    /// 旋转速度（度/秒）
    public float rotateSpeed;
    
    // 离防御塔的距离
    public float distance = 0.3f;

    // 是否旋转中
    public bool _isRotating;
    
    private bool isInit;

    // 是否启动
    public bool isStart = false;

    // 下次检查怪物时间
    public float nextCheckTime;
    
    public override void update(float delay)
    {
        if (!isStart)
        {
            resetData();
            isStart = true;
        }
        
        if (isInit)
        {
            checkMonster();
            damage(delay);
            return;
        }

        var targetList = getTargetList();
        if (targetList.Count > 0)
        {
            isInit = true;
            bulletFireEffect();
            emit();  
            unit.bxHeadShow();
            _isRotating = true;
        }
    }

    public void emit()
    {
        var paramList = new SList<RotateBulletCreateParam>();
        
        float angleStep = 360f / Mathf.Max(1, bulletNum);
        for (int i = 0; i < bulletNum; i++)
        {
            float initialAngle = angleStep * i;
            Vector2 ownerPos = unit.posVec;
            float rad = initialAngle * Mathf.Deg2Rad;
            Vector2 startPos = ownerPos + new Vector2(Mathf.Cos(rad), Mathf.Sin(rad)) * distance;
        
            if (initialAngle >= 360f) initialAngle -= 360f;
            if (initialAngle < 0f) initialAngle += 360f;
        
            var angle = initialAngle - 90f;
            
            paramList.add(new RotateBulletCreateParam()
            {
                pos = startPos,
                angle = angle,
            });
        }

        if (paramList.Count > 0)
        {
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.createBullet,
                serialId = unit.unitSerialId,
                bulletId = bulletId,
                rotateBulletParamList = paramList,
            });
        }
    }

    /// <summary>
    /// 检查怪物
    /// </summary>
    public void checkMonster()
    {
        if (Time.time >= nextCheckTime)
        {
            nextCheckTime = Time.time + 0.2F;
            var targetList = getTargetList();
            
            if (targetList.Count == 0)
            {
                if (_isRotating)
                {
                    destoryBullet();
                    unit.playIdleAni();
                    unit.bxHeadHide();
                    _isRotating = false;    
                }
            }
            else if (!_isRotating)
            {
                resetData();
                unit.playPgAtkAni();
            }
        }
    }

    /// <summary>
    /// 销毁子弹
    /// </summary>
    public void destoryBullet()
    {
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.hideBullet,
            serialId = unit.unitSerialId,
            bulletId = bulletId,
        });
    }

    /// <summary>
    /// 获取目标
    /// </summary>
    /// <returns></returns>
    public SList<BaseUnit> getTargetList()
    {
        return unit.findTarget(new BattleFindTargetParam()
        {
            findTargetType = skillObj.skillConfig.targeting,
            emiter = skillObj.emiter,
            count = 1,
        });
    }
    
    /// <summary>
    /// 子弹发射特效
    /// </summary>
    public void bulletFireEffect()
    {
        // 子弹发射特效
        var bulletConfig = GBattleBulletConfig.getG(bulletId);
        if (bulletConfig.effectid > 0)
        {
            bulletEffectSerialId = BattleManager.instance.getAndIncrSerialId();
            bulletFireEffect(bulletEffectSerialId, bulletConfig);
        }
    }

    /// <summary>
    /// 是否旋转中
    /// </summary>
    /// <returns></returns>
    public bool isRotating()
    {
        return _isRotating;
    }
    
    public override void resetData()
    {
        base.resetData();
        isInit = false;
        _isRotating = false;
        nextFireTime = GBattleBulletConfig.getG(bulletId).bullettime;
    }
}
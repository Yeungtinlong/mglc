using ShineEngine;
using UnityEngine;

/// <summary>
/// 扇形发射器：可配置角度，多波次发射
/// </summary>
public class FanEmiter : BaseEmiter
{
    // 扇形角度（度）
    public float fanAngle;
    
    // 每波子弹数量
    public int bulletsPerWave;
    
    // 总波数
    public int totalWaves;
    
    // 波间间隔时间
    public float waveInterval;
    
    // 当前波数
    public int currentWave;
    
    // 下次波次发射时间
    public float nextWaveTime;
    
    // 是否正在发射
    public bool isEmitting = false;

    // 目标方向
    public Vector2 targetDir = Vector2.right;
    
    public override void update(float delay)
    {
        // 如果还没开始发射，开始第一波
        if (!isEmitting && currentWave < totalWaves)
        {
            isEmitting = true;
            nextWaveTime = 0f; // 立即发射第一波
        }
        
        // 如果正在发射且还有波次
        if (isEmitting && currentWave < totalWaves)
        {
            nextWaveTime -= delay;
            
            if (nextWaveTime <= 0)
            {
                if (currentWave == 0)
                {
                    // 子弹发射特效
                    var bulletConfig = GBattleBulletConfig.getG(bulletId);
                    if (bulletConfig.effectid > 0)
                    {
                        bulletEffectSerialId = BattleManager.instance.getAndIncrSerialId();
                        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                        {
                            type = Battle2SceneType.fireBulletEffect,
                            bulletId = bulletId,
                            pos = firePos,
                            bulletEffectSerialId = bulletEffectSerialId,
                        });
                    }
                }
                emitWave();
                currentWave++;
                nextWaveTime = waveInterval;
                
                if (currentWave >= totalWaves && skillObj != null && BattleSkillCastOverType.isEmitOver(skillObj.skillConfig.castOverType))
                {
                    if (skillObj.skillConfig.castOverTime > 0)
                    {
                        TimeDriver.instance.setTimeOut(skillObj.castOver, skillObj.skillConfig.castOverTime);    
                    }
                    else
                    {
                        skillObj.castOver();
                    }
                }
            }
        }
    }
    
    /// <summary>
    /// 发射一波子弹
    /// </summary>
    private void emitWave()
    {
        if (unit == null)
        {
            Ctrl.log("扇形发射器未设置所属对象");
            return;
        }
        
        // 计算扇形角度范围
        float halfAngle = fanAngle * 0.5f;
        float angleStep = 0;
        if (bulletsPerWave > 1)
        {
            if (fanAngle >= 360)
            {
                angleStep = fanAngle / bulletsPerWave;
            }
            else
            {
                angleStep = fanAngle / (bulletsPerWave - 1);
            }
        }
        
        for (int i = 0; i < bulletsPerWave; i++)
        {
            // 计算当前子弹的角度
            float bulletAngle = -halfAngle + (i * angleStep);
            // 计算子弹方向
            var tmpBulletPos = targetDir;
            Vector2 bulletDirection = RotateVector(tmpBulletPos, bulletAngle).normalized;
            
            BattleManager.instance.emiterItemManager.emitItemData(new BattleEmitItemDataCreateParam()
            {
                firePos = firePos,
                bulletPos = bulletPos,
                unit = unit,
                bulletId = bulletId,
                moveSpeed = moveSpeed,
                damageType = damageType,
                skillObj = skillObj,
                atkRate = atkRate,
                direction = bulletDirection,
                bulletEffectSerialId = bulletEffectSerialId,
                bulletFlyMaxRange = bulletFlyMaxRange,
                bulletNum = i + 1,
            });
            
            // // 创建发射物数据
            // var itemData = new EmitItemData()
            // {
            //     itemSerialId = BattleManager.instance.getAndIncrSerialId(),
            //     itemPos = firePos,
            //     sourceUnit = unit,
            //     targetUnit = null, // 扇形发射不需要目标
            //     speed = moveSpeed,
            //     direction = bulletDirection, // 添加方向信息
            //     damageType = damageType, // 伤害类型
            // };
            //
            // BattleManager.instance.emiterItemManager.addEmitItemData(itemData);
            //
            // // 创建子弹对象
            // DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            // {
            //     type = Battle2SceneType.createBullet,
            //     serialId = itemData.itemSerialId,
            //     bulletId = bulletId,
            // });
        }
    }
    
    /// <summary>
    /// 旋转向量
    /// </summary>
    /// <param name="vector">原始向量</param>
    /// <param name="angle">角度（度）</param>
    /// <returns>旋转后的向量</returns>
    private Vector2 RotateVector(Vector2 vector, float angle)
    {
        float radians = angle * Mathf.Deg2Rad;
        float cos = Mathf.Cos(radians);
        float sin = Mathf.Sin(radians);
        
        return new Vector2(
            vector.x * cos - vector.y * sin,
            vector.x * sin + vector.y * cos
        );
    }
    
    /// <summary>
    /// 重置数据
    /// </summary>
    public override void resetData()
    {
        base.resetData();
        currentWave = 0;
        nextWaveTime = 0f;
        isEmitting = false;
        targetDir = targetUnitList[0].posVec - firePos;
    }
}

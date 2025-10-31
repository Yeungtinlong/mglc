using ShineEngine;
using UnityEngine;

public class NxqdzEmiter : BaseEmiter
{
    // 发射数量
    public int num;

    // 总波数
    public int waveNum;
    
    // 当前波数计数
    public int currentWave = 0;
    
    // 波间间隔时间
    public float waveInterval;
    
    // 上次发射时间
    private float lastEmitTime = 0f;
    
    // 每波发射的子弹数
    private int bulletsPerWave = 0;

    // 施法特效是否播放
    private bool isBulletEffect;
    
    public override void update(float delay)
    {
        // 初始化每波子弹数
        if (bulletsPerWave == 0 && waveNum > 0)
        {
            bulletsPerWave = num / waveNum;
        }
        
        // 检查是否需要发射下一波子弹
        if (currentWave < waveNum && (lastEmitTime == 0 || Time.time - lastEmitTime >= waveInterval))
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
            lastEmitTime = Time.time;
            
            if (currentWave >= waveNum && skillObj != null &&
                BattleSkillCastOverType.isEmitOver(skillObj.skillConfig.castOverType))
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
    
    /// <summary>
    /// 发射一波子弹
    /// </summary>
    private void emitWave()
    {
        int bulletsToEmit = bulletsPerWave;
        
        // 如果是最后一波，发射剩余的所有子弹
        if (currentWave == waveNum - 1)
        {
            bulletsToEmit = num - (currentWave * bulletsPerWave);
        }
        
        for (int i = 0; i < bulletsToEmit; i++)
        {
            emitSingleBullet(i);
        }
    }
    
    /// <summary>
    /// 发射单个子弹
    /// </summary>
    private void emitSingleBullet(int bulletIndex)
    {
        if (unit == null)
        {
            Ctrl.log("发射器未设置所属对象");
            return;
        }

        if (targetUnitList.Count == 0)
        {
            Ctrl.log("发射器未找到目标对象");
            return;
        }
        
        var targetUnit = targetUnitList[MathUtils.randomRange2(0, targetUnitList.Count - 1)];
        if (targetUnit == null)
        {
            Ctrl.log("发射器未找到目标对象");
            return;
        }

        var startPos = firePos;
        var itemData = new NxqdzEmitItemData()
        {
            itemSerialId = BattleManager.instance.getAndIncrSerialId(),
            itemPos = startPos,
            sourceUnit = unit,
            targetUnit = targetUnit,
            speed = moveSpeed,
            damageType = damageType,
            bulletId = bulletId,
            isCreateBullet = false,
            isArcLeft = bulletIndex % 2 == 0,
            bulletEffectSerialId = bulletEffectSerialId,
        };
        
        // 计算方向向量
        var targetPos = targetUnit.posVec;
        var direction = targetPos - startPos;
        // 计算角度（弧度转角度）
        float angle = Mathf.Atan2(direction.y, direction.x) * Mathf.Rad2Deg;
        itemData.angle = angle;
        BattleManager.instance.emiterItemManager.addEmitItemData(itemData);
        
        // 子弹发射特效
        var bulletConfig = GBattleBulletConfig.getG(bulletId);
        if (bulletConfig.effectid > 0 && !isBulletEffect)
        {
            isBulletEffect = true;
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.fireBulletEffect,
                bulletId = bulletId,
                pos = startPos,
            });
        }
    }

    public override void resetData()
    {
        base.resetData();

        currentWave = 0;
        lastEmitTime = 0F;
        isBulletEffect = false;
    }
}
using UnityEngine;

public partial class BattleEmiterItemManager
{
    /// <summary>
    /// 发射子弹
    /// </summary>
    /// <param name="param"></param>
    public void emitItemData(BattleEmitItemDataCreateParam param)
    {
        var startPos = param.bulletPos;
        var itemData = createEmitItemData(param);
        itemData.skillObj = param.skillObj;
        
        // 计算方向向量
        if (param.targetUnit != null)
        {
            var targetPos = param.targetUnit.posVec;
            var direction = targetPos - startPos;
            // 计算角度（弧度转角度）
            float angle = Mathf.Atan2(direction.y, direction.x) * Mathf.Rad2Deg;
            itemData.angle = angle;    
        }
        else
        {
            // 计算角度（弧度转角度）
            var direction = param.direction;
            float angle = Mathf.Atan2(direction.y, direction.x) * Mathf.Rad2Deg;
            itemData.angle = angle;
        }

        if (itemData.isTurretBxBullet())
        {
            itemData.angle = 0;
        }
        addEmitItemData(itemData);
    }

    public EmitItemData createEmitItemData(BattleEmitItemDataCreateParam param)
    {
        var bulletConfig = GBattleBulletConfig.getG(param.bulletId);
        
        if (param.bulletId == 2) // 聂小倩被动回旋
        {
            return new HxEmitItemData()
            {
                itemSerialId = BattleManager.instance.getAndIncrSerialId(),
                firePos = param.firePos,
                itemPos = param.bulletPos,
                sourceUnit = param.unit,
                targetUnit = param.targetUnit,
                speed = param.moveSpeed,
                damageType = param.damageType,
                bulletId = param.bulletId,
                isCreateBullet = false,
                atkRate = param.atkRate,
                bulletEffectSerialId = param.bulletEffectSerialId,
                ctCount = getCtCount(param, bulletConfig),
                emiterIndex = param.emiterIndex,
                bulletFlyMaxRange = param.bulletFlyMaxRange,
                bulletNum = param.bulletNum,
            };
        }

        if (param.bulletId == 6) // 鬼脸大招
        {
            return new GldzEmitItemData()
            {
                itemSerialId = BattleManager.instance.getAndIncrSerialId(),
                firePos = param.firePos,
                itemPos = param.bulletPos,
                sourceUnit = param.unit,
                targetUnit = param.targetUnit,
                speed = param.moveSpeed,
                damageType = param.damageType,
                bulletId = param.bulletId,
                isCreateBullet = false,
                atkRate = param.atkRate,
                bulletEffectSerialId = param.bulletEffectSerialId,
                isArcLeft = param.isArcLeft,
                ctCount = getCtCount(param, bulletConfig),
                emiterIndex = param.emiterIndex,
                bulletFlyMaxRange = param.bulletFlyMaxRange,
                bulletNum = param.bulletNum,
            };
        }
        
        if (param.bulletId == 2101) // 恐怖机器人子弹
        {
            return createTurretKbjqrEmitItemData(param, bulletConfig);
        }

        if (param.bulletId == 2201 || param.bulletId == 2202) // 鬼新娘子弹
        {
            return createTurretGxnEmitItemData(param, bulletConfig);
        }
        
        if (param.bulletId == 2301 || param.bulletId == 2302 || param.bulletId == 2303  || param.bulletId == 2304) // 鬼蛛巢穴
        {
            return createTurretGzcxEmitItemData(param, bulletConfig);
        }
        
        // 笔仙(思密达修士)头颅再生
        if (param.bulletId == BulletIdType.bullet2403) 
        {
            return createTurretBxTlzsEmitItemData(param, bulletConfig);
        }
        
        // 宝箱鬼--恶鬼突袭子弹
        if (param.bulletId == BulletIdType.bullet2003)
        {
            return createTurretBxgEgtxEmitItemData(param);
        }
        
        if (param.bulletId == 2001)
        {
            return new TurretBxgEmitItemData()
            {
                itemSerialId = BattleManager.instance.getAndIncrSerialId(),
                firePos = param.firePos,
                itemPos = param.bulletPos,
                sourceUnit = param.unit,
                targetUnit = param.targetUnit,
                speed = param.moveSpeed,
                damageType = param.damageType,
                bulletId = param.bulletId,
                isCreateBullet = false,
                atkRate = param.atkRate,
                direction = param.direction,
                bulletEffectSerialId = param.bulletEffectSerialId,
                ctCount = getCtCount(param, bulletConfig),
                emiterIndex = param.emiterIndex,
                bulletFlyMaxRange = param.bulletFlyMaxRange,
                bulletNum = param.bulletNum,
            };
        }
        
        return new EmitItemData()
        {
            itemSerialId = BattleManager.instance.getAndIncrSerialId(),
            firePos = param.firePos,
            itemPos = param.bulletPos,
            sourceUnit = param.unit,
            targetUnit = param.targetUnit,
            speed = param.moveSpeed,
            damageType = param.damageType,
            bulletId = param.bulletId,
            isCreateBullet = false,
            atkRate = param.atkRate,
            direction = param.direction,
            bulletEffectSerialId = param.bulletEffectSerialId,
            ctCount = getCtCount(param, bulletConfig),
            emiterIndex = param.emiterIndex,
            bulletFlyMaxRange = param.bulletFlyMaxRange,
            bulletNum = param.bulletNum,
        };
    }

    /// <summary>
    /// 恐怖机器人子弹
    /// </summary>
    /// <param name="param"></param>
    /// <returns></returns>
    public EmitItemData createTurretKbjqrEmitItemData(BattleEmitItemDataCreateParam param, GBattleBulletConfig bulletConfig)
    {
        return new TurretKbjqrEmitItemData()
        {
            itemSerialId = BattleManager.instance.getAndIncrSerialId(),
            firePos = param.firePos,
            itemPos = param.bulletPos,
            sourceUnit = param.unit,
            targetUnit = param.targetUnit,
            speed = param.moveSpeed,
            damageType = param.damageType,
            bulletId = param.bulletId,
            isCreateBullet = false,
            atkRate = param.atkRate,
            bulletEffectSerialId = param.bulletEffectSerialId,
            ctCount = getCtCount(param, bulletConfig),
            emiterIndex = param.emiterIndex,
            bulletFlyMaxRange = param.bulletFlyMaxRange,
            bulletNum = param.bulletNum,
        };
    }
    
    /// <summary>
    /// 鬼新娘子弹
    /// </summary>
    /// <param name="param"></param>
    /// <returns></returns>
    public EmitItemData createTurretGxnEmitItemData(BattleEmitItemDataCreateParam param, GBattleBulletConfig bulletConfig)
    {
        return new TurretGxnEmitItemData()
        {
            itemSerialId = BattleManager.instance.getAndIncrSerialId(),
            firePos = param.firePos,
            itemPos = param.bulletPos,
            sourceUnit = param.unit,
            targetUnit = param.targetUnit,
            speed = param.moveSpeed,
            damageType = param.damageType,
            bulletId = param.bulletId,
            isCreateBullet = false,
            atkRate = param.atkRate,
            bulletEffectSerialId = param.bulletEffectSerialId,
            ctCount = getCtCount(param, bulletConfig),
            emiterIndex = param.emiterIndex,
            bulletFlyMaxRange = param.bulletFlyMaxRange,
            bulletNum = param.bulletNum,
        };
    }

    /// <summary>
    /// 鬼蛛巢穴
    /// </summary>
    /// <param name="param"></param>
    /// <returns></returns>
    public EmitItemData createTurretGzcxEmitItemData(BattleEmitItemDataCreateParam param, GBattleBulletConfig bulletConfig)
    {
        return new TurretGzcxEmitItemData()
        {
            itemSerialId = BattleManager.instance.getAndIncrSerialId(),
            firePos = param.firePos,
            itemPos = param.bulletPos,
            sourceUnit = param.unit,
            targetUnit = param.targetUnit,
            speed = param.moveSpeed,
            damageType = param.damageType,
            bulletId = param.bulletId,
            isCreateBullet = false,
            atkRate = param.atkRate,
            bulletEffectSerialId = param.bulletEffectSerialId,
            ctCount = getCtCount(param, bulletConfig),
            emiterIndex = param.emiterIndex,
            bulletFlyMaxRange = param.bulletFlyMaxRange,
            bulletNum = param.bulletNum,
            overCb = param.overCb,
        };
    }

    /// <summary>
    /// 笔仙(思密达修士)头颅再生
    /// </summary>
    /// <param name="param"></param>
    /// <param name="bulletConfig"></param>
    /// <returns></returns>
    public EmitItemData createTurretBxTlzsEmitItemData(BattleEmitItemDataCreateParam param, GBattleBulletConfig bulletConfig)
    {
        return new TurretBxTlzsEmitItemData()
        {
            itemSerialId = BattleManager.instance.getAndIncrSerialId(),
            firePos = param.firePos,
            itemPos = param.bulletPos,
            sourceUnit = param.unit,
            targetUnit = param.targetUnit,
            speed = param.moveSpeed,
            damageType = param.damageType,
            bulletId = param.bulletId,
            isCreateBullet = false,
            atkRate = param.atkRate,
            bulletEffectSerialId = param.bulletEffectSerialId,
            ctCount = getCtCount(param, bulletConfig),
            emiterIndex = param.emiterIndex,
            bulletFlyMaxRange = param.bulletFlyMaxRange,
            bulletNum = param.bulletNum,
            overCb = param.overCb,
            isCt = param.isCt,
        };
    }
    
    /// <summary>
    /// 宝箱鬼--恶鬼突袭子弹
    /// </summary>
    /// <param name="param"></param>
    /// <returns></returns>
    public EmitItemData createTurretBxgEgtxEmitItemData(BattleEmitItemDataCreateParam param)
    {
        return new TurretBxgEgtxEmitItemData()
        {
            itemSerialId = BattleManager.instance.getAndIncrSerialId(),
            firePos = param.firePos,
            itemPos = param.bulletPos,
            sourceUnit = param.unit,
            targetUnit = param.targetUnit,
            speed = param.moveSpeed,
            damageType = param.damageType,
            bulletId = param.bulletId,
            isCreateBullet = false,
            atkRate = param.atkRate,
            direction = param.direction,
            bulletEffectSerialId = param.bulletEffectSerialId,
            ctCount = 0,
            emiterIndex = param.emiterIndex,
            bulletFlyMaxRange = param.bulletFlyMaxRange,
            bulletNum = param.bulletNum,
            maxDirHitNum = 1,
            dirHitNum = 0,
        };
    }
    
    /// <summary>
    /// 获取穿透加成
    /// </summary>
    /// <param name="unit"></param>
    /// <returns></returns>
    public int getCtCount(BattleEmitItemDataCreateParam param, GBattleBulletConfig bulletConfig)
    {
        if (param.ctCount > 0 || param.isCt)
        {
            return param.ctCount;
        }
        
        return bulletConfig.ctCount + param.unit.cdAddCount;
    }
}
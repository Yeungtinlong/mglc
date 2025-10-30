using UnityEngine;

public partial class BattleEmiterItemManager
{
    /// <summary>
    /// 发射子弹
    /// </summary>
    /// <param name="param"></param>
    public void emitItemData(BattleEmitItemDataCreateParam param)
    {
        var startPos = param.firePos;
        var itemData = createEmitItemData(param);
        itemData.skillObj = param.skillObj;
        
        // 计算方向向量
        var targetPos = param.targetUnit.posVec;
        var direction = targetPos - startPos;
        // 计算角度（弧度转角度）
        float angle = Mathf.Atan2(direction.y, direction.x) * Mathf.Rad2Deg;
        itemData.angle = angle;
        addEmitItemData(itemData);
        
        // 子弹发射特效
        var bulletConfig = GBattleBulletConfig.getG(param.bulletId);
        if (bulletConfig.effectid > 0)
        {
            var bulletEffectSerialId = BattleManager.instance.getAndIncrSerialId();
            itemData.bulletEffectSerialId = bulletEffectSerialId;
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.fireBulletEffect,
                bulletId = param.bulletId,
                pos = startPos,
                bulletEffectSerialId = bulletEffectSerialId,
            });
        }
    }

    public EmitItemData createEmitItemData(BattleEmitItemDataCreateParam param)
    {
        if (param.bulletId == 1) // 聂小倩普攻子弹
        {
            return new EmitItemData()
            {
                itemSerialId = BattleManager.instance.getAndIncrSerialId(),
                itemPos = param.firePos,
                sourceUnit = param.unit,
                targetUnit = param.targetUnit,
                speed = param.moveSpeed,
                damageType = param.damageType,
                bulletId = param.bulletId,
                isCreateBullet = false,
            };
        }
        if (param.bulletId == 2) // 聂小倩被动回旋
        {
            return new HxEmitItemData()
            {
                itemSerialId = BattleManager.instance.getAndIncrSerialId(),
                itemPos = param.firePos,
                sourceUnit = param.unit,
                targetUnit = param.targetUnit,
                speed = param.moveSpeed,
                damageType = param.damageType,
                bulletId = param.bulletId,
                isCreateBullet = false,
            };
        }

        return new EmitItemData()
        {
            itemSerialId = BattleManager.instance.getAndIncrSerialId(),
            itemPos = param.firePos,
            sourceUnit = param.unit,
            targetUnit = param.targetUnit,
            speed = param.moveSpeed,
            damageType = param.damageType,
            bulletId = param.bulletId,
            isCreateBullet = false,
        };;
    }
}
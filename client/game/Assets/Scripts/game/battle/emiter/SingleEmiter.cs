using ShineEngine;

public class SingleEmiter : BaseEmiter
{
    // 发射数量
    public int num;

    // 已发射数量
    public int curNum;
    
    public override void update(float delay)
    {
        if (curNum >= num)
        {
            return;
        }
        
        nextFireTime -= delay;
        if (nextFireTime <= 0)
        {
            curNum += 1;
            nextFireTime = fireRate;
            emit();    
        }
    }
    
    public override void emit()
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
        
        var targetUnit = targetUnitList[0];
        if (targetUnit == null)
        {
            Ctrl.log("发射器未找到目标对象");
            return;
        }

        var startPos = firePos;
        var itemData = new EmitItemData()
        {
            itemSerialId = BattleManager.instance.getAndIncrSerialId(),
            itemPos = startPos,
            sourceUnit = unit,
            targetUnit = targetUnit,
            speed = moveSpeed,
            damageType = damageType,
        };
        BattleManager.instance.emiterItemManager.addEmitItemData(itemData);
        
        // 创建怪物对象
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.createBullet,
            serialId = itemData.itemSerialId,
            bulletId = bulletId,
        });
    }

    /// <summary>
    /// 重置数据
    /// </summary>
    public override void resetData()
    {
        nextFireTime = 0f;
        curNum = 0;
    }
}
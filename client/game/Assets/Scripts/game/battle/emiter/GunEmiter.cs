using UnityEngine;

/// <summary>
/// 机枪发射器
/// </summary>
public class GunEmiter : BaseEmiter
{
    private void Awake()
    {
    }

    public override void emit()
    {
        if (unit == null)
        {
            Debug.Log("发射器未设置所属对象");
            return;
        }
        
        var targetUnit = randomOneUnit();
        if (targetUnit == null)
        {
            Debug.Log("未找到怪物信息");
            return;
        }

        var startPos = firePos.transform.position;
        var itemData = new EmitItemData()
        {
            itemSerialId = BattleManager.instance.getAndIncrSerialId(),
            itemPos = startPos,
            sourceUnit = unit,
            targetUnit = targetUnit,
            speed = 10F,
        };
        BattleManager.instance.battleDataManager.addEmitItemData(itemData);
        
        // 创建怪物对象
        BattleManager.instance.battleSceneEventAction?.Invoke(new BattleSceneEventParam()
        {
            eventType = BattleSceneEventType.createBullet,
            serialId = itemData.itemSerialId,
            prefab = prefab,
        });
    }
}
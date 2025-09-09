using UnityEngine;

public class Monster : MonoBehaviour
{
    // 单位唯一标识
    private int unitSerialId;

    // 移动速度
    public float moveSpeed = 0.5F;
    
    /// <summary>
    /// 设置单位唯一标识
    /// </summary>
    public void setUnitSerialId(int serialId)
    {
        unitSerialId = serialId;
    }

    void Start()
    {
        
    }
    
    void Update()
    {
        updatePos();
        
        // 
        if (BattleManager.instance.monsterUnitManager.unitMap.tryGetValue(unitSerialId, out var baseUnit))
        {
            baseUnit.unitProperty.moveSpeed = moveSpeed;
        }
    }

    /// <summary>
    /// 更新怪物位置
    /// </summary>
    public void updatePos()
    {
        if (unitSerialId < 0 || true) return;
        
        if (DYBattleData.shareData().monsterPosMap.tryGetValue(unitSerialId, out var pos))
        {
            transform.position = pos;
        }
    }
}

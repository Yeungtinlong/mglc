using UnityEngine;

public class Monster : MonoBehaviour
{
    // 单位Id
    [HideInInspector]
    public int unitId;
    
    // 单位唯一标识
    [HideInInspector]
    public int unitSerialId;

    [Header("调试")]
    // 移动速度
    public float moveSpeed = 0.5F;

    void Start()
    {
        
    }
    
    void Update()
    {
        if (BattleManager.instance == null)
        {
            return;
        }
        
        updatePos();
        
        // 测试使用
        if (BattleManager.instance.monsterUnitManager.unitMap.TryGetValue(unitSerialId, out var baseUnit))
        {
            baseUnit.unitProperty.moveSpeed = moveSpeed;
        }
    }

    /// <summary>
    /// 更新怪物位置
    /// </summary>
    public void updatePos()
    {
        if (unitSerialId < 0) return;
        
        if (BattleManager.instance.battleDataManager.posMap.TryGetValue(unitSerialId, out var pos))
        {
            transform.position = pos;
        }
    }
}

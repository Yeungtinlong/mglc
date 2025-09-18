using UnityEngine;

public class Monster : MonoBehaviour
{
    // 血条
    [Tooltip("血条")]
    public HpBar hpBar;
    
    // 单位Id
    [HideInInspector]
    public int unitId;
    
    // 单位唯一标识
    [HideInInspector]
    public int unitSerialId;

    [Header("调试")]
    // 移动速度
    public float moveSpeed = 0.5F;

    private SpriteRenderer _spriteRenderer;
    
    void Start()
    {
        // 显示怪物显示层级
        _spriteRenderer = GetComponent<SpriteRenderer>();
        _spriteRenderer.sortingOrder = BattleUIManager.instance.getMonsterSortLayerIndex();
    }

    /// <summary>
    /// 初始化怪物血量
    /// </summary>
    /// <param name="curHp"></param>
    /// <param name="maxHp"></param>
    public void initHp(int curHp, int maxHp)
    {
        hpBar.setHp(curHp, maxHp);
    }
    
    void Update()
    {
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
        
        if (DYBattleData.shareData().posMap.TryGetValue(unitSerialId, out var pos))
        {
            transform.position = pos;
        }
    }
}

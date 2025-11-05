using ShineEngine;

public class TurretBxgUnitData
{
    // 
    public SList<TurretBxgEatItemData> eatItemList = new SList<TurretBxgEatItemData>();

    // 最大吞噬数量
    public int eatMaxNum;
    
    // 消化时间
    public float eatCd;

    /// <summary>
    /// 是否可吞噬
    /// </summary>
    /// <returns></returns>
    public bool isCanEat()
    {
        return eatItemList.size() < eatMaxNum;
    }

    /// <summary>
    /// 添加吞噬单位
    /// </summary>
    /// <param name="unit"></param>
    public void addEatItem(BaseUnit unit)
    {
        eatItemList.add(new TurretBxgEatItemData()
        {
            unit = unit,
            eatOverTime = eatCd
        });
    }
    
    public void update(float delay)
    {
        for (int i = eatItemList.size() - 1; i >= 0; i--)
        {
            TurretBxgEatItemData item = eatItemList.get(i);
            item.eatOverTime -= delay;
            if (item.eatOverTime <= 0)
            {
                eatItemList.remove(i);
                
                BattleManager.instance.damageManager.eatOver(item.unit);
            }
        }
    }
}
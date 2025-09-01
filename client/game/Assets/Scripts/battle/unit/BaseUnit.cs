using ShineEngine;

public partial class BaseUnit
{
    // 单位资源(比如血量)
    public UnitProperty unitProperty;

    // 单位动态数据
    public DynamicUnitData dynamicData = new DynamicUnitData();
    
    /// <summary>
    /// update更新
    /// </summary> 
    public void onUpdate(float delay)
    {
        if (!dynamicData.isBattleing || dynamicData.dead)
        {
            return;
        }

        // buff
        buffUpdate(delay);
        
        // 异常状态
        dynamicData.controlState.updateStateTime(delay);
    }

    /// <summary>
    /// 选取目标
    /// </summary>
    /// <param name="count">数量</param>
    /// <returns></returns>
    public virtual SList<BaseUnit> selectTarget(int count)
    {
        return new SList<BaseUnit>();
    }
}
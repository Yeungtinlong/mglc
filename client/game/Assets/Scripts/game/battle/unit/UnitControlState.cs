public class UnitControlState
{
    // 眩晕剩余时间
    public float dizzinessLeftTime;
    
    public BaseUnit unit;

    /// <summary>
    /// 设置单位数据
    /// </summary>
    /// <param name="unit"></param>
    public void setUnit(BaseUnit unit)
    {
        this.unit = unit;
    }

    /// <summary>
    /// 更新异常状态时间
    /// </summary>
    /// <param name="deltaTime"></param>
    public void updateStateTime(float deltaTime)
    {
        if (dizzinessLeftTime > 0)
        {
            dizzinessLeftTime -= deltaTime;
            if (dizzinessLeftTime <= 0)
            {
                
            }
        }
    }
}
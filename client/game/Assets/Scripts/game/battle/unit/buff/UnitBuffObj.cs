public class UnitBuffObj
{
    // buff 数据
    public UnitBuffModel model;
    
    // buff 剩余时间
    public float duration;
    
    // buff叠加层数
    public int stackCount;

    // tickTime剩余时间
    public float tickTimeLeft = 0F;
    
    // tick计数
    public int tickCount = 0;
    
    // 是否永久buff
    public int permanent => model.buffModelConfig.permanent;
    
    // tick buff 的时间间隔
    public float tickTime => model.buffModelConfig.tickTime;
    
    // 在移除buff前，先把pg包里的属性移除
    public void remove()
    {
    }
}
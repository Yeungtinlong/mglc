/// <summary>
/// buff model 对象
/// </summary>
public class UnitBuffModel
{
    // buff 配置
    public GBuffModelConfig buffModelConfig;
    
    public UnitBuffOnTick onTick;
}

/// <summary>
/// tick buff
/// </summary>
public delegate void UnitBuffOnTick(UnitBuffObj buff);

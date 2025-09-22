public class EmiterManager
{
    /// <summary>
    /// 发射器 -- 单发
    /// </summary>
    /// <returns></returns>
    public static BaseEmiter createSingleEmiter(int id)
    {
        var emiterConfig = GBattleEmiterConfig.getG(id);
        var emiter = new SingleEmiter();
        emiter.num = emiterConfig.num;
        emiter.fireRate = emiterConfig.coolTime;
        return emiter;
    }
    
    /// <summary>
    /// 创建发射器
    /// </summary>
    /// <param name="emiterType"></param>
    /// <returns></returns>
    public static BaseEmiter createEmiter(int id)
    {
        var emiterConfig = GBattleEmiterConfig.getG(id);
        var emiterType = emiterConfig.emitertype;
        if (emiterType == EnumEmiterType.single)
        {
            return createSingleEmiter(id);
        }
        return new SingleEmiter();
    }
}
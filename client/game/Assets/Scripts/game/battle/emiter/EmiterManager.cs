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
        emiter.id = id;
        emiter.num = emiterConfig.num;
        emiter.curNum = emiter.num;
        emiter.fireRate = emiterConfig.coolTime;
        return emiter;
    }
    
    /// <summary>
    /// 发射器 -- 扇形
    /// </summary>
    /// <returns></returns>
    public static BaseEmiter createFanEmiter(int id)
    {
        var emiterConfig = GBattleEmiterConfig.getG(id);
        var emiter = new FanEmiter();
        emiter.id = id;
        emiter.fanAngle = emiterConfig.angle; // 角度
        emiter.bulletsPerWave = emiterConfig.num; // 每波5发
        emiter.totalWaves = emiterConfig.wavenum; // 总共8波
        emiter.currentWave = emiterConfig.wavenum; // 当前波数
        emiter.waveInterval = emiterConfig.coolTime; // 波间隔0.1秒
        return emiter;
    }
    
    /// <summary>
    /// 发射器 -- 聂小倩大招
    /// </summary>
    /// <returns></returns>
    public static BaseEmiter createNxqDzEmiter(int id)
    {
        var emiterConfig = GBattleEmiterConfig.getG(id);
        var emiter = new NxqdzEmiter();
        emiter.id = id;
        emiter.num = emiterConfig.num; // 子弹数
        emiter.waveNum = emiterConfig.wavenum; // 当前波数
        emiter.currentWave = emiter.waveNum;
        emiter.waveInterval = emiterConfig.coolTime; // 波间隔
        return emiter;
    }
    
    /// <summary>
    /// 发射器 -- 伤害范围(聂小倩被动范围伤害)
    /// </summary>
    /// <returns></returns>
    public static BaseEmiter createDamageRangeEmiter(int id)
    {
        var emiterConfig = GBattleEmiterConfig.getG(id);
        var emiter = new DamageRangeEmiter();
        emiter.id = id;
        emiter.num = emiterConfig.wavenum; // 子弹数
        emiter.curNum = 0; // 当前波数
        emiter.fireRate = emiterConfig.coolTime; // 波间隔
        return emiter;
    }
    
    /// <summary>
    /// 发射器 -- 旋转
    /// </summary>
    /// <returns></returns>
    public static BaseEmiter createRotateEmiter(int id)
    {
        var emiterConfig = GBattleEmiterConfig.getG(id);
        var emiter = new DamageRangeEmiter();
        emiter.id = id;
        emiter.num = emiterConfig.wavenum; // 子弹数
        emiter.curNum = 0; // 当前波数
        emiter.fireRate = emiterConfig.coolTime; // 波间隔
        return emiter;
    }
    
    /// <summary>
    /// 创建发射器
    /// </summary>
    /// <param name="id"></param>
    /// <returns></returns>
    public static BaseEmiter createEmiter(int id)
    {
        var emiterConfig = GBattleEmiterConfig.getG(id);
        var emiterType = emiterConfig.emitertype;
        
        // 单发
        if (emiterType == EnumEmiterType.single) 
        {
            return createSingleEmiter(id);
        }
        
        // 扇形
        if (emiterType == EnumEmiterType.fan)
        {
            return createFanEmiter(id);
        }

        // 聂小倩大招
        if (emiterType == EnumEmiterType.nxqdz)
        {
            return createNxqDzEmiter(id);
        }
        
        // 范围伤害
        if (emiterType == EnumEmiterType.damageRange)
        {
            return createDamageRangeEmiter(id);
        }
        
        // 旋转发射器
        if (emiterType == EnumEmiterType.rotate)
        {
            return createDamageRangeEmiter(id);
        }
        
        return new SingleEmiter();
    }
}
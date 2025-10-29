/// <summary>
/// 英雄单位数据
/// </summary>
public class HeroUnitData
{
    // 基础伤害值
    public float baseAtkVal;
    
    // 怒气值
    public int rageVal;

    // 命中技能对象
    public UnitSkillObj hitSkillObj;

    // 普攻计数 
    public int pgAtkCount;
    
    /// <summary>
    /// 加怒气值
    /// </summary>
    /// <param name="val"></param>
    public void addRageVal(int val)
    {
        if (rageVal > GConstant.RageMax)
        {
            return;
        }
        
        rageVal += val;
        if (rageVal > GConstant.RageMax)
        {
            rageVal = GConstant.RageMax;
        }
    }

    /// <summary>
    /// 重置怒气值
    /// </summary>
    public void resetRageVal()
    {
        rageVal = 0;
    }

    /// <summary>
    /// 是否可以释放大招
    /// </summary>
    /// <returns></returns>
    public bool isCanCastDz()
    {
        return rageVal >= GConstant.RageMax || true;
    }
}
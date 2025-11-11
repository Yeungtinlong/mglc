using ShineEngine;
using UnityEngine;

/// <summary>
/// 防御塔--鬼蛛巢穴
/// </summary>
public class TurretGzcxUnitData
{
    // 技能对象
    public SList<UnitSkillObj> skillObjList = new SList<UnitSkillObj>();

    // 被动
    public SList<UnitSkillObj> bdSkillObjList = new SList<UnitSkillObj>();
    
    // 成群结队
    public UnitSkillObj cqjdSkillObj;
    // 成群结队释放时间
    public float cqjdCastTime;
    
    // 普攻攻击次数
    public int pgAtkCount;
    public int maxPgAtkCount;

    /// <summary>
    /// 成群结对技能释放完成
    /// </summary>
    public void cqjdSkillObjCastOver()
    {
        cqjdCastTime = 0;
    }
    
    /// <summary>
    /// 是否释放中
    /// </summary>
    /// <returns></returns>
    public bool isCqjdCasting()
    {
        if (cqjdCastTime > 0 && cqjdCastTime + ConstantUtils.skillCastCheckTime3 <= Time.time)
        {
            cqjdCastTime = 0;
        }

        return cqjdCastTime > 0;
    }
}
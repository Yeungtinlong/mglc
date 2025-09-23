/// <summary>
/// 技能对象
/// </summary>
public class UnitSkillObj
{
    // 冷却时间
    public double cooldown;

    // 技能
    public GBattleSkillConfig skillConfig;
    
    // 发射器
    public BaseEmiter emiter;

    // 技能类型
    public int skillType;
}
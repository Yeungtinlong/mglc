using ShineEngine;

public class HeroGlUnitData
{
    // 命中技能对象
    public SList<UnitSkillObj> hitSkillObjList = new SList<UnitSkillObj>();
    
    // 鬼脸大招返回子弹数
    public int dzBulletCount;
    public int dzMaxBulletCount = 2;

    // 子弹发射特效
    public int bulletFireEffectId;
}
public partial class SingleEmiter
{
    /// <summary>
    /// 鬼脸发射特效
    /// </summary>
    /// <param name="bulletConfig"></param>
    public void glBulletFireEffect(GBattleBulletConfig bulletConfig)
    {
        if (unit.glUnitData.bulletFireEffectId > 0)
        {
            BattleManager.instance.updateEffectToDestory(unit.glUnitData.bulletFireEffectId);
        }
        
        unit.glUnitData.bulletFireEffectId = BattleManager.instance.getAndIncrSerialId();
        bulletFireEffect(unit.glUnitData.bulletFireEffectId, bulletConfig);
        BattleManager.instance.addEffect(unit.glUnitData.bulletFireEffectId);
    }
    
    /// <summary>
    /// 重置英雄鬼脸数据
    /// </summary>
    public void resetHeroGlData()
    {
        if (unit != null && unit.isHeroGl)
        {
            unit.glUnitData.dzBulletCount = 0;
            unit.glUnitData.dzMaxBulletCount = 2;
        }
    }
}
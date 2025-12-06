public partial class BaseUnit
{
    /// <summary>
    /// 怪物帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void monsterUpdate(float delay)
    {
        // 笔仙(思密达修士)给怪的伤害
        if (monsterData.bxDamageEmiter != null)
        {
            monsterData.bxDamageEmiter.update(delay);
        }
    }
}
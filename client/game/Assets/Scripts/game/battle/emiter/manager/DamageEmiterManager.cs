using ShineEngine;

public class DamageEmiterManager
{
    public ObjectPool<DamageEmiter> emiterPool = new(() => new DamageEmiter(), 10);

    public DamageEmiter getDamageEmiter()
    {
        return emiterPool.getOne();
    }

    public void backToPool(DamageEmiter damageEmiter)
    {
        emiterPool.back(damageEmiter);
    }
}
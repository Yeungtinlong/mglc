namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        
        private static void removeShield(BuffObj buff)
        {
            var cs = buff.carrier;
            if (buff.conditionResult() == true && cs != null)
            {
                var targetList = getTargetList(buff, null);
                int i = 0,len = targetList.Count;
                for (; i < len; i++)
                {
                    var target = targetList[i];
                    if (!BattleUtils.isTargetValid(target)) continue;
                
                    Damage dg = new Damage();
                    dg.damageShield = target.getShield();
                    dg.isRecover = false;
                    dg.buffDamageID = buff.model.id;
                
                    //附带参数攻击
                    cs.sceneVariants().createDamage(buff.caster,
                        target,
                        dg,
                        buff.model.buffModelConfig.damageOrigin,
                        new DamageInfoTag[] {DamageInfoTag.periodDamage,});
                }
            }
        }
    }
    
    
}
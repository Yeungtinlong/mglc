namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        private static void setUnitResourece(BuffObj buff)
        {
            if (!buff.conditionResult() || buff.model.backPointParams.Length!=2) return;
            
            var targetList = getTargetList(buff, null);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;

                switch (buff.model.backPointParams[0])
                {
                    case "hp":
                        target.property.resourece.hp = target.property.resourece.maxHp * float.Parse(buff.model.backPointParams[1]);
                        break;
                    case "mp":
                        target.property.resourece.mp = target.property.resourece.maxMp * float.Parse(buff.model.backPointParams[1]);
                        break;
                    case "shield":
                        target.property.resourece.shield = target.property.resourece.maxMp * float.Parse(buff.model.backPointParams[1]);
                        break;
                
                }
            }
            
            
            
            buff.activateOneTime();
            
        }

    }
    
    
}
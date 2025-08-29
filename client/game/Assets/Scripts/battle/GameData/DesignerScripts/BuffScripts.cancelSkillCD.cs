#if NETCOREAPP
using System.Numerics;
#else
using UnityEngine;
#endif

namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        //取消技能冷却时间
        private static TimelineObj cancelSkillCD(BuffObj buff, SkillObj skill, TimelineObj timeline)
        {
            bool isPass = false;
            for (int i = 0; i < buff.model.backPointParams.Length; ++i)
            {
                var skillID = int.Parse(buff.model.backPointParams[i]);

                if (skillID == skill.model.skillConfig.id)
                {
                    isPass = true;
                    break;
                }
            }
            
            DamageInfo dInfo = new DamageInfo()
            {
                damageVal = new Damage()
                {
                    battleSkillId = skill.model.skillConfig.id,
                    buffDamageID = buff.model.id
                }
            };

            if (isPass && buff.conditionResult(dInfo,skill))
            {
                skill.cooldown = 0;
                
                buff.activateOneTime();
            }

            return timeline;
        }

    }
    
}
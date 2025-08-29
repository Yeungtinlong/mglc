#if NETCOREAPP
using System.Numerics;
#else
using UnityEngine;
#endif
using System.Collections.Generic;
using ShineEngine;

namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        /// <summary>
        /// 获取目标列表
        /// </summary>
        /// <param name="buff"></param>
        private static List<ChaState> getTargetList(BuffObj buff,ChaState target)
        {
            ChaState cs = buff.carrier;
            if (cs == null)
            {
                Ctrl.log("异常：  buff carrier is null");
                return null;
            }

            if (buff.model.targetConfig == null)
            {
                return new List<ChaState>() { target ?? cs };
            }

            return BattleUtils.updateTargetUnit(buff.model.buffModelConfig.id,cs, cs.dynamicData.buffTargetData, buff.model.targetConfig);
        }

    }
    
}
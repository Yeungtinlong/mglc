using ShineEngine;
using UnityEngine;

public partial class BaseUnit : IPoolObject
{
    /// <summary>
    /// 笔仙(思密达修士)头显示
    /// </summary>
    public void bxHeadShow()
    {
        // 隐藏
        if (isTurretBx && bxUnitData.tlzsSkillObj != null)
        {
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.bxHeadShow,
                serialId = unitSerialId,
            });
        }
    }
    
    /// <summary>
    /// 笔仙(思密达修士)头隐藏
    /// </summary>
    public void bxHeadHide()
    {
        // 隐藏
        if (isTurretBx && bxUnitData.tlzsSkillObj != null)
        {
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.bxHeadHide,
                serialId = unitSerialId,
            });
        }
    }
}
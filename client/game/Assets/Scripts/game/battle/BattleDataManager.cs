using System.Collections.Generic;
using UnityEngine;

/// <summary>
/// 战斗数据
/// </summary>
public partial class BattleDataManager
{
    // 炮台等级数据
    public Dictionary<int, TurretItemLevelData> turretLevelDict = new Dictionary<int, TurretItemLevelData>();
    
    /// <summary>
    /// 帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void onUpdate(float delay)
    {
    }

    /// <summary>
    /// 销毁
    /// </summary>
    public void destroy()
    {
        turretLevelDict.Clear();
    }
}
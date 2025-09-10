using System.Collections.Generic;
using UnityEngine;

/// <summary>
/// 战斗数据
/// </summary>
public partial class BattleDataManager
{
    // 基座数据
    public Dictionary<int, PedestalItemData> pedestalDict = new Dictionary<int, PedestalItemData>();
    
    // 炮台Id
    public List<int> turretIdList = new List<int>();
    
    // 炮台等级数据
    public Dictionary<int, TurretItemLevelData> turretLevelDict = new Dictionary<int, TurretItemLevelData>();

    // 对象数据(怪, 子弹等)
    public Dictionary<int, GameObject> objDict = new Dictionary<int, GameObject>();
    
    // 位置
    public Dictionary<int, Vector2> posMap = new Dictionary <int, Vector2>();
    
    /// <summary>
    /// 帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void onUpdate(float delay)
    {
        // 更新发射物位置
        updateEmitPos(delay);
    }

    /// <summary>
    /// 销毁
    /// </summary>
    public void destroy()
    {
        pedestalDict.Clear();
        turretIdList.Clear();
        turretLevelDict.Clear();
        
        emitDestroy();
    }
}
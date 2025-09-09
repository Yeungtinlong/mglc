using System.Collections.Generic;

/// <summary>
/// 战斗数据
/// </summary>
public partial class BattleDataManager
{
    // 基座数据
    public Dictionary<int, PedestalItemData> pedestalDict = new Dictionary<int, PedestalItemData>();

    /// <summary>
    /// 帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void update(float delay)
    {
        // 更新发射物位置
        updateEmitPos(delay);
    }
}
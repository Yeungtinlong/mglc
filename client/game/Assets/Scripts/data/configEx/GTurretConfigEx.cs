using ShineEngine;

public class GTurretConfigEx : IConfigEx
{
    public static IntList idList;

    // 最大等级
    public static int maxLevel;

    // 防御塔Id
    public static SList<int> turretIdList = new();
    
    public void onInit()
    {
        initTurretData();
        initTurretLevelData();
    }

    /// <summary>
    /// 防御塔数据
    /// </summary>
    public void initTurretData()
    {
        GTurretConfig.getGDic().getSortedKeyList().forEach(tmpId => { 
            var turretConfig = GTurretConfig.getG(tmpId);
            if (turretConfig.state == 1)
            {
                turretIdList.add(tmpId);
            }
        });
    }
    
    /// <summary>
    /// 防御塔等级
    /// </summary>
    public void initTurretLevelData()
    {
        idList = GTurretLevelConfig.getGDic().getSortedKeyList();
        maxLevel = idList[^1];
    }
}
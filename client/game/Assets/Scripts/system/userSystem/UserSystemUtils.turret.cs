using ShineEngine;
using UnityEngine;

/// <summary>
/// 炮台数据
/// </summary>
public static partial class UserSystemUtils
{
    // 炮台总等级
    private static int _turretTotalLevel = -1;
    public static int totalLevel
    {
        get
        {
            if (_turretTotalLevel == -1)
            {
                _turretTotalLevel = getTurretTotalLevel();
            }
            return _turretTotalLevel;
        }
        set => _turretTotalLevel = value;
    }

    /// <summary>
    /// 获取炮台总等级
    /// </summary>
    /// <returns></returns>
    public static int getTurretTotalLevel()
    {
        var turretData = GPlayer.data.user.turretData;
        var level = 0;
        foreach (var kv in turretData.turretItemDict)
        {
            level += kv.Value.level;
        }
        return level;
    }
    
    /// <summary>
    /// 新用户初始化炮台数据
    /// </summary>
    public static void initNewTurretData()
    {
        var itemDict = GPlayer.data.user.turretData.turretItemDict;
        var idArr = getDefaultInitTurretIds();
        var level = getDefaultTurretLevel();
        foreach (var id in idArr)
        {
            if (!itemDict.TryGetValue(id, out var itemData))
            {
                itemData = new TurretItemData()
                {
                    id = id,
                    level = level,
                };
                itemDict[id] = itemData;
            }
        }
    }
    
    /// <summary>
    /// 默认解锁炮台Id
    /// </summary>
    /// <returns></returns>
    public static int[] getDefaultInitTurretIds()
    {
        return new int[] {1, 2, 3, 4};
    }

    /// <summary>
    /// 获取默认炮台等级
    /// </summary>
    /// <returns></returns>
    public static int getDefaultTurretLevel()
    {
        return 0;
    }
    
    /// <summary>
    /// 获取炮台数据
    /// </summary>
    /// <param name="id"></param>
    /// <returns></returns>
    public static TurretItemData getTurretItemData(int id)
    {
        var turretData = GPlayer.data.user.turretData;
        if (!turretData.turretItemDict.TryGetValue(id, out var itemData))
        {
            itemData = new TurretItemData()
            {
                id = id,
                level = 0,
            };
            turretData.turretItemDict[id] = itemData;
        }
        return itemData;
    }

    /// <summary>
    /// 升级炮台消耗资源
    /// </summary>
    /// <returns></returns>
    public static int getTurrentLevelCostResCount()
    {
        return getTurrentLevelCostResCount(totalLevel);
    }
    
    /// <summary>
    /// 升级炮台消耗资源
    /// </summary>
    /// <returns></returns>
    public static int getTurrentLevelCostResCount(int level)
    {
        GTurretLevelConfig levelConfig = null;
        foreach (var id in GTurretLevelConfigEx.idList)
        {
            levelConfig = GTurretLevelConfig.getG(id);
            if (levelConfig.id >= level)
            {
                break;
            }
        }
        return levelConfig.price;
    }

    /// <summary>
    /// 炮台升级
    /// </summary>
    /// <param name="evt"></param>
    public static void turretLevel(EventTurretLevelData evt)
    {
        var id = randomTurretLevelId();
        
        // 已达最大等级
        if (id == 0)
        {
            evt.code = ErrorCode.ERROR_CODE_PARAM_INVALID;
            evt.message = ConstantUtils.hasMaxLevelTxt;
            return;
        }
        
        // 金币是否足够
        var resCount = getTurrentLevelCostResCount();
        if (!ResSystemUtils.resUpdate(EnumResType.gold, -resCount))
        {
            evt.code = ErrorCode.ERROR_CODE_RES_NOT_ENOUGH;
            evt.message = ConstantUtils.goldNotEnoughTxt;
            return;
        }
        
        // 随机一个炮台升级
        var turretItemData = getTurretItemData(id);
        turretItemData.level += 1;

        totalLevel += 1;
    }
    
    /// <summary>
    /// 随机一个升级炮台Id
    /// </summary>
    /// <returns></returns>
    public static int randomTurretLevelId()
    {
        var idList = new IntList();

        // 先找到等级最小的
        var minLevel = -1;
        foreach (var kv in GPlayer.data.user.turretData.turretItemDict)
        {
            if (minLevel == -1)
            {
                minLevel = kv.Value.level;
            }
            else
            {
                minLevel = Mathf.Min(minLevel, kv.Value.level);
            }
        }

        var maxLevel = getMaxTurretLevel();
        foreach (var kv in GPlayer.data.user.turretData.turretItemDict)
        {
            // 是否达到最大等级, 要排除已达到最大等级的
            if (kv.Value.level >= maxLevel)
            {
                continue;
            }

            // 排除等级相差较大的
            if (kv.Value.level > minLevel + GConstant.TurretLvDifference)
            {
                continue;
            }
            
            idList.add(kv.Value.id);
        }
        
        if (idList.Count == 0)
        {
            return 0;
        }
        return idList.get(MathUtils.randomRange(0, idList.Count));
    }

    /// <summary>
    /// 最大等级
    /// </summary>
    /// <returns></returns>
    public static int getMaxTurretLevel()
    {
        return 100;
    }

    /// <summary>
    /// 获取最大总等级
    /// </summary>
    /// <returns></returns>
    public static int getMaxTotalTurretLevel()
    {
        return 1200;
    }
    
    /// <summary>
    /// 初始化红点数据
    /// </summary>
    public static void initTurrentRedPoint()
    {
        var count = 0;
        if (totalLevel < getMaxTotalTurretLevel())
        {
            var needCount = getTurrentLevelCostResCount();
            var hasCount = ResSystemUtils.getResCount(EnumResType.gold);

            if (hasCount >= needCount)
            {
                count = 1;
            }
        }
        
        getRedPosition(GRedPointType.MainTurret).redPointNum = count;
    }
}
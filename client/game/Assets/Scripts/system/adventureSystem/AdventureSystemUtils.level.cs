using System;
using ShineEngine;

/// <summary>
/// 关卡
/// </summary>
public static partial class AdventureSystemUtils
{
    /// <summary>
    /// 关卡通关奖励
    /// </summary>
    /// <returns></returns>
    public static SList<RewardData> getLevelWinReward(int level)
    {
        var rewardList = new SList<RewardData>();
        var levelConfig = GLevelConfig.getG(level);
        foreach (var rewardId in levelConfig.reward)
        {
            var rewardConfig = GRewardConfig.getG(rewardId);
            if (rewardConfig.type == 1)
            {
                foreach (var packReward in rewardConfig.pack)
                {
                    rewardList.add(new RewardData()
                    {
                        rewardResId = packReward[0],
                        rewardNum = packReward[1]
                    });
                }
            }
            else if (rewardConfig.type == 3)
            {
                foreach (var packReward in rewardConfig.pack)
                {
                    var tmpRewardList = UserSystemUtils.randomHeroPieceRewardData(packReward[1]);
                    rewardList.addAll(tmpRewardList);
                }
            }
        }
        return rewardList;
    }

    /// <summary>
    /// 获取关卡暂停奖励
    /// </summary>
    /// <param name="level"></param>
    /// <returns></returns>
    public static SList<RewardData> getLevelPauseReward(int level)
    {
        var rewardList = new SList<RewardData>();
        
        // 进度奖励
        var rate = DYBattleData.shareData().trainTravelTime / DYBattleData.shareData().totalTrainTravelTime * 100;
        var rewardRate = 0F;
        for (int i = GConstant.RewardPercentage.Length - 1; i >= 0; i--)
        {
            if (rate >= GConstant.RewardPercentage[i])
            {
                rewardRate = GConstant.RewardPercentage[i] / 100F;
                if (i == GConstant.RewardPercentage.Length - 1)
                {
                    rewardRate = 1F;
                }
                break;
            }
        }
        if (rewardRate == 0)
        {
            return rewardList;
        }
        
        var levelConfig = GLevelConfig.getG(level);
        foreach (var rewardId in levelConfig.reward)
        {
            var rewardConfig = GRewardConfig.getG(rewardId);
            if (rewardConfig.type == 1)
            {
                foreach (var packReward in rewardConfig.pack)
                {
                    rewardList.add(new RewardData()
                    {
                        rewardResId = packReward[0],
                        rewardNum =  (int)Math.Ceiling(packReward[1] * rewardRate)
                    });
                }
            }
            else if (rewardConfig.type == 3)
            {
                foreach (var packReward in rewardConfig.pack)
                {
                    var tmpRewardList = UserSystemUtils.randomHeroPieceRewardData((int)Math.Ceiling(packReward[1] * rewardRate));
                    rewardList.addAll(tmpRewardList);
                }
            }
        }
        return rewardList;
    }
    
    /// <summary>
    /// 关卡怪物总数
    /// </summary>
    /// <param name="level"></param>
    /// <returns></returns>
    public static int getLevelTotalMonsterNum(int level)
    {
        var totalNum = 0;
        var platformList = GLevelPlatformConfigEx.levelPlatformMap[level];
        foreach (var platformConfig in platformList)
        {
            foreach (var waveId in platformConfig.waveid)
            {
                var levelWaveConfig = GLevelWaveConfig.getG(waveId);
                totalNum += levelWaveConfig.num;
            }
        }
        return totalNum;
    }

    /// <summary>
    /// 获取战斗星级
    /// </summary>
    /// <returns></returns>
    public static int getLevelBattleStarCount()
    {
        var monsterNum = DYBattleData.shareData().monsterNum;
        var maxMonsterNum = DYBattleData.shareData().maxMonsterNum;

        var rate = monsterNum / (float) maxMonsterNum * 100;
        if (rate <= GConstant.StarLevel[0][0])
        {
            return GConstant.StarLevel[0][1];
        }
        if (rate <= GConstant.StarLevel[1][0])
        {
            return GConstant.StarLevel[1][1];
        }
        return GConstant.StarLevel[2][1];
    }

    /// <summary>
    /// 关卡战斗结果
    /// </summary>
    public static void levelBattleResult()
    {
        var levelId = Math.Min(curLevelId, nextLevelId);
        if (levelId >= maxLevelId)
        {
            return;
        }

        var star = DYBattleData.shareData().starCount;
        var levelData = getLevelItemDataOrCreate(levelId);
        levelData.star = star;
        
        // 更新星星总数
        updateTotalStarCount(star);
        
        updateNextLevel(levelId);
        curLevelId = nextLevelId;
        
        initLevelRewardRedPoint();
    }
    
    /// <summary>
    /// 获取战斗资源
    /// </summary>
    /// <returns></returns>
    public static SSet<string> getBattleRes(int level = 0)
    {
        if (level == 0)
        {
            level = curLevelId;
        }
        var resSet = new SSet<string>();
        var levelConfig = GLevelConfig.getG(level);
        // 英雄
        {
            var heroList = UserSystemUtils.getHeroPosList();
            foreach (var heroItemData in heroList)
            {
                var heroConfig = GHeroConfig.getG(heroItemData.id);
                var modelConfig = GModelConfig.getG(heroConfig.model);
                resSet.add(modelConfig.model);
            }    
        }
        
        // 战斗场景
        resSet.add(levelConfig.map);
        
        // 怪物
        var monsterIdList = getMonsterIdList(level);
        foreach (var monsterId in monsterIdList)
        {
            var monsterConfig = GMonsterConfig.getG(monsterId);
            var modelConfig = GModelConfig.getG(monsterConfig.model);
            resSet.add(modelConfig.model);
        }
        return resSet;
    }
    
    /// <summary>
    /// 预加载场景资源
    /// </summary>
    /// <param name="level"></param>
    public static void scenePreload(int level = 0, Action overCb = null)
    {
        var resSet = getBattleRes(level);
        AssetControl.loadSetVersionAsset(resSet, (b, s, arg3) =>
        {
            overCb?.Invoke();
        });
    }
}
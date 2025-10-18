using ShineEngine;
using UnityEngine;

public partial class UIBattleLogic : BaseLogic
{
    // bossIcon列表
    public SList<ItemBattleBossIcon> itemBossList = new SList<ItemBattleBossIcon>();
    
    /// <summary>
    /// 站台更新
    /// </summary>
    /// <param name="delay"></param>
    public void stationUpdate(int delay)
    {
        refreshStationPro();
    }

    /// <summary>
    /// 刷新站台UI
    /// </summary>
    public void refreshStationUI()
    {
        initStationBoss();
        refreshStationPro();
    }

    /// <summary>
    /// 初始化boss
    /// </summary>
    public void initStationBoss()
    {
        var level = AdventureSystemUtils.curLevelId;
        var platformList = GLevelPlatformConfigEx.levelPlatformMap[level];
        
        var maxTime = DYBattleData.shareData().totalTrainTravelTime;
        var tmpTime = 0F;
        for (int i = 0; i < platformList.Count; i++)
        {
            var platformConfig = platformList[i];
            if (platformConfig.boss == 1)
            {
                var itemBoss = ItemBattleBossIcon.create();
                itemBoss.SetPivot(0.5f, 0.5f, true);
                model.contentComp.stationComp.AddChild(itemBoss);
                
                itemBoss.position = new Vector2(tmpTime / maxTime * model.contentComp.stationComp.posGra.x, 
                    -model.contentComp.stationComp.posGra.y + itemBoss.height / 2);
                itemBoss.logic.platformIndex = i;
                itemBossList.add(itemBoss);
            }
            tmpTime += platformConfig.traveltime + ConstantUtils.trainPrepareEnterStationTime + ConstantUtils.trainEnterStationTime;
        }
    }

    /// <summary>
    /// 刷新站台Boss
    /// </summary>
    public void refreshStationBoss()
    {
        for (int i = 0; i < itemBossList.size(); i++)
        {
            var itemBoss = itemBossList[i];
            if (itemBoss.logic.platformIndex <= DYBattleData.shareData().platformIndex)
            {
                itemBoss.visible = false;
            }
        }
    }
    
    /// <summary>
    /// 刷新站台进度
    /// </summary>
    public void refreshStationPro()
    {
        var travelTime = DYBattleData.shareData().trainTravelTime;
        var totalTravelTime = DYBattleData.shareData().totalTrainTravelTime;
        if (totalTravelTime == 0) {
            return;
        }
        
        var proVal = travelTime / totalTravelTime;
        model.contentComp.stationComp.proImg.width = proVal * model.contentComp.stationComp.bgImg.width;
        model.contentComp.stationComp.posImg.x = proVal * model.contentComp.stationComp.posGra.x;
    }
}
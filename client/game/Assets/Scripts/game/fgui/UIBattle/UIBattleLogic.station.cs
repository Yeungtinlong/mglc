using UnityEngine;

public partial class UIBattleLogic : BaseLogic
{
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
        refreshBoss();
        refreshStationPro();
    }

    /// <summary>
    /// 刷新boss
    /// </summary>
    public void refreshBoss()
    {
        var level = AdventureSystemUtils.curLevelId;
        var platformList = GLevelPlatformConfigEx.levelPlatformMap[level];
        
        var maxTime = DYBattleData.shareData().totalTrainTravelTime;
        var tmpTime = 0F;
        for (int i = 0; i < platformList.Count; i++)
        {
            if (platformList[i].boss == 1)
            {
                var platformConfig = platformList[i];
                
                var itemBoss = ItemBattleBossIcon.create();
                itemBoss.SetPivot(0.5f, 0.5f, true);
                model.contentComp.stationComp.AddChild(itemBoss);
                
                itemBoss.position = new Vector2(tmpTime / maxTime * model.contentComp.stationComp.posGra.x, 
                    -model.contentComp.stationComp.posGra.y + itemBoss.height / 2);
                tmpTime += platformConfig.traveltime + ConstantUtils.trainPrepareEnterStationTime + ConstantUtils.trainEnterStationTime;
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

        var proVal = travelTime / totalTravelTime;
        model.contentComp.stationComp.proImg.width = proVal * model.contentComp.stationComp.bgImg.width;
        model.contentComp.stationComp.posImg.x = proVal * model.contentComp.stationComp.posGra.x;
    }
}
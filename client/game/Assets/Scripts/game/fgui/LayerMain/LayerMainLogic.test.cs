using System;

/// <summary>
/// 测试
/// </summary>
public partial class LayerMainLogic : BaseLogic
{
    public void onTestBindUIEvent()
    {
        model.go1Btn.onClick.Set(() =>
        {
            onTestGo(1);
        });
        
        model.go2Btn.onClick.Set(() =>
        {
            onTestGo(2);
        });
        
        model.go3Btn.onClick.Set(() =>
        {
            onTestGo(3);
        });
    }
    
    /// <summary>
    /// 星数
    /// </summary>
    /// <param name="star"></param>
    public void onTestGo(int star)
    {
        var energyCount = 1;
        if (!UserSystemUtils.isEnergyEnough(energyCount))
        {
            TopTextInfoLogic.show("车票不足");
            return;
        }
        
        var levelId = Math.Min(AdventureSystemUtils.curLevelId, AdventureSystemUtils.nextLevelId);
        if (levelId >= AdventureSystemUtils.maxLevelId)
        {
            TopTextInfoLogic.show("已全部通关");
            return;
        }
        
        // 扣除体力
        UserSystemUtils.updateEnergyCount(-energyCount);

        var levelData = AdventureSystemUtils.getLevelItemDataOrCreate(levelId);
        levelData.star = star;
        
        // 更新星星总数
        AdventureSystemUtils.updateTotalStarCount(star);
        
        AdventureSystemUtils.updateNextLevel(levelId);
        AdventureSystemUtils.curLevelId = AdventureSystemUtils.nextLevelId;
        
        refreshChapterUI();
        
        UserSystemUtils.initMainRedPoint();
    }
}
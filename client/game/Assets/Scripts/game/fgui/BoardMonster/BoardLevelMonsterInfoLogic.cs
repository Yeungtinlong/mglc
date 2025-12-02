using ShineEngine;

public partial class BoardLevelMonsterInfoData : IShowData
{
    // 章节
    public int chapter;
    
    // 关卡
    public int level;
}
public partial class BoardLevelMonsterInfoLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 关闭
        model.closeBtn.onClick.Set(dispose);
    }

    public override void onRefreshData()
    {
        base.onRefreshData();

        refreshUI();
    }

    /// <summary>
    /// 刷新界面
    /// </summary>
    public void refreshUI()
    {
        model.titleLb.text = GLanguageConfig.getText(GChapterConfig.getG(showData.chapter).desc);
        model.monsterDescLb.text = GLanguageConfig.getText("benguanguaiwu");
        model.rewardDescLb.text = GLanguageConfig.getText("benguandiaoluo");
        
        refreshMonsterUI();

        refreshRewardUI();
    }
    
    /// <summary>
    /// 刷新怪物UI
    /// </summary>
    public void refreshMonsterUI()
    {
        var monsterIdList = AdventureSystemUtils.getMonsterIdList(showData.level);
        var monsterList = new SList<TmpMonsterItemata>();
        foreach (var monsterId in monsterIdList)
        {
            var monsterConfig = GMonsterConfig.getG(monsterId);
            monsterList.add(new TmpMonsterItemata()
            {
                id = monsterId,
                boss = monsterConfig.boss
            });
        }
        monsterList.sort((o1, o2) =>
        {
            if (o1.boss == o2.boss)
            {
                return o1.id - o2.id;
            }

            return o2.boss - o1.boss;
        });
        
        model.monsterList.itemRenderer = (index, item) =>
        {
            var monsterConfig = GMonsterConfig.getG(monsterList[index].id);
            var itemInfo = item as ItemLevelMonsterInfo;
            itemInfo.nameLb.text = GLanguageConfig.getText(monsterConfig.name);
            itemInfo.iconLoader.url = GModelConfig.getG(monsterConfig.model).icon1;
            
            itemInfo.onClick.Set(() =>
            {
                BoardNewMonsterLogic.show(new BoardNewMonsterData()
                {
                    monsterId = monsterConfig.id,
                    isInBattle = false
                });
            });
        }; 
        model.monsterList.numItems = monsterList.Count;
    }
    
    /// <summary>
    /// 刷新奖励UI
    /// </summary>
    public void refreshRewardUI()
    {
        var levelConfig = GLevelConfig.getG(showData.level);

        SList<int[]> rewardList = new SList<int[]>();
        for (int i = 0; i < levelConfig.reward.Length; i++)
        {
            var rewardConfig = GRewardConfig.getG(levelConfig.reward[i]);
            foreach (var reward in rewardConfig.packShow)
            {
                rewardList.add(reward);
            }
        }
        
        model.rewardList.itemRenderer = (index, item) =>
        {
            var itemId = rewardList[index][0];
            var itemCount = rewardList[index][1];

            var itemConfig = GItemConfig.getG(itemId);
            var itemReward = item as ItemReward;
            itemReward.numLb.text = itemCount.ToString();
            itemReward.iconLoader.url = itemConfig.icon;
            itemReward.bgLoader.url = GQualityConfig.getG(itemConfig.quality).boxPath;
            
            itemReward.onClick.Set(() =>
            {
                BoardResDetailLogic.show(new BoardResDetailData()
                {
                    resId = itemId
                });
            });
        };
        model.rewardList.numItems = rewardList.Count;
    }
}

public class TmpMonsterItemata
{
    // 怪物Id
    public int id;

    // 是否boss 1是 0否
    public int boss;
}
using ShineEngine;

/// <summary>
/// 英雄技能
/// </summary>
public partial class UIBattleLogic : BaseLogic
{
    // 技能
    public SMap<int, ItemBattleSkill> skillMap = new();
    
    public void refreshSkillUI()
    {
        var heroList = UserSystemUtils.getHeroPosList();
        model.contentComp.skillList.itemRenderer = (index, item) =>
        {
            var itemSkill = item as ItemBattleSkill;
            itemSkill.logic.heroId = heroList[index].id;
            itemSkill.onClick.Set(() =>
            {
                var param = new UI2SceneParam()
                {
                    type = UI2SceneType.heroCastSkill,
                    heroId = heroList[index].id,
                    isCanCastSkill = true,
                };
                DYBattleData.shareData().ui2SceneAction?.Invoke(param);
                if (!param.isCanCastSkill)
                {
                    TopTextInfoLogic.show(GLanguageConfig.getText("nuqibuzu"));
                }
            });
            itemSkill.proImg.fillAmount = 0;
            skillMap[heroList[index].id] = itemSkill;
        };
        model.contentComp.skillList.numItems = heroList.Count;
        model.contentComp.skillList.ResizeToFit();
    }

    /// <summary>
    /// 刷新英雄技能
    /// </summary>
    /// <param name="heroId"></param>
    /// <param name="rageVal"></param>
    public void refreshHeroSkill(int heroId, int rageVal)
    {
        if (skillMap.tryGetValue(heroId, out var itemSkill))
        {
            itemSkill.proImg.fillAmount = rageVal / (float)GConstant.RageMax;

            if (rageVal >= GConstant.RageMax)
            {
                
            }
        }
    }
}
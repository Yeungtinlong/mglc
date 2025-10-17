public partial class UIBattleLogic : BaseLogic
{
    /// <summary>
    /// 刷新怪物数量进度
    /// </summary>
    public void refreshMonsterNumPro()
    {
        var monsterNum = DYBattleData.shareData().monsterNum;
        var maxMonsterNum = DYBattleData.shareData().maxMonsterNum;
        model.contentComp.monsterProImg.fillAmount = monsterNum / (float)maxMonsterNum;
        model.contentComp.monsterNumLb.text = $"{monsterNum}/{maxMonsterNum}";

        if (monsterNum >= AdventureSystemUtils.getWarnMonsterNum())
        {
            model.redComp.visible = true;
            model.redComp.t0.Play(-1, 0, () => { });
        }
        else
        {
            model.redComp.t0.Stop();
            model.redComp.visible = false;
        }
    }

    /// <summary>
    /// 刷新新怪物
    /// </summary>
    public void refreshNewMonster()
    {
        var monsterIdList = DYBattleData.shareData().newMonsterIdList;
        model.contentComp.monsterList.itemRenderer = (index, item) =>
        {
            var monsterId = monsterIdList[index];
            
            item.onClick.Set(() =>
            {
                TopTextInfoLogic.show("这是怪物详情提示");
                DYBattleData.shareData().newMonsterIdList.removeObj(monsterId);
                refreshNewMonster();
            });
        };
        model.contentComp.monsterList.numItems = monsterIdList.size();
        model.contentComp.monsterList.ResizeToFit();
    }
}
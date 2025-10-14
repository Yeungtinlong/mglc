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
    } 
}
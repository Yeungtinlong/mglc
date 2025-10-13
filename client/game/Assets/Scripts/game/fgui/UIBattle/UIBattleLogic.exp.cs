public partial class UIBattleLogic : BaseLogic
{
    /// <summary>
    /// 刷新经验数据
    /// </summary>
    public void refreshExp()
    {
        var expData = DYBattleData.shareData().expData;

        if (expData.isMaxLevel)
        {
            model.contentComp.expComp.levelLb.text = "";
            model.contentComp.expComp.proImg.fillAmount = 1;
        }
        else
        {
            var levelUpConfig = GLevelUpConfig.getG(expData.level);
            model.contentComp.expComp.proImg.fillAmount = expData.exp / (float)levelUpConfig.exp;
            model.contentComp.expComp.levelLb.text = expData.level.ToString();
        }
    } 
}
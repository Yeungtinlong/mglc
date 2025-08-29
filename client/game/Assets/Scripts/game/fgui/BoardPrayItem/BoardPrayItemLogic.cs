/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardPrayItemData : IShowData
{
    public int prayId;
    public PrayInfo prayInfo;
}

public partial class BoardPrayItemLogic : BaseLogic
{
    public override void onShow()
    {
        if (showData.prayInfo.type == GEventType.HeroicPiece)
        {
            var resCfg = GResConfig.getG(showData.prayInfo.id);
            model.nameLb.text = resCfg.describe;
            model.desLb.text = resCfg.content;
            model.resLoader.url = resCfg.icon;
            model.quaLoader.url = GUnitQualityConfig.getG(resCfg.quality).frame;
            model.numLb.text = showData.prayInfo.count.ToString();
        }
        else if (showData.prayInfo.type == GEventType.Unit)
        {
            var resCfg = GResConfig.getG(showData.prayInfo.heroicPiece);
            model.nameLb.text = resCfg.describe;
            model.desLb.text = resCfg.content;
            model.resLoader.url = resCfg.icon;
            model.quaLoader.url = GUnitQualityConfig.getG(resCfg.quality).frame;
            var prayCfg = GPrayConfig.getG(GPrayType.HeroicStone);
            model.numLb.text = (int) prayCfg.parameter[0] + "";
        }
        else
        {
            var prayCfg = GPrayConfig.getG(showData.prayId);
            model.nameLb.text = prayCfg.describe;
            model.desLb.text = prayCfg.describe1;
            model.resLoader.url = prayCfg.icon;
            model.quaLoader.url = GUnitQualityConfig.getG(prayCfg.quality).frame;
            model.numLb.text = showData.prayInfo.count.ToString();
        }
    }
}
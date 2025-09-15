using FairyGUI;


public partial class LayerGameData : IShowData
{
}
public partial class LayerGameLogic : BaseLogic
{
    public override void onShow()
    {
        UIConfig.lockOffsetTop = true;
        UINavigationLogic.show();
    }
}
public partial class UIBattleNewData : IShowData
{
}
public partial class UIBattleNewLogic : BaseLogic
{
    /// <summary>
    /// 是否显示加载界面
    /// </summary>
    /// <param name="isShow"></param>
    public void showorHideLoading(bool isShow)
    {
        model.loadingComp.visible = isShow;
    }
}
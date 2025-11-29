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
        // 暂时用不到，都设置成隐藏了
        model.loadingComp.visible = false;
    }
}
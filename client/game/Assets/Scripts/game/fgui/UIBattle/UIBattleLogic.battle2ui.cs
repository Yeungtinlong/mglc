public partial class UIBattleLogic : BaseLogic
{
    /// <summary>
    /// 战斗到UI
    /// </summary>
    /// <param name="param"></param>
    public void handleBattle2UI(Scene2UIParam param)
    {
        if (param.type == Battle2UIType.none)
        {
            handleNone(param);
        }
    }

    /// <summary>
    /// 无操作
    /// </summary>
    /// <param name="param"></param>
    public void handleNone(Scene2UIParam param)
    {
        TopTextInfoLogic.show("被点击了。。。");
    }
}
using ShineEngine;

public partial class DebugPanelLogic : BaseLogic
{
    /// <summary>
    /// 签到
    /// </summary>
    /// <param name="list"></param>
    public void sign(SList<DebugItemInfo> list)
    {
        list.add(new DebugItemInfo()
        {
            name = "签到",
            newLine = false,
            des = "",
            onExecFunc = (info) =>
            {
                UserSystemUtils.resetDaySignData();
            }
        });
    }
}
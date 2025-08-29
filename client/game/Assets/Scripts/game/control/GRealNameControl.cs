public class GRealNameControl : RealNameControl
{
    /// <summary>
    /// 防成谜回调,游戏来确定是否弹窗提示
    /// </summary>
    public override void onAntiAddict(string info)
    {
        SystemMessageLogic.show(info, "提示", "退出游戏", "", (() =>
        {
#if UNITY_EDITOR
            TopTextInfoLogic.show("开发环境直接进入");
#else
            GameC.main.exit();
#endif
        }));
    }
}
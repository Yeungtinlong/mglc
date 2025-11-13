public partial class BoardTaskData : IShowData
{

}
public partial class BoardTaskLogic : BaseLogic
{
    public override void onShow()
    {
        model.signNavBtn.title = GLanguageConfig.getText("qiandao");
        model.taskNavBtn.title = GLanguageConfig.getText("task");
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 控制器变化
        model.navController.onChanged.Set(() =>
        {
            if (model.navController.selectedIndex == 1)
            {
                model.titleLb.text = GLanguageConfig.getText("qiandao");
                model.signPageComp.logic.refreshUI();
            }
            else if (model.navController.selectedIndex == 2)
            {
                model.titleLb.text = GLanguageConfig.getText("task");
                model.taskPageComp.logic.refreshUI();
            }
        });
        
        // 关闭
        model.closeBtn.onClick.Set(dispose);
    }
    
    public override void onRefreshData()
    {
        base.onRefreshData();
        
        model.navController.selectedIndex = 1;
    }
}
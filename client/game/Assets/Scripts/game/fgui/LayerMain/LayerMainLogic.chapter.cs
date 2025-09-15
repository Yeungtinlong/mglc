/// <summary>
/// 章节
/// </summary>
public partial class LayerMainLogic : BaseLogic
{
    public void onChapterBindUIEvent()
    {
        // 向左箭头
        model.leftArrowBtn.onClick.Set(() =>
        {
        });
        
        // 向右箭头
        model.rightArrowBtn.onClick.Set(() =>
        {
            
        });
        
        // 发车
        model.goBtn.onClick.Set(onGo);
        
        // 前往最新章节
        model.goChapterBtn.onClick.Set(() =>
        {
        });
    }
    
    /// <summary>
    /// 刷新章节UI
    /// </summary>
    public void refreshChapterUI()
    {
    }
    
    public void onGo()
    {
        GameC.scene.openScene(new BattleScene(), () =>
        {
            UIBattleLogic.show();
        });
    }
}
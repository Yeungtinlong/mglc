public partial class ItemChapterLevelBtnLogic : ItemLogic
{
    // 关卡
    public int level;
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        model.onClick.Set(() =>
        {
            if (level > AdventureSystemUtils.nextLevelId)
            {
                return;
            }

            if (level == AdventureSystemUtils.curLevelId)
            {
                return;
            }
            
            var chapterEvt = EventChapterData.create();
            chapterEvt.type = chapterEvt.goChapterType();
            chapterEvt.level = level;
            chapterEvt.dispatch();
        });
    }
}
public partial class ItemBattleInfoLogic : ItemLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 遮罩
        model.maskComp.onClick.Set(() =>
        {
            playAni();
        });
    }

    public void playAni()
    {
        model.t0.Play();
    }
}
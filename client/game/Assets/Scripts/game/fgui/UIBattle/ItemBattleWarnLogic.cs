using UnityEngine;

public partial class ItemBattleWarnLogic : ItemLogic
{
    // 是否可显示
    public bool isCanShow;
    
    public override void onShow()
    {
        base.onShow();
        model.contentComp.warnLb.text = GLanguageConfig.getText("shangxianjinggao");
        model.visible = false;
        isCanShow = true;
        
        model.openAni.SetHook("play", () => { 
            model.contentComp.t0.Play();
            model.contentComp.renAni.Play(-1, 0, null);
        });
    }

    /// <summary>
    /// 初始化位置
    /// </summary>
    /// <param name="posVec"></param>
    public void initPos(Vector2 posVec)
    {
        model.position = posVec;
    }
    
    public void onUpdate(int dt)
    {
        var monsterNum = DYBattleData.shareData().monsterNum;
        var warnMonsterNum = AdventureSystemUtils.getWarnMonsterNum();
        if (monsterNum >= warnMonsterNum)
        {
            showWarn();
            isCanShow = false;
        }
        else
        {
            hideWarn();
            isCanShow = true;
        }
        
        if (!model.visible)
        {
            return;
        }
        
        var maxMonsterNum = DYBattleData.shareData().maxMonsterNum;
        model.contentComp.numLb.text = $"{monsterNum}/{maxMonsterNum}";
    }

    /// <summary>
    /// 显示警告
    /// </summary>
    public void showWarn()
    {
        if (model.visible || !isCanShow)
        {
            return;
        }

        isCanShow = false;
        model.visible = true;
        model.openAni.Play(1, 0, () => {});
        AudioUtils.playFguiCommonSound(AudioUtils.commonSound1500004);
    }

    /// <summary>
    /// 隐藏警告
    /// </summary>
    public void hideWarn()
    {
        if (model.visible)
        {
            model.visible = false;
            model.closeAni.Play(1, 0, () => { });    
        }
    }
}
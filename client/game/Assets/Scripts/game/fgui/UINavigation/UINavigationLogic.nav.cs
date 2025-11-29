
public partial class UINavigationLogic : BaseLogic
{
    /// <summary>
    /// 改变导航
    /// </summary>
    public void onChangeNav()
    {
        // 商店
        if (LayerShopLogic.logic != null)
        {
            LayerShopLogic.logic.model.visible = false;
        }

        // 防御塔
        if (LayerTurretLogic.logic != null)
        {
            LayerTurretLogic.logic.model.visible = false;
        }
        
        // 战斗界面
        if (LayerMainLogic.logic != null)
        {
            LayerMainLogic.logic.model.visible = false;
            LayerMainLogic.logic.hideHandle();
        }
        
        // 车头界面
        if (LayerTrainLogic.logic != null)
        {
            LayerTrainLogic.logic.model.visible = false;
        }
        
        // 英雄界面
        if (LayerHeroLogic.logic != null)
        {
            LayerHeroLogic.logic.model.visible = false;
        }
        
        var selectIndex = UserSystemUtils.navSelectIndex;
        
        // 大背景
        if (selectIndex == EnumNavType.battle)
        {
            LayerGameLogic.logic.hideBg();
        }
        else
        {
            LayerGameLogic.logic.showBg();    
        }
        
        // 商店界面
        if (selectIndex == EnumNavType.shop)
        {
            if (LayerShopLogic.logic != null)
            {
                LayerShopLogic.logic.model.visible = true;
                LayerShopLogic.logic.refreshUI();
            }
            else
            {
                LayerShopLogic.show();
            }
        }
        else if (selectIndex == EnumNavType.turret) // 防御塔
        {
            if (LayerTurretLogic.logic != null)
            {
                LayerTurretLogic.logic.refreshUI();
                LayerTurretLogic.logic.model.visible = true;
            }
            else
            {
                LayerTurretLogic.show();
            }
        }
        else if (selectIndex == EnumNavType.battle) // 战斗
        {
            if (LayerMainLogic.logic != null)
            {
                LayerMainLogic.logic.playEntryAni();
                LayerMainLogic.logic.model.visible = true;
            }
            else
            {
                LayerMainLogic.show();
            }
        }
        else if (selectIndex == EnumNavType.train) // 车头
        {
            if (LayerTrainLogic.logic != null)
            {
                LayerTrainLogic.logic.model.visible = true;
            }
            else
            {
                LayerTrainLogic.show();
            }
        }
        else if (selectIndex == EnumNavType.hero) // 英雄
        {
            if (LayerHeroLogic.logic != null)
            {
                LayerHeroLogic.logic.model.visible = true;
            }
            else
            {
                LayerHeroLogic.show();
            }
        }

        playNavAni();
    }

    /// <summary>
    /// 播放导航动画
    /// </summary>
    public void playNavAni()
    {
        var selectIndex = UserSystemUtils.navSelectIndex;
        var preSelectIndex = UserSystemUtils.preNavSelectIndex;

        var tmpIndex = 1;
        foreach (var navBtn in navBtns)
        {
            if (preSelectIndex == tmpIndex)
            {
                navBtn.selectAni.PlayReverse();
            }
            else if (selectIndex == tmpIndex)
            {
                navBtn.selectAni.Play();
            }
            else if (tmpIndex < selectIndex)
            {
                navBtn.leftShakeAni.Play();
            }
            else
            {
                navBtn.rightShakeAni.Play();
            }

            tmpIndex++;
        }
    }
}
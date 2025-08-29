/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEditor;

public partial class BoardEquipUnionData : IShowData
{
    public int heroId;
}
public partial class BoardEquipUnionLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.closeBtn.onClick.Set(dispose);
        
        // 激活
        model.activeBtn.onClick.Set(() =>
        {
            EventEquipUnionData.create(showData.heroId).dispatch();
        });
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        refresUI();
    }

    private void refresUI(bool isPlayerEffect = false)
    {
        var keyList = GEquipmentUnionConfig.getGDic().getSortedKeyList();
        var heroData = HeroSystemUtils.getHeroDataById(showData.heroId);

        var setSelectIndex = false;
        model.unionList.itemRenderer = (index, item) =>
        {
            var unionItem = item as ItemEquipUnion;
            unionItem?.logic.refreshUI(keyList[index], heroData, isPlayerEffect);
            
            var unionConfig = GEquipmentUnionConfig.getG(keyList[index]);
            // 未激活状态
            if (unionItem.stateController.selectedIndex == 0 && !setSelectIndex)
            {
                var canActive = heroData.isPutOnAllEquip() &&
                                EquipSystemUtils.canActiveEquipUnion(heroData, unionConfig);
                
                setSelectIndex = true;
                unionItem.selectIcon.visible = true;
                unionItem.colorController.selectedIndex = canActive ? 1 : 0;
            }
            else
            {
                unionItem.selectIcon.visible = false;
                unionItem.colorController.selectedIndex = 0;
            }
        };
        model.unionList.numItems = keyList.Count;

        var unionConfig = GEquipmentUnionConfig.getG(heroData.unionLevel + 1);
        model.resComp.visible = unionConfig != null;
        model.fullLevelLb.visible = unionConfig == null;
        if (unionConfig != null)
        {
            var resId = unionConfig.cost[1];
            var needCount = unionConfig.cost[2];
            var total = ResSystemUtils.getResCount(resId);
                
            model.resComp.resBtn.logic.setInfo(resId,-2);
            model.resComp.needLb.text = $"{needCount}";
            model.resComp.totalLb.text = $"{total}";
            model.resComp.stateController.selectedIndex = total >= needCount ? 0 : 1;
        }
        model.redPoint.visible = EquipSystemUtils.isShowEquipUnionRedPoint(showData.heroId);
    }
    
    
    /// <summary>
    /// 法器共鸣
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onEquipUnion(EventEquipUnionData evt)
    {
        if (evt.code != ErrorCode.ERROR_CODE_RES_NOT_ENOUGH)
        {
            MainC.audio.playSound(AudioUtils.uiClickSound);
        }
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            refresUI(true);
        }
    }

    [BindSysEvent]
    private void onSendReward(EventSendRewardData evt)
    {
        refresUI();
    }
}
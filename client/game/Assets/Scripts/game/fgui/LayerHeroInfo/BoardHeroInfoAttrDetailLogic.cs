/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using System.Collections.Generic;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;

public partial class BoardHeroInfoAttrDetailData : IShowData
{
    public int heroId;
}
public partial class BoardHeroInfoAttrDetailLogic : BaseLogic
{
    public override void onShow()
    {
        // Ctrl.log("[BoardHeroInfoAttrDetail] model 显示 ...");
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.backBtn.onClick.Set(dispose);
        
        // 属性详情遮罩
        model.maskComp.onClick.Set(() =>
        {
            MainC.audio.playSound(AudioUtils.uiClickSound);
            showOrHideAttrDetail(null, null);
        });
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        refreshUI();
    }

    private void refreshUI()
    {
        var heroData = HeroSystemUtils.getHeroDataById(showData.heroId);
        //基础属性
        var attributePackage = BattleTools.getHeroAttributePackage(heroData);
        
        // 基础属性
        refreshAttrUI(model.baseAttrList, GAttributeConfigEx.unitBaseAttrArr, attributePackage);
        
        // 特殊属性
        refreshAttrUI(model.specialAttrList, GAttributeConfigEx.unitSpecialAttrArr, attributePackage);
    }

    /// <summary>
    /// 刷新属性列表
    /// </summary>
    /// <param name="attrList"></param>
    /// <param name="attrArr"></param>
    /// <param name="attrPackage"></param>
    public void refreshAttrUI(GList attrList, int[] attrArr, AttributePackage attrPackage)
    {
        attrList.itemRenderer = (index, item) =>
        {
            var attrId = attrArr[index];
            var attrConfig = GAttributeConfig.getG(attrId);
            var attrVal = attrPackage[attrId];
            var valStr = "" + Math.Ceiling(attrVal); 
            if (!string.IsNullOrEmpty(attrConfig.showFormat))
            {
                valStr = CommonUtils.doubleToPerStr1(attrVal);
            }
            (item as ItemAttrTxt2)?.logic.showInfo(attrConfig.describe, valStr);
            
            item.onClick.Set(() =>
            {
                MainC.audio.playSound(AudioUtils.uiClickSound);
                showOrHideAttrDetail(attrConfig, item);
            });
        };
        attrList.numItems = attrArr.Length;
    }

    /// <summary>
    /// 显示/隐藏属性详情
    /// </summary>
    /// <param name="attrConfig">属性配置</param>
    /// <param name="itemObj">具体属性条目</param>
    /// <param name="posFlag">详情位置是否变化</param>
    public void showOrHideAttrDetail(GAttributeConfig attrConfig, GObject itemObj, bool posFlag = false)
    {
        if (attrConfig == null)
        {
            model.gInfo.visible = false;
            return;
        }
        
        model.gInfo.visible = !model.gInfo.visible;
        if (model.gInfo.visible)
        {
            model.descLb.text = attrConfig.describe + ":" + attrConfig.attributeDesc;
        }
        
        if (posFlag)
        {
            var pos = itemObj.TransformPoint(Vector2.zero, model);
            model.gDesc.y = pos.y - 180;
        }
    }
}
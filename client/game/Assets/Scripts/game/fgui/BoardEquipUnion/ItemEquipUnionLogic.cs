/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemEquipUnionLogic : ItemLogic
{

    private bool isLoadEffect;
        
    private const string effectUrl = "effects/prefabs/effect_equipment_unionActive.prefab"; 

    public void refreshUI(int unionId, HeroData heroData, bool isPlayerEffect = false)
    {
        var unionConfig = GEquipmentUnionConfig.getG(unionId);
        var strArr = unionConfig.desc.Split("+");
        model.unionLb.setTextParams(strArr[0], strArr[1]);
        model.levelLb.text = $"Lv.{unionConfig.level}";
        
        // 激活状态，0-未激活，1-已激活
        var selectedIndex = 0;
        
        if (heroData.isPutOnAllEquip())
        {
            if (EquipSystemUtils.canActiveEquipUnion(heroData, unionConfig))
            {
                // 已激活过
                if (heroData.unionLevel >= unionConfig.key)
                {
                    selectedIndex = 1;
                }
            }
        }
        model.stateController.selectedIndex = selectedIndex;

        if (!isLoadEffect)
        {
            isLoadEffect = true;
            model.effectObj.logic.loadEffect(effectUrl);
        }

        if (isPlayerEffect && selectedIndex == 1 && heroData.unionLevel == unionId)
        {
            playerEffect();
        }
    }

    /// <summary>
    /// 播放特效
    /// </summary>
    public void playerEffect()
    {
        model.effectObj.logic.playEffect();
    }
}
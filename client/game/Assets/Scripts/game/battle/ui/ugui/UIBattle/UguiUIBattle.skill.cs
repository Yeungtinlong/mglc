using ShineEngine;
using SuperScrollView;
using UnityEngine;
using UnityEngine.UI;

public partial class UguiUIBattle : MonoBehaviour
{
    [Header("英雄技能")] 
    [Tooltip("技能列表")] 
    public LoopListView2 skillListView;
    
    // 技能
    public SMap<int, UguiBattleItemSkill> skillMap = new();

    // 英雄数据
    public SList<HeroItemData> skillHeroList;

    public bool isSkillInit = false;
    
    public void skillStart()
    {
        if (!isSkillInit)
        {
            isSkillInit = true;
            skillListView.InitListView(0, OnGetItemByIndex);
            skillListView.GetComponent<ScrollRect>().vertical = false;
        }
    }
    
    public void refreshSkillUI()
    {
        skillHeroList = UserSystemUtils.getHeroPosList();
        skillListView.SetListItemCount(skillHeroList.Count, true);
    }

    LoopListViewItem2 OnGetItemByIndex(LoopListView2 listView, int index)
    {
        if (index < 0 || index >= skillHeroList.Count)
        {
            return null;
        }
        var itemData = skillHeroList[index];
        if (itemData == null)
        {
            return null;
        }
        LoopListViewItem2 item = listView.NewListViewItem("uguiBattleItemSkill");
        var itemSkillComp = item.GetComponent<UguiBattleItemSkill>();
        if (item.IsInitHandlerCalled == false)
        {
            item.IsInitHandlerCalled = true;
        }
        var heroId = itemData.id;
        itemSkillComp.setItemData(heroId);
        skillMap[heroId] = itemSkillComp;
        return item;
    }  
    
    /// <summary>
    /// 刷新英雄技能
    /// </summary>
    /// <param name="heroId"></param>
    /// <param name="rageVal"></param>
    public void refreshHeroSkill(int heroId, int rageVal)
    {
        if (skillMap.tryGetValue(heroId, out var itemSkill))
        {
            itemSkill.refreshPro(rageVal);
        }
    }
    
    public void skillDestroyBattle()
    {
        skillListView.SetListItemCount(0, false);
        skillListView.RefreshAllShownItem();

        if (skillHeroList != null)
        {
            skillHeroList.clear();
            skillHeroList = null;
        }

        foreach (var itemSkill in skillMap)
        {
            if (itemSkill.newEffectObj != null)
            {
                Destroy(itemSkill.newEffectObj);
            }
        }
        
        skillMap.clear();
    }
}
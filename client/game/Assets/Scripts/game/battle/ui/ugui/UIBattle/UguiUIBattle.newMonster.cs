using SuperScrollView;
using UnityEngine;

public partial class UguiUIBattle : MonoBehaviour
{
    [Header("新怪物")] 
    [Tooltip("列表")] 
    public LoopListView2 newMonsterListView;

    public bool isNewMonsterInit = false;
    
    /// <summary>
    /// 初始化列表
    /// </summary>
    public void newMonsterStart()
    {
        if (!isNewMonsterInit)
        {
            isNewMonsterInit = true;
            newMonsterListView.InitListView(0, OnGetNewMonsterItemByIndex);
        }
    }
    
    LoopListViewItem2 OnGetNewMonsterItemByIndex(LoopListView2 listView, int index)
    {
        if (index < 0 || index >= DYBattleData.shareData().newMonsterIdList.Count)
        {
            return null;
        }

        LoopListViewItem2 item = listView.NewListViewItem("uguiBattleItemNewMonster");
        var itemMonsterComp = item.GetComponent<UguiBattleItemNewMonster>();
        if (item.IsInitHandlerCalled == false)
        {
            item.IsInitHandlerCalled = true;
        }
        
        itemMonsterComp.setItemData(DYBattleData.shareData().newMonsterIdList[index]);
        return item;
    }
    
    /// <summary>
    /// 刷新新怪物
    /// </summary>
    public void refreshNewMonster()
    {
        newMonsterListView.SetListItemCount(DYBattleData.shareData().newMonsterIdList.Count, false);
        newMonsterListView.RefreshAllShownItem();
    }

    public void newMonsterDestroyBattle()
    {
        newMonsterListView.SetListItemCount(0, false);
        newMonsterListView.RefreshAllShownItem();
    }
}
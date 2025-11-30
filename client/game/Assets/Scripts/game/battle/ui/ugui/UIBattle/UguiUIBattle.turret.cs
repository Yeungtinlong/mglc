using SuperScrollView;
using UnityEngine;
using UnityEngine.UI;

public partial class UguiUIBattle : MonoBehaviour
{
    [Header("炮台")] 
    [Tooltip("炮台列表")] 
    public LoopListView2 turretListView;

    public bool isTurretInit = false;
    public void turretStart()
    {
        if (!isTurretInit)
        {
            isTurretInit = true;
            turretListView.InitListView(GConstant.TurretMax, OnGetTurretItemByIndex);
            turretListView.GetComponent<ScrollRect>().vertical = false;
        }
    }
    
    LoopListViewItem2 OnGetTurretItemByIndex(LoopListView2 listView, int index)
    {
        if (index < 0 || index >= GConstant.TurretMax)
        {
            return null;
        }

        if (DYBattleData.shareData().cardData == null)
        {
            return null;
        }
        
        var turretId = 0;
        var count = 0;
        if (index < DYBattleData.shareData().cardData.turretIdList.Count)
        {
            turretId = DYBattleData.shareData().cardData.turretIdList[index];
        }

        LoopListViewItem2 item = listView.NewListViewItem("uguiBattleItemTurret");
        var itemTurretComp = item.GetComponent<UguiIBattleItemTurret>();
        if (item.IsInitHandlerCalled == false)
        {
            item.IsInitHandlerCalled = true;
        }
        
        itemTurretComp.setItemData(turretId, count);
        return item;
    }

    /// <summary>
    /// 刷新卡牌列表
    /// </summary>
    public void refreshTurretUI()
    {
        turretListView.SetListItemCount(GConstant.TurretMax, true);
        turretListView.RefreshAllShownItem();
    }
    
    public void turretDestroyBattle()
    {
        turretListView.SetListItemCount(0, true);
        turretListView.RefreshAllShownItem();
    }
}
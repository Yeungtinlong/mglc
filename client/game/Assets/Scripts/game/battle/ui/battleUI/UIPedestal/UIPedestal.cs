using UnityEngine;

public class UIPedestal : MonoBehaviour
{
    // 炮台父节点
    public GameObject pedestalParent;

    // 炮台预制体
    public GameObject pedestalPrefab;
    
    private void Start()
    {
        BattleUIManager.instance.uiPedestal = this;
    }

    /// <summary>
    /// 初始化基座数据
    /// </summary>
    public void initPedestalData()
    {
        DYBattleData.shareData().pedestalMap.forEachValue(itemData =>
        {
            if (itemData.turretType == 0)
            {
                var pedestalItemObj = Instantiate(pedestalPrefab, pedestalParent.transform);
                pedestalItemObj.transform.position = itemData.pos;

                var itemComp = pedestalItemObj.GetComponent<UIPedestalItem>();
                if (itemComp == null)
                {
                    itemComp = pedestalItemObj.AddComponent<UIPedestalItem>();
                }

                itemComp.id = itemData.id;
            }
        });
    }
}
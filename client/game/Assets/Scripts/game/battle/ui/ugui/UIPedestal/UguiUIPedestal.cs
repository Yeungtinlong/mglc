using ShineEngine;
using UnityEngine;

public class UguiUIPedestal : MonoBehaviour
{
    // 炮台父节点
    public GameObject pedestalParent;

    // 炮台预制体
    public GameObject pedestalPrefab;

    // 背景图
    public GameObject bgObj;

    // 基座对象
    public GameObject pedestalItemObj;
    
    [HideInInspector]
    public float speed = 1.666F;
    [HideInInspector]
    public float curAlpha = 1F;
    [HideInInspector]
    private bool isDecreasing = true; // 控制变化方向

    [HideInInspector]
    public SMap<int, UguiUIPedestalItem> pedestalMap = new SMap<int, UguiUIPedestalItem>();
    
    /// <summary>
    /// 初始化基座数据
    /// </summary>
    public void initPedestalData()
    {
        if (pedestalMap.Count > 0)
        {
            return;
        }
        
        DYBattleData.shareData().pedestalMap.forEachValue(itemData =>
        {
            var pedestalItemObj = Instantiate(pedestalPrefab, pedestalParent.transform);
            pedestalItemObj.transform.position = itemData.pos;

            var itemComp = pedestalItemObj.GetComponent<UguiUIPedestalItem>();
            if (itemComp == null)
            {
                itemComp = pedestalItemObj.AddComponent<UguiUIPedestalItem>();
            }
            itemComp.id = itemData.id;
            itemComp.initUp();
            
            pedestalItemObj.SetActive(itemData.turretType == 0);
            pedestalMap[itemData.id] = itemComp;
        });
        
        bgObj.SetActive(false);
        showOrHidePedestalBtn(false);
    }

    /// <summary>
    /// 显示或隐藏基座按钮
    /// </summary>
    /// <param name="show"></param>
    public void showOrHidePedestalBtn(bool show)
    {
        foreach (var itemComp in pedestalMap)
        {
            DYBattleData.shareData().pedestalMap.tryGetValue(itemComp.id, out var itemData);
            itemComp.pedestalBtn.gameObject.SetActive(show && itemData.turretType == 0);
        }
    }
    
    /// <summary>
    /// 开始选择基座
    /// </summary>
    public void selectPedestalStart()
    {
        bgObj.SetActive(true);
        showOrHidePedestalBtn(true);
        BattleUIManager.instance.pedestalUIManager.showOrHidePedestal(false);
        
        foreach (var kv in pedestalMap)
        {
            if (DYBattleData.shareData().pedestalMap.tryGetValue(kv.id, out var itemData))
            {
                if (itemData.turretType == 0)
                {
                    kv.showUp();
                }
            }
        }
    }

    /// <summary>
    /// 选择基座结束
    /// </summary>
    public void selectPedestalOver()
    {
        bgObj.SetActive(false);
        showOrHidePedestalBtn(false);
        BattleUIManager.instance.pedestalUIManager.showOrHidePedestal(true);
        
        foreach (var kv in pedestalMap)
        {
            kv.hideBuild();
            kv.hideUp();
        }
        pedestalItemObj.SetActive(false);
    }
    
    private void Update()
    {
        if (BattleUIManager.instance == null || BattleUIManager.instance.stateHelper == null)
        {
            return;
        }
        
        if (!BattleUIManager.instance.stateHelper.isSelectPedestal())
        {
            return;
        }
        
        if (isDecreasing)
        {
            // 从1递减到0
            curAlpha -= speed * Time.deltaTime;
            if (curAlpha <= 0)
            {
                curAlpha = 0;
                isDecreasing = false; // 切换方向
            }
        }
        else
        {
            // 从0递增到1
            curAlpha += speed * Time.deltaTime;
            if (curAlpha >= 1)
            {
                curAlpha = 1;
                isDecreasing = true; // 切换方向
            }
        }
        
        pedestalMap.forEachValue(itemComp =>
        {
            if (DYBattleData.shareData().pedestalMap.tryGetValue(itemComp.id, out var itemData) &&
                itemData.turretType == 0)
            {
                itemComp.changeColor(curAlpha);
            }
        });
    }

    /// <summary>
    /// 隐藏背景图
    /// </summary>
    public void hideBgObj()
    {
        bgObj.SetActive(false);
        showOrHidePedestalBtn(false);
        pedestalItemObj.SetActive(false);
        BattleUIManager.instance.pedestalUIManager.showOrHidePedestal(true);
    }

    /// <summary>
    /// 显示新建炮台
    /// </summary>
    /// <param name="id"></param>
    public void startNewTurret(int id)
    {
        cancelNewTurret();
        showOrHidePedestalBtn(true);
        if (pedestalMap.tryGetValue(id, out var itemComp))
        {
            pedestalItemObj.SetActive(true);
            pedestalItemObj.transform.position = itemComp.transform.position;
            pedestalItemObj.GetComponent<UguiUIPedestalItem>().startNewTurret(id);
        }    
    }
    
    /// <summary>
    /// 取消新建炮台
    /// </summary>
    public void cancelNewTurret()
    {
        pedestalItemObj.SetActive(false);

        var itemComp = pedestalItemObj.GetComponent<UguiUIPedestalItem>();
        var id = itemComp.id;
        itemComp.id = 0;
        if (id > 0 && pedestalMap.tryGetValue(id, out var tmpItemComp))
        {
            tmpItemComp.cancelNewTurret(id);
        }
    }

    /// <summary>
    /// 销毁战斗
    /// </summary>
    public void destoryBattle()
    {
        foreach (var kv in pedestalMap)
        {
            Destroy(kv.gameObject);
        }
        pedestalMap.clear();
    }
}
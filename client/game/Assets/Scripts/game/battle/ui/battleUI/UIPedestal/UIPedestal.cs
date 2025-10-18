using System;
using ShineEngine;
using UnityEngine;
using UnityEngine.EventSystems;

public class UIPedestal : MonoBehaviour
{
    // 炮台父节点
    public GameObject pedestalParent;

    // 炮台预制体
    public GameObject pedestalPrefab;

    // 背景图
    public GameObject bgObj;
    
    [HideInInspector]
    public bool isPutting;
    
    [HideInInspector]
    public float speed = 1.666F;
    [HideInInspector]
    public float curAlpha = 1F;
    [HideInInspector]
    private bool isDecreasing = true; // 控制变化方向

    [HideInInspector]
    public SMap<int, UIPedestalItem> pedestalMap = new SMap<int, UIPedestalItem>();
    
    private void Start()
    {
        BattleUIManager.instance.uiPedestal = this;
        isPutting = false;
        
        // 检查场景中是否有 EventSystem
        if (FindObjectOfType<EventSystem>() == null)
        {
            Debug.LogError("场景中缺少 EventSystem！");
            // 自动创建 EventSystem
            GameObject eventSystem = new GameObject("EventSystem");
            eventSystem.AddComponent<EventSystem>();
            eventSystem.AddComponent<StandaloneInputModule>();
        }
        else
        {
            Debug.Log("EventSystem 存在");
        }
    }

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

            var itemComp = pedestalItemObj.GetComponent<UIPedestalItem>();
            if (itemComp == null)
            {
                itemComp = pedestalItemObj.AddComponent<UIPedestalItem>();
            }
            itemComp.id = itemData.id;
            
            pedestalItemObj.SetActive(itemData.turretType == 0);
            pedestalMap[itemData.id] = itemComp;
        });
        
        bgObj.SetActive(false);
    }

    /// <summary>
    /// 放炮台开始
    /// </summary>
    public void putPedestalStart()
    {
        isPutting = true;
        bgObj.SetActive(true);
    }

    /// <summary>
    /// 放炮台结束
    /// </summary>
    public void putPedestalOver()
    {
        isPutting = false;
        bgObj.SetActive(false);
    }
    
    private void Update()
    {
        if (!isPutting)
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
}
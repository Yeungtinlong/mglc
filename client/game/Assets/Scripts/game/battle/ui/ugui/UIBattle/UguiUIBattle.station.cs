using ShineEngine;
using UnityEngine;
using UnityEngine.UI;

public partial class UguiUIBattle : MonoBehaviour
{
    [Header("站台")]
    [Tooltip("等级经验进度条")]
    public Image stationProImg;

    [Tooltip("旗子")]
    public Image stationFlagImg;
    
    [Tooltip("boss 父节点")]
    public GameObject stationBossParent;

    [Tooltip("boss预制体")]
    public GameObject stationBossPrefab;
    
    [Tooltip("进度开始位置")]
    public GameObject stationStartPosObj;
    
    [Tooltip("进度结束位置")]
    public GameObject stationEndPosObj;
    
    // bossIcon列表
    [HideInInspector]
    public SList<GameObject> stationItemBossList = new SList<GameObject>();

    // 站台进度起始位置
    [HideInInspector]
    public Vector2 stationStartPosVec;

    // 站台进度宽度
    [HideInInspector]
    public float stationProMaxWidth;

    public void stationStart()
    {
        stationStartPosVec = stationStartPosObj.GetComponent<RectTransform>().anchoredPosition;
        stationProMaxWidth = stationProImg.GetComponent<RectTransform>().rect.width;
    }
    
    
    /// <summary>
    /// 站台更新
    /// </summary>
    /// <param name="delay"></param>
    public void stationUpdate(int delay)
    {
        refreshStationPro();
    }

    /// <summary>
    /// 刷新站台UI
    /// </summary>
    public void refreshStationUI()
    {
        initStationBoss();
        refreshStationPro();
    }

    /// <summary>
    /// 初始化boss
    /// </summary>
    public void initStationBoss()
    {
        var level = AdventureSystemUtils.curLevelId;
        var platformList = GLevelPlatformConfigEx.levelPlatformMap[level];
        
        var maxTime = DYBattleData.shareData().totalTrainTravelTime;
        var tmpTime = 0F;
        for (int i = 0; i < platformList.Count; i++)
        {
            var platformConfig = platformList[i];
            if (platformConfig.boss == 1)
            {
                var posX = stationStartPosVec.x + tmpTime / maxTime * stationProMaxWidth;
                var itemBoss = Instantiate(stationBossPrefab, stationBossParent.transform);
                var rectTransform = itemBoss.GetComponent<RectTransform>();
                rectTransform.anchoredPosition = new Vector3(posX, 10, 0);
                stationItemBossList.add(itemBoss);

                itemBoss.GetComponent<UguiItemBossIcon>().platformIndex = i;
            }
            tmpTime += platformConfig.traveltime + ConstantUtils.trainPrepareEnterStationTime + ConstantUtils.trainEnterStationTime;
        }

        refreshStationBoss();
    }

    /// <summary>
    /// 刷新站台Boss
    /// </summary>
    public void refreshStationBoss()
    {
        for (int i = 0; i < stationItemBossList.size(); i++)
        {
            var itemBoss = stationItemBossList[i];
            if (itemBoss.GetComponent<UguiItemBossIcon>().platformIndex <= DYBattleData.shareData().platformIndex)
            {
                itemBoss.SetActive(false);
            }
        }
    }
    
    /// <summary>
    /// 刷新站台进度
    /// </summary>
    public void refreshStationPro()
    {
        var travelTime = DYBattleData.shareData().trainTravelTime;
        var totalTravelTime = DYBattleData.shareData().totalTrainTravelTime;
        if (totalTravelTime == 0) {
            return;
        }
        
        var proVal = travelTime / totalTravelTime;
        stationProImg.fillAmount = proVal;
        stationFlagImg.GetComponent<RectTransform>().anchoredPosition =
            new Vector2(stationStartPosVec.x + proVal * stationProMaxWidth, 17F);
    }
    
    /// <summary>
    /// 站台数据销毁
    /// </summary>
    public void stationDestroyBattle()
    {
        for (int i = 0; i < stationItemBossList.size(); i++)
        {
            var itemBoss = stationItemBossList[i];
            Destroy(itemBoss);
        }
        stationItemBossList.clear();
    }
}
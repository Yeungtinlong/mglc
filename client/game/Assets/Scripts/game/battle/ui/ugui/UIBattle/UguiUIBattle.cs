using UnityEngine;
using UnityEngine.UI;

public partial class UguiUIBattle : MonoBehaviour
{
    // 统计按钮
    public Button statBtn;

    // 怪物
    public Button monsterBtn;

    // 加速
    public Toggle speedBtn;

    // 自动
    public Toggle autoBtn;

    // 暂停
    public Button pauseBtn;
    
    private void Start()
    {
        stationStart();

        newMonsterStart();

        skillStart();
        
        turretStart();
    }
    
    /// <summary>
    /// 帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void update(int delay)
    {
        stationUpdate(delay);
    }
    
    /// <summary>
    /// 统计
    /// </summary>
    public void onStatClick()
    {
        btnStateClick(false);
        DYBattleData.shareData().scene2UIAction?.Invoke(new Scene2UIParam()
        {
            type = Scene2UIType.showStat,
            posVec = statBtn.transform.position
        });
    }

    /// <summary>
    /// 怪物
    /// </summary>
    public void onMonsterClick()
    {
        btnStateClick(false);
        DYBattleData.shareData().scene2UIAction?.Invoke(new Scene2UIParam()
        {
            type = Scene2UIType.showMonster
        });
    }

    /// <summary>
    /// 加速
    /// </summary>
    public void onSpeedClick()
    {
        
    }

    /// <summary>
    /// 自动
    /// </summary>
    public void onAutoClick()
    {
        BattleManager.instance.scene2BattleAction?.Invoke(new Scene2BattleParam()
        {
            type = Scene2BattleType.skillAutoCast,
            isSkillAutoCast = autoBtn.isOn,
        });
    }

    /// <summary>
    /// 暂停
    /// </summary>
    public void onPauseClick()
    {
        // 暂停
        BattleManager.instance.scene2BattleAction?.Invoke(new Scene2BattleParam()
        {
            type = Scene2BattleType.pauseBattle
        });
    }
    
    /// <summary>
    /// 按钮状态是否可点击
    /// </summary>
    /// <param name="canClick"></param>
    public void btnStateClick(bool canClick)
    {
        uiCanClick(canClick);
    }

    /// <summary>
    /// 普通按钮
    /// </summary>
    /// <param name="obj"></param>
    /// <param name="canClick"></param>
    public void btnClick(Button obj, bool canClick)
    {
        CanvasGroup canvasGroup = obj.GetComponent<CanvasGroup>();
        if (canvasGroup == null)
            canvasGroup = obj.gameObject.AddComponent<CanvasGroup>();
        canvasGroup.blocksRaycasts = canClick;  // 阻止射线检测
    }
    
    /// <summary>
    /// 复选按钮
    /// </summary>
    /// <param name="obj"></param>
    /// <param name="canClick"></param>
    public void toggleBtnClick(Toggle obj, bool canClick)
    {
        CanvasGroup canvasGroup = obj.GetComponent<CanvasGroup>();
        if (canvasGroup == null)
            canvasGroup = obj.gameObject.AddComponent<CanvasGroup>();
        canvasGroup.blocksRaycasts = canClick;  // 阻止射线检测
    }
    
    /// <summary>
    /// UI是否可点击
    /// </summary>
    /// <param name="canClick"></param>
    public void uiCanClick(bool canClick)
    {
        CanvasGroup canvasGroup = GetComponent<CanvasGroup>();
        if (canvasGroup == null)
            canvasGroup = gameObject.AddComponent<CanvasGroup>();
        canvasGroup.blocksRaycasts = canClick;  // 阻止射线检测
    }
    
    /// <summary>
    /// 销毁战斗
    /// </summary>
    public void destoryBattle()
    {
        newMonsterDestroyBattle();
        skillDestroyBattle();
        turretDestroyBattle();
        stationDestroyBattle();
    }
}
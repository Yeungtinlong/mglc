using ShineEngine;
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

    // 底部对象
    public GameObject bottomObj;

    [Header("英雄大招立绘")] 
    [Tooltip("英雄大招立绘")] 
    public HeroDzLhUI heroDzLhUI;
    
    // 自动按钮是否初始化
    [HideInInspector] 
    public bool isAutoBtnInit;

    public void initStart()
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
        AudioUtils.playClickSound();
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
        BattleManager.instance.scene2BattleAction?.Invoke(new Scene2BattleParam()
        {
            type = Scene2BattleType.helperState,
            helperState = EnumSysBattleState.showMonster,
        });
    }

    /// <summary>
    /// 加速
    /// </summary>
    public void onSpeedClick()
    {
        AudioUtils.playClickSound();
        speedBtn.isOn = false;
        DYBattleData.shareData().scene2UIAction?.Invoke(new Scene2UIParam()
        {
            type = Scene2UIType.tips,
            msg = ConstantUtils.funcNoOpenTxt,
        });
    }

    /// <summary>
    /// 自动
    /// </summary>
    public void onAutoClick()
    {
        AudioUtils.playClickSound();
        if (!isAutoBtnInit)
        {
            return;
        }
        
        BattleManager.instance.scene2BattleAction?.Invoke(new Scene2BattleParam()
        {
            type = Scene2BattleType.skillAutoCast,
            isSkillAutoCast = autoBtn.isOn,
        });

        if (autoBtn.isOn)
        {
            TopTextInfoLogic.show(GLanguageConfig.getText("dazhaozidongkq"));
        }
        else
        {
            TopTextInfoLogic.show(GLanguageConfig.getText("dazhaozidonggb"));
        }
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
    /// 进入游戏
    /// </summary>
    public void enterGame()
    {
        uiCanClick(false);
    }

    public void initBattle()
    {
        initStart();
        
        uiCanClick(true);

        isAutoBtnInit = false;
        // 这样设置会触发onAutoClick方法执行
        autoBtn.isOn = false;
        isAutoBtnInit = true;
    }
    
    /// <summary>
    /// 三选一界面显示时
    /// </summary>
    public void showSelectCard()
    {
        btnClick(statBtn, false);
        toggleBtnClick(speedBtn, false);
        btnClick(monsterBtn, false);
        btnClick(pauseBtn, false);
        
        bottomObj.SetActive(false);
    }

    /// <summary>
    /// 三选一完成
    /// </summary>
    public void selectCardOver()
    {
        btnClick(statBtn, true);
        toggleBtnClick(speedBtn, true);
        btnClick(monsterBtn, true);
        btnClick(pauseBtn, true);
        bottomObj.SetActive(true);
    }

    /// <summary>
    /// 三选一显示战斗信息
    /// </summary>
    public void showViewBattleInfo()
    {
        btnClick(monsterBtn, true);
    }
    
    /// <summary>
    /// 三选一显示战斗信息完成
    /// </summary>
    public void viewBattleInfoOver()
    {
        btnClick(monsterBtn, false);
    }
    
    /// <summary>
    /// 显示或隐藏战斗UI 
    /// </summary>
    /// <param name="isShow"></param>
    public void showOrHideBattleUI(bool isShow)
    {
        gameObject.SetActive(isShow);    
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
        heroDzLhUI.heroDzLhDestoryBattle();
    }
}
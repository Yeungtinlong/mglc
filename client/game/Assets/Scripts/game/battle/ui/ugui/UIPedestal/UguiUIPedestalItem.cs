using ShineEngine;
using UnityEngine;
using UnityEngine.UI;

public class UguiUIPedestalItem : MonoBehaviour
{
    // 基座按钮
    public Button pedestalBtn;
    
    // 加成
    public GameObject upObj;
    
    // 新建
    public GameObject buildObj;
    
    public Image colorImg;

    [Header("建造")] 
    [Tooltip("取消建造")]
    public Button noBtn;
    [Tooltip("建造")]
    public Button yesBtn;
    [Tooltip("范围1")]
    public Image range1Img;
    [Tooltip("范围2")]
    public Image range2Img;
    [Tooltip("炮台图")]
    public Image turretImg;
    
    // id
    [HideInInspector]
    public int id;

    // 是否有加成
    [HideInInspector] 
    public bool hasUp;
    
    /// <summary>
    /// 基座点击事件
    /// </summary>
    public void onPedestalClick()
    {
        // 非处于选择炮台状态
        if (!BattleUIManager.instance.stateHelper.isSelectPedestal())
        {
            return;
        }

        AudioUtils.playClickSound();
        BattleUIManager.instance.uguiUIPedestal.startNewTurret(id);
        pedestalBtn.gameObject.SetActive(false);
    }

    /// <summary>
    /// 取消建造
    /// </summary>
    public void onNoClick()
    {
        AudioUtils.playClickSound();
        BattleUIManager.instance.uguiUIPedestal.cancelNewTurret();
    }

    /// <summary>
    /// 建造
    /// </summary>
    public void onYesClick()
    {
        AudioUtils.playClickSound();
        gameObject.SetActive(false);

        DYBattleData.shareData().selectPedestalId = id;
        BattleManager.instance.scene2BattleAction?.Invoke(new Scene2BattleParam()
        {
            type = Scene2BattleType.helperState,
            helperState = EnumSysBattleState.newTurret,
        });
        
        // 移除临时炮台对象
        BattleUIManager.instance.pedestalUIManager.removeTmpTurretObj(id);
    }
    
    /// <summary>
    /// 修改颜色
    /// </summary>
    /// <param name="alpha"></param>
    public void changeColor(float alpha)
    {
        Color newColor = colorImg.color;
        newColor.a = alpha;
        colorImg.color = newColor;
    }

    /// <summary>
    /// 初始化加成
    /// </summary>
    public void initUp()
    {
        hasUp = false;
        var level = DYBattleData.shareData().level;
        if (!GLevelPresetConfigEx.presetMap.tryGetValue(level, out var presetMap))
        {
            return;
        }
        
        if (!presetMap.tryGetValue(id, out var presetConfig))
        {
            return;
        }
        
        hasUp = true;
        upObj.GetComponent<UguiUIPestalItemUp>().initUI(presetConfig);
    }

    public void showUp()
    {
        changeColor(0F);
        upObj.SetActive(hasUp);
    }

    public void hideUp()
    {
        changeColor(0F);
        upObj.SetActive(false);
    }
    
    public void showBuild()
    {
        buildObj.SetActive(true);

        var addRange = 0F;
        var level = DYBattleData.shareData().level;
        if (GLevelPresetConfigEx.presetMap.tryGetValue(level, out var presetMap))
        {
            if (presetMap.tryGetValue(id, out var presetConfig))
            {
                if (presetConfig.buff.Length > 0 && presetConfig.buff[0] == 2)
                {
                    addRange = presetConfig.buff[2] / 100F;
                }
            }
        }
        
        var cardConfig = GCardConfig.getG(DYBattleData.shareData().cardData.selectCardId);
        var turretConfig = GTurretConfig.getG(cardConfig.turret);
        var tmpScale = turretConfig.range * ConstantUtils.rangeRate;
        range1Img.rectTransform.localScale = new Vector3(tmpScale, tmpScale, tmpScale);
        var range1Obj = range1Img.gameObject;
        range1Img.gameObject.SetActive(true);
        var color = range1Img.color;
        color.a = 1F;
        range1Img.color = color;
        
        BattleUIManager.instance.rangeScale(range1Obj);
        if (addRange > 0)
        {
            color.a = 0.5F;
            range1Img.color = color;
            var tmpScale1 = turretConfig.range * (1 + addRange) * ConstantUtils.rangeRate;
            range2Img.rectTransform.localScale = new Vector3(tmpScale1, tmpScale1, tmpScale1);
            var range2Obj = range2Img.gameObject;
            range2Obj.SetActive(true);
            BattleUIManager.instance.rangeScale(range2Obj);
        }
        else
        {
            range2Img.gameObject.SetActive(false);
        }
    }

    public void hideBuild()
    {
        buildObj.SetActive(false);    
    }
    
    /// <summary>
    /// 开始新建炮台
    /// </summary>
    public void startNewTurret(int id)
    {
        this.id = id;
        
        showBuild();
        pedestalBtn.gameObject.SetActive(false);
        turretImg.gameObject.SetActive(false);
        
        // 显示临时炮台
        var cardId = DYBattleData.shareData().cardData.selectCardId;
        BattleUIManager.instance.pedestalUIManager.createTmpTurretObj(id, cardId);
    }

    /// <summary>
    /// 取消新建炮台
    /// </summary>
    /// <param name="id"></param>
    public void cancelNewTurret(int id)
    {
        buildObj.SetActive(false);
        var isActive = DYBattleData.shareData().pedestalMap.tryGetValue(id, out var itemData) &&
                       itemData.turretType == 0;
        pedestalBtn.gameObject.SetActive(isActive);
        
        // 移除临时炮台对象
        BattleUIManager.instance.pedestalUIManager.removeTmpTurretObj(id);
    }
}
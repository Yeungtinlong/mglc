using ShineEngine;
using UnityEngine;
using UnityEngine.UI;

public class UIPedestalItem : MonoBehaviour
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
        BattleUIManager.instance.uguiUIPedestal.cancelNewTurret();

        if (!BattleUIManager.instance.stateHelper.isSelectPedestal())
        {
            return;
        }
        startNewTurret();
        pedestalBtn.gameObject.SetActive(false);
    }

    /// <summary>
    /// 取消建造
    /// </summary>
    public void onNoClick()
    {
        buildObj.SetActive(false);
        pedestalBtn.gameObject.SetActive(true);
    }

    /// <summary>
    /// 建造
    /// </summary>
    public void onYesClick()
    {
        gameObject.SetActive(false);

        DYBattleData.shareData().selectPedestalId = id;
        BattleManager.instance.scene2BattleAction?.Invoke(new Scene2BattleParam()
        {
            type = Scene2BattleType.helperState,
            helperState = EnumSysBattleState.newTurret,
        });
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
    }

    public void hideBuild()
    {
        buildObj.SetActive(false);    
    }
    
    /// <summary>
    /// 开始新建炮台
    /// </summary>
    public void startNewTurret()
    {
        showBuild();

        var cardConfig = GCardConfig.getG(DYBattleData.shareData().cardData.selectCardId);
        var modelConfig = GModelConfig.getG(GTurretConfig.getG(cardConfig.turret).model);
        AssetControl.loadVersionAsset(modelConfig.icon1, (isSuccess, errorInfo, obj) =>
        {
            Texture2D texture = (Texture2D)obj;
            Sprite sprite = Sprite.Create(texture, new Rect(0, 0, texture.width, texture.height), new Vector2(0.5f, 0.5f));
            turretImg.sprite = sprite;
        });
    }
}
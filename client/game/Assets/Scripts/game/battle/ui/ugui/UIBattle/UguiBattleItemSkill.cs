using ShineEngine;
using UnityEngine;
using UnityEngine.UI;

public class UguiBattleItemSkill : MonoBehaviour
{
    [Tooltip("头像")]
    public Image heroImg;
    
    [Tooltip("进度")]
    public Image proImg;

    [HideInInspector]
    public int heroId;
    
    /// <summary>
    /// 数据
    /// </summary>
    /// <param name="heroId"></param>
    public void setItemData(int heroId)
    {
        proImg.fillAmount = 0;

        this.heroId = heroId;
        var modelConfig = GModelConfig.getG(GHeroConfig.getG(heroId).model);
        AssetControl.loadVersionAsset(modelConfig.icon1, (isSuccess, errorInfo, obj) =>
        {
            if (!isSuccess || obj == null)
            {
                return;
            }
            Texture2D texture = (Texture2D)obj;
            Sprite sprite = Sprite.Create(texture, new Rect(0, 0, texture.width, texture.height), new Vector2(0.5f, 0.5f));
            heroImg.sprite = sprite;
        });
    }

    /// <summary>
    /// 刷新进度
    /// </summary>
    /// <param name="rageVal"></param>
    public void refreshPro(int rageVal)
    {
        proImg.fillAmount = rageVal / (float)GConstant.RageMax;
        if (rageVal >= GConstant.RageMax)
        {
                
        }
    }

    public void onClick()
    {
        var param = new Scene2BattleParam()
        {
            type = Scene2BattleType.heroCastSkill,
            heroId = heroId,
            isCanCastSkill = true,
            castSkillTips = "",
        };
        BattleManager.instance.scene2BattleAction?.Invoke(param);
        if (!string.IsNullOrEmpty(param.castSkillTips))
        {
            DYBattleData.shareData().scene2UIAction?.Invoke(new Scene2UIParam()
            {
                type = Scene2UIType.tips,
                msg = GLanguageConfig.getText(param.castSkillTips)
            });
        }
    }
}
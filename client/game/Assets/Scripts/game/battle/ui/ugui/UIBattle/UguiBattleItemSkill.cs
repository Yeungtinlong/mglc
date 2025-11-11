using ShineEngine;
using UnityEngine;
using UnityEngine.UI;

public class UguiBattleItemSkill : MonoBehaviour
{
    [Tooltip("头像")]
    public Image heroImg;
    
    [Tooltip("进度")]
    public Image proImg;

    [Tooltip("背景")]
    public Image bgImg;
    
    [Tooltip("特效")]
    public GameObject effectObjPos;

    // 特效对象
    [HideInInspector]
    public GameObject newEffectObj;
    
    [HideInInspector]
    public int heroId;
    
    /// <summary>
    /// 数据
    /// </summary>
    /// <param name="heroId"></param>
    public void setItemData(int heroId)
    {
        proImg.fillAmount = 0;
        bgImg.gameObject.SetActive(true);
        this.heroId = heroId;
        var modelConfig = GModelConfig.getG(GHeroConfig.getG(heroId).model);
        AssetControl.loadVersionAsset(modelConfig.icon, (isSuccess, errorInfo, obj) =>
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
            if (newEffectObj == null)
            {
                BattleUIManager.instance.loadPrefab(ConstantUtils.effectHeroSkill, prefabObj =>
                {
                    if (newEffectObj == null)
                    {
                        newEffectObj = Instantiate(prefabObj, effectObjPos.transform);
                        newEffectObj.transform.localScale = new Vector3(100, 100, 100);
                        var effectUI = newEffectObj.GetComponent<EffectUI>();
                        if (effectUI == null)
                        {
                            effectUI = newEffectObj.AddComponent<EffectUI>();
                        }
                        effectUI.init();
                        bgImg.gameObject.SetActive(false);
                        newEffectObj.SetActive(true);
                    }
                });    
            }
            else
            {
                bgImg.gameObject.SetActive(false);
                newEffectObj.SetActive(true);
            }
        }
        else if (newEffectObj != null)
        {
            bgImg.gameObject.SetActive(true);
            newEffectObj.SetActive(false);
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
        else
        {
            if (newEffectObj != null)
            {
                newEffectObj.SetActive(false);
                bgImg.gameObject.SetActive(true);
            }
        }
    }
}
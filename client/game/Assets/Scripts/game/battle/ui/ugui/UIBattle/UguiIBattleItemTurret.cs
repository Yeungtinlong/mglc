using ShineEngine;
using UnityEngine;
using UnityEngine.UI;

public class UguiIBattleItemTurret : MonoBehaviour
{
    [Tooltip("背景1")]
    public Image bg1Img;
    
    [Tooltip("背景1")]
    public Image bg2Img;
    
    [Tooltip("炮台图片")]
    public Image turretImg;
    
    [Tooltip("等级")]
    public TMPro.TextMeshProUGUI countLb;

    // 炮台Id
    [HideInInspector] 
    public int turretId;
    
    public void setItemData(int turretId, int count)
    {
        this.turretId = turretId;

        if (turretId > 0)
        {
            bg1Img.gameObject.SetActive(false);
            bg2Img.gameObject.SetActive(true);
            turretImg.gameObject.SetActive(true);
            var modelConfig = GModelConfig.getG(GTurretConfig.getG(turretId).model);
            AssetControl.loadVersionAsset(modelConfig.icon, (isSuccess, errorInfo, obj) =>
            {
                if (!isSuccess || obj == null)
                {
                    return;
                }
                Texture2D texture = (Texture2D)obj;
                Sprite sprite = Sprite.Create(texture, new Rect(0, 0, texture.width, texture.height), new Vector2(0.5f, 0.5f));
                turretImg.sprite = sprite;
            });
            
            var selectCount = 0;
            if (DYBattleData.shareData().cardData.turretItemMap.tryGetValue(turretId, out var itemData))
            {
                selectCount = itemData.selectCount;
            }
            countLb.gameObject.SetActive(selectCount > 0);
            countLb.text = selectCount.ToString();
        }
        else
        {
            bg1Img.gameObject.SetActive(true);
            bg2Img.gameObject.SetActive(false);
            turretImg.gameObject.SetActive(false);
            countLb.gameObject.SetActive(false);
        }
    }
}
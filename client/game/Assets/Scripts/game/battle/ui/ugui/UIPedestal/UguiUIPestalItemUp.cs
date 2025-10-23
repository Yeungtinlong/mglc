using TMPro;
using UnityEngine;
using UnityEngine.UI;

public class UguiUIPestalItemUp : MonoBehaviour
{
    // 加成类型
    public GameObject typeImg;
    
    // 描述
    public TextMeshProUGUI typeLb;

    public GameObject up1Img;
    public GameObject up2Img;
    public GameObject up3Img;

    public void initUI(GLevelPresetConfig presetConfig)
    {
        if (presetConfig.baseid == 0)
        {
            return;
        }
        
        // 加成描述
        var upType = presetConfig.buff[0];
        if (upType == 1) // 攻速
        {
            typeLb.text = ConstantUtils.speedTxt;
            typeImg.GetComponent<Image>().sprite = BattleUIManager.instance.speedImg.sprite;
        }
        else if (upType == 2) // 射程
        {
            typeLb.text = ConstantUtils.rangeTxt;
            typeImg.GetComponent<Image>().sprite = BattleUIManager.instance.rangeImg.sprite;
        }
        else if (upType == 3) // 伤害
        {
            typeLb.text = ConstantUtils.atkTxt;
            typeImg.GetComponent<Image>().sprite = BattleUIManager.instance.atkImg.sprite;
        }
        
        // 向上箭头
        var upCount = presetConfig.buff[1];
        up1Img.SetActive(upCount >= 1);
        up2Img.SetActive(upCount >= 2);
        up3Img.SetActive(upCount >= 3);
    }
}
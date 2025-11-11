using System;
using ShineEngine;
using UnityEngine;
using UnityEngine.UI;

public partial class UguiUIBattle : MonoBehaviour
{
    
    [Header("经验")]
    [Tooltip("经验")]
    public GameObject expObj;
    
    [Tooltip("等级经验进度条")]
    public Image proImg;
    
    [Tooltip("等级")]
    public TMPro.TextMeshProUGUI levelLb;
    
    /// <summary>
    /// 刷新经验数据
    /// </summary>
    public void refreshExp()
    {
        var expData = DYBattleData.shareData().expData;

        if (expData.isMaxLevel)
        {
            levelLb.text = GLanguageConfig.getText("yimanji");
            proImg.fillAmount = 1;
        }
        else
        {
            var levelUpConfig = GLevelUpConfig.getG(expData.level);
            proImg.fillAmount = expData.exp / (float)levelUpConfig.exp;
            levelLb.text = expData.level.ToString();
        }
    } 
}
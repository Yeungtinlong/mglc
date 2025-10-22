using UnityEngine;
using UnityEngine.UI;

public partial class UguiUIBattle : MonoBehaviour
{
    [Header("怪物")]
    [Tooltip("怪物进度")]
    public Image monsterProImg;
    
    [Tooltip("怪物数量")]
    public TMPro.TextMeshProUGUI monsterNumLb;
    
    /// <summary>
    /// 刷新怪物数量进度
    /// </summary>
    public void refreshMonsterNumPro()
    {
        var monsterNum = DYBattleData.shareData().monsterNum;
        var maxMonsterNum = DYBattleData.shareData().maxMonsterNum;
        monsterProImg.fillAmount = monsterNum / (float)maxMonsterNum;
        monsterNumLb.text = $"{monsterNum}/{maxMonsterNum}";
        
        if (monsterNum >= AdventureSystemUtils.getWarnMonsterNum())
        {
            DYBattleData.shareData().scene2UIAction?.Invoke(new Scene2UIParam()
            {
                type = Scene2UIType.showRedBg,
            });
        }
        else
        {
            DYBattleData.shareData().scene2UIAction?.Invoke(new Scene2UIParam()
            {
                type = Scene2UIType.hideRedBg,
            });
        }
    }
}
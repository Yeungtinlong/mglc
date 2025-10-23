using UnityEngine;

public partial class UguiUIBattle : MonoBehaviour
{
    [Header("资源")]
    [Tooltip("灵魂球")]
    public TMPro.TextMeshProUGUI resSoulNumLb;
    
    [Tooltip("免广告券")]
    public TMPro.TextMeshProUGUI adNumLb;
    
    /// <summary>
    /// 刷新经验数据
    /// </summary>
    public void refreshRes()
    {
        resSoulNumLb.text = DYBattleData.shareData().soulBallNum.ToString();
        adNumLb.text = ResSystemUtils.getResCount(EnumResType.adTicket).ToString();
    } 
}
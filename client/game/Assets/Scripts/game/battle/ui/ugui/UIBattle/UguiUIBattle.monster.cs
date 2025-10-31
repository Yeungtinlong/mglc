using UnityEngine;
using UnityEngine.UI;

public partial class UguiUIBattle : MonoBehaviour
{
    [Header("怪物")]
    [Tooltip("怪物进度")]
    public Image monsterProImg;
    
    [Tooltip("怪物数量")]
    public TMPro.TextMeshProUGUI monsterNumLb;

    [Tooltip("怪物人")]
    public Image monsterRenImg;
    
    // 怪物小人动画
    [HideInInspector]
    private Animator _monsterRenAni;
    
    /// <summary>
    /// 刷新怪物数量进度
    /// </summary>
    public void refreshMonsterNumPro()
    {
        if (_monsterRenAni == null)
        {
            _monsterRenAni = monsterRenImg.GetComponent<Animator>();
        }
        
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
            
            // 检查当前是否已经是 ren_hl 状态，避免重复播放
            if (!_monsterRenAni.GetCurrentAnimatorStateInfo(0).IsName("ren_hl"))
            {
                _monsterRenAni.Play("ren_hl");
            }
        }
        else
        {
            DYBattleData.shareData().scene2UIAction?.Invoke(new Scene2UIParam()
            {
                type = Scene2UIType.hideRedBg,
            });
            
            // 检查当前是否已经是 ren_idle 状态，避免重复播放
            if (!_monsterRenAni.GetCurrentAnimatorStateInfo(0).IsName("ren_idle"))
            {
                _monsterRenAni.Play("ren_idle");
            }
        }
    }
}
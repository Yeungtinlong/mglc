using System;
using UnityEngine;
using Random = UnityEngine.Random;

/// <summary>
/// 炮塔基座
/// </summary>
public class PedestalUI : MonoBehaviour
{
    // 基座Id
    [Tooltip("基座Id")]
    public int id;

    // 基座类型
    [Tooltip("炮台类型")]
    public int turretType;

    // 开火点
    [Tooltip("开火点")]
    public Transform[] firePosArr;

    // 动画
    private Animator _ani;

    private void Awake()
    {
        GetComponent<SpriteRenderer>().enabled = false;
    }

    private void OnMouseDown()
    {
        if (DYBattleData.shareData().pedestalMap.tryGetValue(id, out var pedestalItemData) && 
            pedestalItemData.turretType > 0)
        {
            DYBattleData.shareData().updateScene2UIType(new Scene2UIParam()
            {
                type = Scene2UIType.tips,
                msg = "这是炮台详情界面"
            });
            return;
        }
        
        // 创建一个炮台
        // BattleUIManager.instance.pedestalUIManager.createTurretObj(new CreateTurretParam()
        // {
        //     id = id,
        //     turretType = randomTurrentType(),
        // });
        
        // 销毁基座
        // Destroy(gameObject);
    }

    // 随机一个炮台
    public int randomTurrentType()
    {
        var typeArr = new [] {TurretType.kbjqr};
        return typeArr[Random.Range(0, typeArr.Length)];
    }
    
    /// <summary>
    /// 播放单位技能动画
    /// </summary>
    public void playUnitSkillAni()
    {
        checkAni();
        _ani.Play("atk_down");
    }
    
    /// <summary>
    /// 播放休闲状态
    /// </summary>
    public void playIdleAni()
    {
        checkAni();
        _ani.Play("idle_down");
    }

    /// <summary>
    /// 攻击动画播放结束
    /// </summary>
    public void onAniOverEvent()
    {
        playIdleAni();
    }
    
    /// <summary>
    /// 检查动画
    /// </summary>
    public void checkAni()
    {
        if (_ani == null)
        {
            _ani = GetComponent<Animator>();
        }
    }
}

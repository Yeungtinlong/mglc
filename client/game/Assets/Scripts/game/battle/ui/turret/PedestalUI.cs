using System;
using ShineEngine;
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

    // 基座位置
    [Tooltip("基座位置")]
    public Transform pedestalPosObj;

    [Tooltip("是否翻转")]
    public bool isFlipX;
    
    // 炮台显示位置
    [HideInInspector] 
    public Vector2 turretPos;
    
    // 动画
    private Animator _ani;

    // 检查动画时间
    [HideInInspector]
    public float checkAniTime;
    [HideInInspector]
    public float maxCheckAniTime = 0.5F;
    
    private void Awake()
    {
        // GetComponent<SpriteRenderer>().enabled = false;
    }

    private void OnMouseDown()
    {
        if (!BattleUIManager.instance.stateHelper.isBattle())
        {
            return;
        }
        
        if (DYBattleData.shareData().pedestalMap.tryGetValue(id, out var pedestalItemData) && 
            pedestalItemData.turretType > 0)
        {
            DYBattleData.shareData().isTurretInfoClick = true;
            
            BattleUIManager.instance.showTurretRange(pedestalItemData.unitSerialId, pedestalItemData.turretType, pedestalItemData.pos);
            BattleUIManager.instance.uguiUITurretInfo.showInfo(pedestalItemData.turretType, pedestalItemData.pos);
        }
    }
    
    /// <summary>
    /// 播放单位技能动画
    /// </summary>
    public void playUnitSkillAni()
    {
        checkAni();
        if (isFlipX)
        {
            _ani.Play("atk_down_flipx");
        }
        else
        {
            _ani.Play("atk_down");
        }
    }
    
    /// <summary>
    /// 播放休闲状态
    /// </summary>
    public void playIdleAni()
    {
        checkAni();
        if (isFlipX)
        {
            _ani.Play("idle_flipx");
        }
        else
        {
            _ani.Play("idle");    
        }
    }

    /// <summary>
    /// 播放休闲状态
    /// </summary>
    public void playIdleRedAni()
    {
        checkAni();
        if (isFlipX)
        {
            _ani.Play("idle_red_flipx");
        }
        else
        {
            _ani.Play("idle_red");    
        }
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
            _ani = GetComponentInChildren<Animator>();
        }
    }

    public void Update()
    {
        if (_ani == null)
        {
            return;
        }

        if (checkAniTime > 0)
        {
            checkAniTime -= Time.deltaTime;
        }

        if (checkAniTime <= 0)
        {
            checkAniTime = maxCheckAniTime;
            checkBxAni();
        }
    }
    
    /// <summary>
    /// 检查笔仙(思密达修士)动画
    /// </summary>
    public void checkBxAni()
    {
        if (turretType == TurretType.bx && 
            DYBattleData.shareData().pedestalMap.tryGetValue(id, out var pedestalItemData) &&
            pedestalItemData.unitSerialId > 0)
        {
            var unit = BattleManager.instance.heroUnitManager.getUnitBySerialId(pedestalItemData.unitSerialId);
            if (unit != null)
            {
                var rotateEmiter = unit.skillObjList[0].emiter as RotateEmiter;
                if (rotateEmiter.isRotating())
                {
                    if (_ani.GetCurrentAnimatorStateInfo(0).IsName("idle") ||
                        _ani.GetCurrentAnimatorStateInfo(0).IsName("idle_flipx"))
                    {
                        playUnitSkillAni();    
                    }
                }
                else
                {
                    if ((_ani.GetCurrentAnimatorStateInfo(0).IsName("idle") ||
                        _ani.GetCurrentAnimatorStateInfo(0).IsName("idle_flipx")) && 
                        pedestalItemData.bxHeadObj != null && pedestalItemData.bxHeadObj.activeSelf)
                    {
                        BattleUIManager.instance.pedestalUIManager.bxHeadHide(null, pedestalItemData);
                    }
                }
            }
        }
    }
}

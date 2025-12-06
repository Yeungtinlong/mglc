using ShineEngine;
using UnityEngine;

/// <summary>
/// 炮塔基座
/// </summary>
public partial class PedestalUI : MonoBehaviour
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
    
    private void OnMouseDown01()
    {
        onClick();
    }
    
    public void onClick()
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

        if (TurretType.isKbjqr(turretType))
        {
            playKbjqrAtkAni();
        }
        else
        {
            playAtkAni(); 
        }
    }

    /// <summary>
    /// 恐怖机器人攻击动画
    /// </summary>
    public void playKbjqrAtkAni()
    {
        // 恐怖机器人有狂暴状态
        if (DYBattleData.shareData().pedestalMap.tryGetValue(id, out var pedestalItemData) && 
            pedestalItemData.unitSerialId > 0)
        {
            var unit = BattleManager.instance.heroUnitManager.getUnitBySerialId(pedestalItemData.unitSerialId);
            if (unit != null && unit.isTurretKbjqr && unit.kbjqrUnitData != null &&
                unit.kbjqrUnitData.kbSkillObjList != null)
            {
                if (isFlipX)
                {
                    _ani.Play("atk_down_kb_flipx");
                }
                else
                {
                    _ani.Play("atk_down_kb");
                }
                return;
            }
        }
        playAtkAni();
    }

    /// <summary>
    /// 播放攻击动画
    /// </summary>
    public void playAtkAni()
    {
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
        checkClick();
        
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

    public void checkClick()
    {
        // 检测触摸
        if (Input.touchCount > 0)
        {
            Touch touch = Input.GetTouch(0);
            if (touch.phase == TouchPhase.Began)
            {
                Vector3 screenPos = touch.position;
                screenPos.z = Camera.main.WorldToScreenPoint(transform.position).z;
                Vector3 worldPos = Camera.main.ScreenToWorldPoint(screenPos);
                Vector2 pos2D = new Vector2(worldPos.x, worldPos.y);
                
                Collider2D hitCollider = Physics2D.OverlapPoint(pos2D, LayerMask.GetMask("Unit"));
                
                Ctrl.log("测试--触摸位置:", touch.position, GetComponent<BoxCollider2D>());
                Ctrl.log("测试--对象Layer:", LayerMask.LayerToName(gameObject.layer));
                
                if (hitCollider != null)
                {
                    Ctrl.log("测试--碰撞体Layer:", LayerMask.LayerToName(hitCollider.gameObject.layer));
                }
                
                if (hitCollider != null && hitCollider.gameObject == gameObject)
                {
                    onClick();
                }
            }
        }
        
        // PC/编辑器下也支持鼠标点击（方便调试）
#if UNITY_EDITOR || UNITY_STANDALONE
        if (Input.GetMouseButtonDown(0))
        {
            // 使用对象自身的Z值
            Vector3 screenPos = Input.mousePosition;
            screenPos.z = Camera.main.WorldToScreenPoint(transform.position).z;
            Vector3 worldPos = Camera.main.ScreenToWorldPoint(screenPos);
            Vector2 pos2D = new Vector2(worldPos.x, worldPos.y);
            
            Collider2D hitCollider = Physics2D.OverlapPoint(pos2D);
            
            if (hitCollider != null && hitCollider.gameObject == gameObject)
            {
                onClick();
            }
            else
            {
                // 备用：射线检测
                Ray ray = Camera.main.ScreenPointToRay(Input.mousePosition);
                RaycastHit2D hit = Physics2D.GetRayIntersection(ray, Mathf.Infinity);
                
                if (hit.collider != null && hit.collider.gameObject == gameObject)
                {
                    onClick();
                }
            }
        }
#endif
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

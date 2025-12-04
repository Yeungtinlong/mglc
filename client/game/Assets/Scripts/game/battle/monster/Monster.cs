using ShineEngine;
using UnityEngine;

public partial class Monster : MonoBehaviour
{
    // 单位Id
    [HideInInspector]
    public int unitId;
    
    // 单位唯一标识
    [HideInInspector]
    public int unitSerialId;

    // 预生成怪位置点Id
    [HideInInspector] 
    public int preMonsterPosId;
    
    [HideInInspector] 
    public Transform hpOffsetTransform;
    
    private SpriteRenderer _spriteRenderer;

    // 动画
    private Animator _animator;
    
    // 动画过渡设置
    [Header("动画设置")]
    [SerializeField] private float _transitionDuration = 0.2f; // 过渡时间
    [SerializeField] private bool _useSmoothTransition = true; // 是否使用平滑过渡
    
    // 血条
    private HpBar _hpBar;
    public HpBar hpBar
    {
        get => _hpBar;
        set => _hpBar = value;
    }

    // 偏移
    private float _offsetY;
    public float offsetY  {
        get => _offsetY;
        set => _offsetY = value;
    }
    
    // 朝向
    private PathPosDir _dir = PathPosDir.NONE;
    public PathPosDir dir
    {
        get => _dir;
        set => _dir = value;
    }
    
    // 惊吓气泡
    private RageTextUI _rageTextUIComp;
    public RageTextUI rageTextUIComp
    {
        get => _rageTextUIComp;
        set => _rageTextUIComp = value;
    }

    // 是否惊吓 0未惊吓 1惊吓中 2已惊吓
    public int rageState = 0;

    // 等待排队状态标识
    private bool waitTrainFlag;

    private Color _initColor;
    private static Color _atkColor;

    private float _atkTime;
    private float _maxAtkTime = 0.3F;

    [HideInInspector]
    public bool isBoss;
    
    void Start()
    {
        // 显示怪物显示层级
        _spriteRenderer = GetComponent<SpriteRenderer>();
        _animator = GetComponent<Animator>();
        _initColor = _spriteRenderer.color;
        ColorUtility.TryParseHtmlString("#FF2F21", out _atkColor);
    }

    public void initMonsterData()
    {
        hpOffsetTransform = transform.Find("hpOffsetObj");
    }

    void Update()
    {
        updatePos();

        if (_atkTime > 0)
        {
            _atkTime -= Time.deltaTime;
            if (_atkTime <= 0)
            {
                _spriteRenderer.color = _initColor;
            }
        }
    }

    /// <summary>
    /// 更新怪物位置
    /// </summary>
    public void updatePos()
    {
        if (unitSerialId < 0) return;

        var baseUnit = BattleManager.instance.getMonsterUnitBySerialId(unitSerialId);
        if (baseUnit == null)
        {
            return;
        }

        // 在站台上
        if ((!baseUnit.isCanMove && preMonsterPosId > 0) || BattleManager.instance.isStartStationView() || BattleManager.instance.isMain())
        {
            var posObj = BattleUIManager.instance.trainUIManager.idObjMap[preMonsterPosId];
            if (posObj != null)
            {
                var tmpDir = posObj.GetComponent<MonsterSpawnPosUI>().dir;
                playIdleAni(tmpDir);
                var tmpPos = posObj.transform.position;
                transform.position = new Vector3(tmpPos.x, tmpPos.y + offsetY);
                return;
            }
        }
        
        if (baseUnit.monsterData.isWaitEnterTrain)
        {
            waitTrainFlag = true;
            playIdleAni();
            return;
        }

        if (waitTrainFlag && !baseUnit.monsterData.isWaitEnterTrain)
        {
            waitTrainFlag = false;
            _dir = PathPosDir.NONE;
        }
        
        if (DYBattleData.shareData().posMap.TryGetValue(unitSerialId, out var posData))
        {
            var x = posData.pos.x;
            var y = posData.pos.y;
            
            var tmpPos = new Vector2(x, y + offsetY);
            transform.position = tmpPos;
            
            // 血条位置
            if (hpBar != null)
            {
                hpBar.updatePos(new Vector2(hpOffsetTransform.position.x, hpOffsetTransform.position.y));
            }

            if (posData.isRage && rageState == 0)
            {
                rageState = 1;
                playRageAni(posData);
            }
            else
            {
                if (rageState == 0)
                {
                    changeDir(posData.dir);   
                }
                else if (rageState == 1)
                {
                }
                else if (rageState == 2)
                {
                    changeRunDir(posData.dir);    
                }
            }
        }
    }

    /// <summary>
    /// 改变方向
    /// </summary>
    /// <param name="dir"></param>
    public void changeDir(PathPosDir dir)
    {
        if (_dir == dir) {
            return;
        }
        
        int targetAnimation = GetTargetAnimation(_dir, dir);
        
        if (_useSmoothTransition && _animator != null)
        {
            // 使用 CrossFade 进行平滑过渡
            _animator.CrossFade(targetAnimation, 0F);
        }
        else
        {
            // 直接设置动画
            _animator.SetInteger(ConstantUtils.walk, targetAnimation);
        }
        
        _dir = dir;
    }
    
    /// <summary>
    /// 获取目标动画
    /// </summary>
    private int GetTargetAnimation(PathPosDir fromDir, PathPosDir toDir)
    {
        if (toDir == PathPosDir.UP)
        {
            return ConstantUtils.walkUp;
        }
        
        if (toDir == PathPosDir.DOWN)
        {
            return ConstantUtils.walkDown;
        }
        
        if (toDir == PathPosDir.LEFT)
        {
            return ConstantUtils.walkLeft;
        }

        if (toDir == PathPosDir.LEFT_UP)
        {
            return ConstantUtils.walkLeftUp;    
        }
        
        if (toDir == PathPosDir.LEFT_DOWN)
        {
            return ConstantUtils.walkLeftDown;
        }
        
        if (toDir == PathPosDir.RIGHT)
        {
            return ConstantUtils.walkRight;
        }
        
        if (toDir == PathPosDir.RIGHT_UP)
        {
            return ConstantUtils.walkRightUp;
        }
        
        if (toDir == PathPosDir.RIGHT_DOWN)
        {
            return ConstantUtils.walkRightDown;
        }
        return ConstantUtils.walkLeft;
    }

    /// <summary>
    /// 休闲动画
    /// </summary>
    public void playIdleAni(PathPosDir dir = PathPosDir.NONE)
    {
        int targetAnimation = ConstantUtils.idleRight;
        if (dir == PathPosDir.LEFT)
        {
            targetAnimation = ConstantUtils.idleLeft;
        }
        else if (_dir == PathPosDir.LEFT)
        {
            targetAnimation = ConstantUtils.idleLeft;
        }
        _animator.CrossFade(targetAnimation, 0F);
    }

    /// <summary>
    /// 被攻击
    /// </summary>
    public void beAtk()
    {
        if (_atkColor != null)
        {
            _spriteRenderer.color = _atkColor;
            _atkTime = _maxAtkTime;
        }
    }
    
    /// <summary>
    /// 重置数据
    /// </summary>
    public void resetData()
    {
        _dir = PathPosDir.NONE;
        rageState = 0;
        _ragePosData = null;
        waitTrainFlag = false;
        if (_spriteRenderer != null)
        {
            _spriteRenderer.flipX = false;    
        }
    }
}

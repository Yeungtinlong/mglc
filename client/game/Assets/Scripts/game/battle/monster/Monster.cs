using UnityEngine;

public class Monster : MonoBehaviour
{
    // 单位Id
    [HideInInspector]
    public int unitId;
    
    // 单位唯一标识
    [HideInInspector]
    public int unitSerialId;

    private SpriteRenderer _spriteRenderer;

    // 动画
    private Animator _animator;
    
    // 朝向
    private PathPosDir _dir = PathPosDir.NONE;
    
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
    
    void Start()
    {
        // 显示怪物显示层级
        _spriteRenderer = GetComponent<SpriteRenderer>();
        _animator = GetComponent<Animator>();
    }
    
    void Update()
    {
        updatePos();
    }

    /// <summary>
    /// 更新怪物位置
    /// </summary>
    public void updatePos()
    {
        if (unitSerialId < 0) return;
        
        if (DYBattleData.shareData().posMap.TryGetValue(unitSerialId, out var posData))
        {
            var x = posData.pos.x;
            var y = posData.pos.y;
            
            var tmpPos = new Vector2(x, y + offsetY);
            transform.position = tmpPos;
            
            // 血条位置
            if (hpBar != null)
            {
                hpBar.updatePos(new Vector2(tmpPos.x, tmpPos.y + offsetY * 1.15F));
            }
            
            changeDir(posData.dir);
        }
    }

    /// <summary>
    /// 改变方向
    /// </summary>
    /// <param name="dir"></param>
    public void changeDir(PathPosDir dir)
    {
        if (dir != _dir)
        {
            if (_dir == PathPosDir.NONE && dir == PathPosDir.DOWN)
            {
                _animator.SetInteger("walk", MonsterWalkAniParamVal.any_down);
                _spriteRenderer.flipX = false;
            }
            else if (_dir == PathPosDir.NONE && dir == PathPosDir.UP)
            {
                _animator.SetInteger("walk", MonsterWalkAniParamVal.any_up);    
                _spriteRenderer.flipX = false;
            }
            else if (_dir == PathPosDir.NONE && dir == PathPosDir.LEFT)
            {
                _animator.SetInteger("walk", MonsterWalkAniParamVal.any_right);    
                _spriteRenderer.flipX = true;
            }
            else if (_dir == PathPosDir.NONE && dir == PathPosDir.RIGHT)
            {
                _animator.SetInteger("walk", MonsterWalkAniParamVal.any_right);    
                _spriteRenderer.flipX = false;
            }
            else if (_dir == PathPosDir.DOWN && dir == PathPosDir.RIGHT)
            {
                _animator.SetInteger("walk", MonsterWalkAniParamVal.down_right);    
                _spriteRenderer.flipX = false;
            }
            else if (_dir == PathPosDir.DOWN && dir == PathPosDir.LEFT)
            {
                _animator.SetInteger("walk", MonsterWalkAniParamVal.down_right);
                _spriteRenderer.flipX = true;
            }
            else if (_dir == PathPosDir.RIGHT && dir == PathPosDir.DOWN)
            {
                _animator.SetInteger("walk", MonsterWalkAniParamVal.right_down);
                _spriteRenderer.flipX = false;
            }
            else if (_dir == PathPosDir.LEFT && dir == PathPosDir.UP)
            {
                _animator.SetInteger("walk", MonsterWalkAniParamVal.right_up);
                _spriteRenderer.flipX = false;
            }
            else if (_dir == PathPosDir.UP && dir == PathPosDir.RIGHT)
            {
                _animator.SetInteger("walk", MonsterWalkAniParamVal.up_right);
                _spriteRenderer.flipX = false;
            }
            else if (_dir == PathPosDir.UP && dir == PathPosDir.LEFT)
            {
                _animator.SetInteger("walk", MonsterWalkAniParamVal.up_right);
                _spriteRenderer.flipX = true;
            }
            _dir = dir;
        }
    }
}

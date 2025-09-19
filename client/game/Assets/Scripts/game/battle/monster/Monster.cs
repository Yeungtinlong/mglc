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
            _dir = dir;

            if (_dir == PathPosDir.LEFT)
            {
                _spriteRenderer.flipX = true;
            }
            else
            {
                _spriteRenderer.flipX = false;
            }
        }
    }
}

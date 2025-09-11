using System;
using TMPro;
using UnityEngine;

/// <summary>
/// 伤害瓢字
/// </summary>
public class PopupText : MonoBehaviour
{
    private TextMeshPro _textMesh;
    private Color _color;
    
    [Header("向上移动")]
    [Tooltip("向上移动方向")] 
    public Vector3 moveUpVec3 = new Vector3(0, 1, 0);
    [Tooltip("向上移动速度")]
    public float moveUpSpeed = 1F;

    // 最大消失时间
    private const float _disappearTimeMax = 0.2F;
    private float _curDisappearTime;

    // 记录初始移动方向
    private Vector3 _initUpVec3;
    private void Awake()
    {
        _textMesh = GetComponent<TextMeshPro>();
        _color = _textMesh.color;
        _initUpVec3 = moveUpVec3;
    }

    /// <summary>
    /// 重置数据
    /// </summary>
    public void resetData(int damageVal)
    {
        _curDisappearTime = _disappearTimeMax;
        _color.a = 1F;
        moveUpVec3 = _initUpVec3;
        
        _textMesh.text = damageVal.ToString();
    }
    
    private void Update()
    {
        transform.position += moveUpVec3 * Time.deltaTime; 
        moveUpVec3 += moveUpVec3 * Time.deltaTime * moveUpSpeed;
        
        _curDisappearTime -= Time.deltaTime;
        if (_curDisappearTime <= 0)
        {
            _color.a -= 5F * Time.deltaTime;
            _textMesh.color = _color;
            
            if (_color.a < 0)
            {
                BattleObjectPool.instance.backToPool(gameObject);
            }
        }
    }
}
using TMPro;
using UnityEngine;

/// <summary>
/// 伤害瓢字
/// </summary>
public class PopupText : MonoBehaviour
{
    private TextMeshPro _textMesh;

    // 目标位置
    private Vector2 targetPos;
    
    // 是否开始移动
    private bool isMoving = false;

    public bool isStay = false;
    public float stayTime;
    
    void Start()
    {
        _textMesh = GetComponent<TextMeshPro>();
    }

    void Update()
    {
        if (!BattleManager.instance.isBattle())
        {
            return;
        }

        if (isStay)
        {
            stayTime -= Time.deltaTime;
            if (stayTime <= 0)
            {
                BattleUIManager.instance.backPopupTextObj(gameObject);
            }
        }
        
        if (isMoving)
        {
            // 向目标位置移动
            transform.position = Vector2.MoveTowards(transform.position, targetPos, GConstant.HitTextSpeed * Time.deltaTime);
            
            // 检查是否到达目标位置
            if (Vector2.Distance(transform.position, targetPos) < 0.01f)
            {
                isMoving = false;
                isStay = true;
                stayTime = GConstant.HitTextTime;
            }
        }
    }

    /// <summary>
    /// 开始飘字效果
    /// </summary>
    public void startFloating(Vector2 startPos, int val)
    {
        transform.position = startPos;
        if (_textMesh == null)
        {
            _textMesh = GetComponent<TextMeshPro>();
        }
        _textMesh.text = val.ToString();
        
        // 在以startPos为圆心，radius为半径的范围内随机选择一个目标点
        Vector2 randomDirection = Random.insideUnitCircle.normalized;
        var radius = GConstant.HitTextRange;
        float randomDistance = Random.Range(radius / 2, radius);
        targetPos = startPos + randomDirection * randomDistance;
        
        // 开始移动
        isMoving = true;
        
        isStay = false;
        stayTime = 0F;
    }
}
using UnityEngine;

public class RangeUITest : MonoBehaviour
{
    [Header("范围设置")]
    public float attackRange = 2f;
    public Color rangeColor = Color.red;
    
    private void OnDrawGizmosSelected()
    {
        // 绘制攻击范围圆
        Gizmos.color = rangeColor;
        Gizmos.DrawWireSphere(transform.position, attackRange);
        
        // 可选：绘制填充圆
        Gizmos.color = new Color(rangeColor.r, rangeColor.g, rangeColor.b, 0.1f);
        Gizmos.DrawSphere(transform.position, attackRange);
    }
}
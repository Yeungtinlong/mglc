using UnityEngine;

public class UguiBattleItemSoul : MonoBehaviour
{
    [Tooltip("灵魂球数")] 
    public TMPro.TextMeshProUGUI numLb;
    
    // 动画参数
    private float stayDuration = 0.5f;  // 停留时间
    private float fadeDuration = 1.0f;  // 消失动画持续时间
    private float moveDistance = 1f;   // 向上移动距离
    
    private RectTransform rectTransform;
    private CanvasGroup canvasGroup;
    private float startTime;
    private bool isAnimating = false;
    private Vector3 startPosition;

    void Awake()
    {
        rectTransform = GetComponent<RectTransform>();
        // 添加 CanvasGroup 组件用于控制透明度
        canvasGroup = GetComponent<CanvasGroup>();
        if (canvasGroup == null)
        {
            canvasGroup = gameObject.AddComponent<CanvasGroup>();
        }
    }

    public void show(Vector2 pos, int soulNum)
    {
        transform.gameObject.SetActive(true);
        numLb.text = "+" + soulNum;
        
        // 设置初始位置
        rectTransform.position = pos;
        startPosition = pos;
        
        // 重置透明度
        canvasGroup.alpha = 1.0f;
        
        // 开始动画计时
        startTime = Time.time;
        isAnimating = true;
    }
    
    void Update()
    {
        if (!isAnimating) return;
        
        float elapsedTime = Time.time - startTime;
        
        if (elapsedTime <= stayDuration)
        {
            // 停留阶段：位置和透明度保持不变
            return;
        }
        else if (elapsedTime <= stayDuration + fadeDuration)
        {
            // 消失阶段：向上移动并逐渐透明
            float progress = (elapsedTime - stayDuration) / fadeDuration;
            
            // 向上移动（使用 rectTransform.position）
            Vector3 currentPosition = startPosition;
            currentPosition.y += moveDistance * progress;
            rectTransform.position = currentPosition;
            
            // 逐渐透明
            canvasGroup.alpha = 1.0f - progress;
        }
        else
        {
            // 动画结束
            isAnimating = false;
            gameObject.SetActive(false);
        }
    }
    
}
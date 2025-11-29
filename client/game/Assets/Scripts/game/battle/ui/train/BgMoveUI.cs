using UnityEngine;

public class BgMoveUI : MonoBehaviour
{
    [Tooltip("第一张背景图")]
    public GameObject bgImgObj1;
    [Tooltip("第二张背景图")]
    public GameObject bgImgObj2;
    [Tooltip("第三张背景图")]
    public GameObject bgImgObj3;
        
    // 背景图的高度
    private float bgHeight;

    // 初始X坐标
    private float initPosX;
    
    // 最大DeltaTime值，防止跳帧时移动距离过大
    private const float MAX_DELTA_TIME = 0.05f; // 限制在50ms内
    
    // 是否可移动
    private bool _canMove = false;
    public bool canMove
    {
        get => _canMove;
        set => _canMove = value;
    }

    void Start()
    {
        canMove = false;
        BattleUIManager.instance.bgMoveUIComp = this;
        
        if (bgImgObj1 != null && bgImgObj2 != null && bgImgObj3 != null)
        {
            // 获取背景图的高度（假设所有背景图大小相同）
            SpriteRenderer bgRenderer = bgImgObj1.GetComponent<SpriteRenderer>();
            if (bgRenderer != null)
            {
                bgHeight = bgRenderer.bounds.size.y;
            }
            initPosX = bgImgObj1.transform.position.x;
        }
    }

    void Update()
    {
        if (!canMove ||
            BattleUIManager.instance.stateHelper == null ||
            !BattleUIManager.instance.stateHelper.isBattle())
        {
            return;
        }

        float deltaTime = Mathf.Min(Time.deltaTime, MAX_DELTA_TIME);
        
        if (bgImgObj1 != null && bgImgObj2 != null && bgImgObj3 != null)
        {
            // 移动背景图
            Vector3 moveVector = Vector3.down * GConstant.DrivingSpeed * deltaTime;
            bgImgObj1.transform.position += moveVector;
            bgImgObj2.transform.position += moveVector;
            bgImgObj3.transform.position += moveVector;
            
            // 检查并重置位置
            CheckAndResetPosition(bgImgObj1);
            CheckAndResetPosition(bgImgObj2);
            CheckAndResetPosition(bgImgObj3);
        }
    }
    
    // 检查背景图是否需要重置位置
    private void CheckAndResetPosition(GameObject bg)
    {
        // 当背景图的顶部位置低于0时（完全移出视野），将其移动到最上方
        if (bg.transform.position.y <= -bgHeight - 1F)
        {
            // 找到当前最高的背景图位置
            float highestY = Mathf.Max(
                bgImgObj1.transform.position.y,
                bgImgObj2.transform.transform.position.y,
                bgImgObj3.transform.position.y
            );
            
            // 将当前背景图放置在最高背景图的上方
            bg.transform.position = new Vector3(initPosX, highestY + bgHeight, 0);
        }
    }
}
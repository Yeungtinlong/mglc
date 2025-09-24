using UnityEngine;

public class BgMoveUI : MonoBehaviour
{
    [Tooltip("第一张背景图")]
    public GameObject bgImgObj1;
    [Tooltip("第二张背景图")]
    public GameObject bgImgObj2;
    
    // 滚动速度
    [HideInInspector]
    public float scrollSpeed = 1.0f;
        
    // 背景图的高度
    private float bgHeight;
    
    // 背景图的初始位置
    private Vector3 initialPos1;
    private Vector3 initialPos2;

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
        
        if (bgImgObj1 != null && bgImgObj2 != null)
        {
            // 获取背景图的高度（假设两个背景图大小相同）
            SpriteRenderer bgRenderer = bgImgObj1.GetComponent<SpriteRenderer>();
            if (bgRenderer != null)
            {
                bgHeight = bgRenderer.bounds.size.y;
            }
            
            // 设置初始位置：bgImgObj1在下面，bgImgObj2在上面
            initialPos1 = bgImgObj1.transform.position;
            initialPos2 = bgImgObj1.transform.position + new Vector3(0, bgHeight, 0);
            
            bgImgObj1.transform.position = initialPos1;
            bgImgObj2.transform.position = initialPos2;
        }
    }

    void Update()
    {
        if (!canMove) return;

        if (Time.deltaTime > 1)
        {
            return;
        }
        
        if (bgImgObj1 != null && bgImgObj2 != null)
        {
            // 移动背景图
            bgImgObj1.transform.Translate(Vector3.down * scrollSpeed * Time.deltaTime);
            bgImgObj2.transform.Translate(Vector3.down * scrollSpeed * Time.deltaTime);
            
            // 检查bgImgObj1是否移出视野，如果是则移动到上方
            if (bgImgObj1.transform.position.y < initialPos1.y - bgHeight)
            {
                bgImgObj1.transform.position = bgImgObj2.transform.position + new Vector3(0, bgHeight, 0);
            }
            
            // 检查bgImgObj2是否移出视野，如果是则移动到上方
            if (bgImgObj2.transform.position.y < initialPos1.y - bgHeight)
            {
                bgImgObj2.transform.position = bgImgObj1.transform.position + new Vector3(0, bgHeight, 0);
            }
        }
    }
}
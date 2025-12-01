using System;
using UnityEngine;
using Text = UnityEngine.UI.Text;

public class RageTextUI : MonoBehaviour
{
    private Text _descTextLb;

    // 怪物唯一标识
    [HideInInspector]
    public int monsterUnitSerialId;

    // 显示剩余时间
    [HideInInspector]
    public float showLeftTime;

    // 初始缩放
    public float initScale;

    // 主界面缩放
    public float mainScale;
    
    private void Awake()
    {
        _descTextLb = transform.Find("bgImg/descLb").GetComponent<Text>();
        initScaleData();
    }

    /// <summary>
    /// 初始化缩放
    /// </summary>
    public void initScaleData()
    {
        if (initScale <= 0)
        {
            initScale = transform.localScale.x;
            mainScale = initScale * ConstantUtils.mainRageTextScaleRate;
        }
    }
    
    /// <summary>
    /// 设置文本内容
    /// </summary>
    /// <param name="descLb"></param>
    public void setText(string descLb)
    {
        _descTextLb.text = GLanguageConfig.getText(descLb);
    }

    private void Update()
    {
        if (showLeftTime <= 0)
        {
            hide();
            return;
        }
        
        showLeftTime -= Time.deltaTime;
        if (showLeftTime > 0)
        {
            if (BattleUIManager.instance.monsterDict.TryGetValue(monsterUnitSerialId, out var monsterObj))
            {
                var monsterComp = monsterObj.GetComponent<Monster>();
                var tmpPos = monsterObj.transform.position;
                transform.position = new Vector2(tmpPos.x, monsterComp.hpOffsetTransform.position.y);
            }
        }
    }

    public void show()
    {
        initScaleData();
        showLeftTime = GConstant.TalkPlatformKeep;
        var tmpTransform = transform;
        tmpTransform.gameObject.SetActive(true);
        if (BattleManager.instance.isMain())
        {
            tmpTransform.localScale = new Vector3(mainScale, mainScale, mainScale);    
        }
        else
        {
            tmpTransform.localScale = new Vector3(initScale, initScale, initScale);
        }
        Update();
    }
    
    /// <summary>
    /// 隐藏
    /// </summary>
    public void hide()
    {
        BattleUIManager.instance.backRageTextObj(gameObject);
    }
}
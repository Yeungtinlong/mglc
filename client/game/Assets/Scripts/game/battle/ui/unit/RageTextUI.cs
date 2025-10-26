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
    
    private void Awake()
    {
        _descTextLb = transform.Find("bgImg/descLb").GetComponent<Text>();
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
            if (BattleUIManager.instance.objDict.TryGetValue(monsterUnitSerialId, out var monsterObj))
            {
                var monsterComp = monsterObj.GetComponent<Monster>();
                var tmpPos = monsterObj.transform.position;
                transform.position = new Vector2(tmpPos.x, monsterComp.hpOffsetTransform.position.y);
            }
        }
    }

    /// <summary>
    /// 显示
    /// </summary>
    /// <param name="posVec"></param>
    public void show(Vector2 posVec)
    {
        transform.gameObject.SetActive(true);
        transform.position = posVec;
    }

    public void show()
    {
        showLeftTime = GConstant.TalkPlatformKeep;
        transform.gameObject.SetActive(true);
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
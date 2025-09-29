using ShineEngine;
using UnityEngine;
using Text = UnityEngine.UI.Text;

public class RageTextUI : MonoBehaviour
{
    private Text _descTextLb;

    private void Awake()
    {
        _descTextLb = transform.Find("descLb").GetComponent<Text>();
    }

    /// <summary>
    /// 设置文本内容
    /// </summary>
    /// <param name="descLb"></param>
    public void setText(string descLb)
    {
        _descTextLb.text = GLanguageConfig.getText(descLb);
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

    /// <summary>
    /// 隐藏
    /// </summary>
    public void hide()
    {
        BattleUIManager.instance.backRageTextObj(gameObject);
    }
}
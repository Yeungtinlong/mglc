using UnityEngine;
using UnityEngine.UI;

public class UIPedestalItem : MonoBehaviour
{
    // id
    [HideInInspector]
    public int id;

    [HideInInspector]
    private Image image;

    private void Start()
    {
        image = transform.Find("colorImg").GetComponent<Image>();
    }

    public void onClick()
    {
        DYBattleData.shareData().updateScene2UIType(new Scene2UIParam()
        {
            type = Scene2UIType.tips,
            msg = "基座被点击了" + id
        });
    }

    /// <summary>
    /// 修改颜色
    /// </summary>
    /// <param name="alpha"></param>
    public void changeColor(float alpha)
    {
        if (image == null)
        {
            return;
        }
        
        Color newColor = image.color;
        newColor.a = alpha;
        image.color = newColor;
    }
}
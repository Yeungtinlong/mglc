using UnityEngine;

public class UIPedestalItem : MonoBehaviour
{
    // id 
    public int id;

    public void onClick()
    {
        DYBattleData.shareData().updateScene2UIType(new Scene2UIParam()
        {
            type = Scene2UIType.tips,
            msg = "基座被点击了" + id
        });
    }
}
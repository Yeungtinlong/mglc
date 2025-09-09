using UnityEngine;

/// <summary>
/// 炮塔基座
/// </summary>
public class Pedestal : MonoBehaviour
{
    // 基座Id
    public int id;

    // 基座类型 
    public int turretType;
    
    private void OnMouseDown()
    {
        onPedestal();
    }

    /// <summary>
    /// 炮塔基座
    /// </summary>
    public void onPedestal()
    {
        if (GameC.data != null)
        {
            DYBattleData.shareData().battle2UIAction?.Invoke(new Battle2UIParam()
            {
                type = Battle2UIType.none,
            });    
        }
        else
        {
            Debug.Log("按钮被点击了。。。");
        }
    }
}

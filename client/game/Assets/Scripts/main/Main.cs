using UnityEngine;

/// <summary>
/// 整个游戏的入口，需要将本脚本挂载到主场景下的Main.prefab对应的对象上
/// </summary>
public class Main : MonoBehaviour
{
    /// <summary>
    /// 初始化完成加载对象
    /// </summary>
    public GameObject[] delayLoadList;
    
    private void Awake()
    {
        new GMainApp().start(gameObject);
        if (delayLoadList != null)
        {
            for (var i = 0; i < delayLoadList.Length; i++)
            {
                if (delayLoadList[i] != null)
                {
                    Instantiate(delayLoadList[i]);
                }
            }
        }
    }
}
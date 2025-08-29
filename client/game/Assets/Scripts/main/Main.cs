using UnityEngine;

/// <summary>
/// 整个游戏的入口，需要将本脚本挂载到主场景下的Main.prefab对应的对象上
/// </summary>
public class Main : MonoBehaviour
{
    private void Awake()
    {
        new GMainApp().start(gameObject);
    }
}
using UnityEngine;

[ExecuteAlways]
[RequireComponent(typeof(Camera))]
public class CameraWidthFitter : MonoBehaviour
{
    public int designWidthPx = 750;
    public float pixelsPerUnit = 100f;

    Camera camera; 
    int lastWidth, lastHeight;

    void OnEnable() 
    { 
        camera = GetComponent<Camera>(); 
        camera.orthographic = true; 
        Apply(); 
    }
    void Update() 
    { 
        if (lastWidth != Screen.width || lastHeight != Screen.height) {
            Apply(); 
        }
    }

    void Apply() {
        lastWidth = Screen.width; 
        lastHeight = Screen.height;
        if (camera.aspect <= 0f) return;
        float targetWorldWidth = designWidthPx / pixelsPerUnit;
        camera.orthographicSize = targetWorldWidth / (2f * camera.aspect) * ConstantUtils.cameraMainRate;
    }

    /// <summary>
    /// 获取战斗视口大小
    /// </summary>
    public float getBattleOrthographicSize()
    {
        float targetWorldWidth = designWidthPx / pixelsPerUnit;
        return targetWorldWidth / (2f * camera.aspect) * ConstantUtils.cameraBattleRate;
    }
}
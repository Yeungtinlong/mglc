using System;
using ShineEngine;
using UnityEngine;

public enum AdapterScreenType
{
    fixWidth,       //适配宽度
    fixHeight,      //适配高度
    fullScreen,     //布满屏幕
    fixScreen,      //最大化展示有效区域
}

public class BattleCamera : MonoBehaviour
{
    [Header("战斗摄像机")] [SerializeField] private Camera _camera;
    [Header("设计分辨率宽")] [SerializeField] float designResolutionHeight = 1334.0f;
    [Header("设计分辨率高")] [SerializeField] float designResolutionWidth = 750.0f;
    [Header("适配类型选择")][SerializeField] private AdapterScreenType showType = AdapterScreenType.fixWidth;
    private void Start()
    {
        float orthographicSize = 0;
        float aspectRatio = designResolutionWidth / Screen.width;
        float heightRatio = Screen.height * aspectRatio;
        _camera.orthographicSize = heightRatio / 200;
        
        
        // int configResourceID = LoadControl.getResourceIDByNameAbs("role");
        
    }
}
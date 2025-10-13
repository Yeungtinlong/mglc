using System;
using UnityEngine;
using DG.Tweening; // 添加 DOTween 引

public class CameraMoveUI : MonoBehaviour
{
    private Camera _camera;
    private float _originalOrthographicSize;
    private Tween _cameraSizeTween; // 用于存储当前的尺寸 tween
    private Tween _cameraPositionTween; // 用于存储当前的位置 tween
    private float _initPosX; // 初始 X 坐标

    private float _targetX = 1.03f;
    private void Start()
    {
        BattleUIManager.instance.cameraMoveUI = this;
        
        _camera = GetComponent<Camera>();
        if (_camera != null)
        {
            _originalOrthographicSize = _camera.orthographicSize;
            _initPosX = _camera.transform.position.x; // 记录初始 X 坐标
        }
    }

    /// <summary>
    /// 重置视口大小
    /// </summary>
    public void resetData()
    {
        // 停止当前的 tween
        _cameraSizeTween?.Kill();
        _cameraPositionTween?.Kill();
        
        // 重置相机尺寸和位置
        _camera.orthographicSize = _originalOrthographicSize;
        
        // 重置相机位置到初始 X 坐标
        Vector3 resetPosition = _camera.transform.position;
        resetPosition.x = _initPosX;
        _camera.transform.position = resetPosition;
    }
    
    /// <summary>
    /// 火车移动
    /// </summary>
    public void trainMove()
    {
        if (_camera != null)
        {
            // 停止当前的 tween
            _cameraSizeTween?.Kill();
            _cameraPositionTween?.Kill();
            
            // 计算目标尺寸
            float targetSize = _originalOrthographicSize * 1.05F / ConstantUtils.cameraBattleRate;
            
            // 使用 DOTween 进行尺寸动画
            _cameraSizeTween = _camera.DOOrthoSize(targetSize, ConstantUtils.cameraStationLeaveTime);
            
            // 使用 DOTween 进行位置动画
            _cameraPositionTween = _camera.transform.DOMoveX(_initPosX + _targetX, ConstantUtils.cameraStationLeaveTime);
        }
    }
    
    /// <summary>
    /// 火车停止
    /// </summary>
    public void trainStop(Action cb = null)
    {
        if (_camera != null)
        {
            // 停止当前的 tween
            _cameraSizeTween?.Kill();
            _cameraPositionTween?.Kill();
            
            // 恢复原始尺寸
            _cameraSizeTween = _camera.DOOrthoSize(_originalOrthographicSize, ConstantUtils.cameraEnterStationTime);
            
            // 恢复原始 X 坐标位置
            _cameraPositionTween = _camera.transform.DOMoveX(_initPosX, ConstantUtils.cameraEnterStationTime).OnComplete(() =>
            {
                cb?.Invoke();
            });
        }
    }
}
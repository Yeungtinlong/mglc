using UnityEngine;

public class CameraMoveUI : MonoBehaviour
{
    [Tooltip("速度")]
    public float moveSpeed = 1f; // 插值速度
    
    private Camera _camera;
    private float _originalOrthographicSize;
    private float _targetOrthographicSize;
    private bool _isMoving = false;
    
    private void Start()
    {
        BattleUIManager.instance.cameraMoveUI = this;
        
        _camera = GetComponent<Camera>();
        if (_camera != null)
        {
            _originalOrthographicSize = _camera.orthographicSize;
        }
    }

    /// <summary>
    /// 重置视口大小
    /// </summary>
    public void resetData()
    {
        _isMoving = false;
        _targetOrthographicSize = _originalOrthographicSize;
        _camera.orthographicSize = _originalOrthographicSize;
    }
    
    /// <summary>
    /// 火车移动
    /// </summary>
    public void trainMove()
    {
        if (_camera != null)
        {
            _targetOrthographicSize = _originalOrthographicSize * 0.9f / ConstantUtils.cameraBattleRate;
            _isMoving = true;
        }
    }
    
    /// <summary>
    /// 火车停止
    /// </summary>
    public void trainStop()
    {
        if (_camera != null)
        {
            _targetOrthographicSize = _originalOrthographicSize;
            _isMoving = true;
        }
    }

    private void Update()
    {
        // 使用插值函数实现平滑过渡
        if (_isMoving && _camera != null)
        {
            _camera.orthographicSize = Mathf.Lerp(_camera.orthographicSize, _targetOrthographicSize, Time.deltaTime * moveSpeed);
            
            // 当接近目标值时停止插值
            if (Mathf.Abs(_camera.orthographicSize - _targetOrthographicSize) < 0.01f)
            {
                _camera.orthographicSize = _targetOrthographicSize;
                _isMoving = false;
            }
        }
    }
}
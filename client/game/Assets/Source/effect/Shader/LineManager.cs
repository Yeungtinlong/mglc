using UnityEngine;
public class LineManager : MonoBehaviour
{
    public LineRenderer line;
    public Transform pos2;

    // 起始位置
    public Vector2 startPos;
    
    void Start()
    {
        line.positionCount = 2;
    }

    void Update()
    {
        if (pos2 == null)
        {
            return;
        }
        
        line.SetPosition(0, startPos);
        line.SetPosition(1, transform.InverseTransformPoint(pos2.position));
    }
}
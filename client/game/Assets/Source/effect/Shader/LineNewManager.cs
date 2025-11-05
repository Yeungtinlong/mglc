using UnityEngine;
public class LineNewManager : MonoBehaviour
{
    public LineRenderer line;
    public Transform pos2;

    // 起始位置
    public Vector2 startPos;

    public void init()
    {
        line.positionCount = 2;
    }

    public void onUpdate()
    {
        if (pos2 == null)
        {
            return;
        }
        
        line.SetPosition(0, startPos);
        line.SetPosition(1, transform.InverseTransformPoint(pos2.position));
    }

    public void bullet2001OnUpdate()
    {
        if (pos2 == null)
        {
            return;
        }
        
        line.SetPosition(0, pos2.position);
        line.SetPosition(1, startPos);
    }
    
    public void setPos0()
    {
        line.SetPosition(0, pos2.position);
    }

    public void setPos1()
    {
        line.SetPosition(1, startPos);
    }
}
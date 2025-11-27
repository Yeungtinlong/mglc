using System.Collections.Generic;

/// <summary>
/// 体力数据
/// </summary>
public static partial class UserSystemUtils
{
    // 红点数据
    private static Dictionary<int, RedPoint> redPointDict = new Dictionary<int, RedPoint>();
    
    /// <summary>
    /// 初始化红点
    /// </summary>
    public static void initRedPointData()
    {
        GRedPointConfig.getGDic().forEach((k,  v) =>
        {
            var red = getRedPosition(k);
            for (int i = 0; i < v.contain.Length; i++)
            {
                red.addChild(v.contain[i]);
            }

            if (v.openOr == 1)
            {
                red.isUnlock = true;
            }
        });
    }
    
    /// <summary>
    /// 获得红点  
    /// </summary>
    /// <param name="id">GEventType</param>
    /// <returns></returns>
    public static RedPoint getRedPosition(int id)
    {
        if (!redPointDict.TryGetValue(id, out var redPoint))
        {
            redPoint = new RedPoint(id);
            redPointDict.Add(id, redPoint);
        }
        return redPoint;
    }
}

/// <summary>
/// 红点数据
/// </summary>
public class RedPoint
{
    // id
    private int _id = 0;

    // 红点数量
    private int _rednum = 0; 

    // 标签的红点数量
    private Dictionary<string, int> _redNumDict = new Dictionary<string, int>();
    
    // 子节点
    private List<int> _childs = new List<int>();
    
    // 父节点
    private List<int> _parents = new List<int>();
    
    public RedPoint(int id)
    {
        _id = id;
    }
    
    /// <summary>
    /// 红点ID
    /// </summary>
    public int id
    {
        get { return _id; }
    }
    
    /// <summary>
    /// 功能是否解锁
    /// </summary>
    public bool isUnlock
    {
        get
        {
            string key = "" + id;
            if (DYRedPointData.shareData().redMap.tryGetValue(key, out var redPointData))
            {
                return redPointData.isUnlock;
            }

            return false;
        }
        set
        {
            string key = "" + id;
            if (!DYRedPointData.shareData().redMap.tryGetValue(key, out var redPointData))
            {
                RedPointData red = new RedPointData();
                red.isUnlock = value;
                DYRedPointData.shareData().redMap.put(key, red);
            }
            else
            {
                redPointData.isUnlock = value;
            }
            
            sendRedPointEvent();
            handleParent(this);
        }
    }

    public bool isUnlockTag(string tag)
    {
        string key = "" + id;
        if (!DYRedPointData.shareData().redMap.contains(key))
        {
            return false;
        }

        if (!DYRedPointData.shareData().redMap[key].locks.contains(tag))
            return false;
        return DYRedPointData.shareData().redMap[key].locks[tag];
    }

    /// <summary>
    /// 是否有红点
    /// </summary>
    public bool isRed
    {
        get { return isUnlock && getRedPositionNum() > 0; }
    }
    
    /// <summary>
    /// tag 是否有红点
    /// </summary>
    /// <param name="tag"></param>
    /// <returns></returns>
    public bool isRedTag(int tag)
    {
        return isRedTag("" + tag);
    }
    
    /// <summary>
    /// tag 是否有红点
    /// </summary>
    /// <param name="tag"></param>
    /// <returns></returns>
    public bool isRedTag(string tag)
    {
        return isUnlock && getRedPositionNum(tag) > 0;
    }
    
    /// <summary>
    /// 获得红点总数量(不是所有数量的总数)
    /// </summary>
    public int getRedPositionNum()
    {
        if (!isUnlock) return 0;
        
        int num = _rednum;
        if (num > 0)
        {
            return num;
        }
        
        foreach (KeyValuePair<string, int> kvp in _redNumDict)
        {
            num += kvp.Value;
            if (num > 0)
            {
                return  num;
            }
        }
           
        // 子节点
        for (int i = 0; i < _childs.Count; i++)
        {
            num += UserSystemUtils.getRedPosition(_childs[i]).getRedPositionNum();
            if (num > 0)
            {
                return num;
            }
        }
        
        return num;
    }
    
    /// <summary>
    /// 自己红点数量
    /// </summary>
    /// <param name="num"></param>
    public int redPointNum
    {
        get
        {
            return _rednum;
        }
        set
        {
            if (_rednum == value)
                return;
            
            _rednum = value;
            
            sendRedPointEvent();
            handleParent(this);
        }
    }

    public void setRedPositionNum(int tag, bool isRedPos)
    {
        setRedPositionNum(tag.ToString(), isRedPos);
    }
    public void setRedPositionNum(string tag, bool isRedPos)
    {
        setRedPositionNum(tag, isRedPos ? 1 : 0);
    }

    public void setRedPositionNum(int tag, int num)
    {
        setRedPositionNum(tag.ToString(), num);
    }
    
    /// <summary>
    /// 
    /// </summary>
    /// <param name="tag"></param>
    /// <param name="num"></param>
    public void setRedPositionNum(string tag, int num)
    {
        if (num == 0)
        {
            if (_redNumDict.ContainsKey(tag))
            {
                _redNumDict.Remove(tag);
                
                // 发送红点事件
                sendRedPointEvent();
                
                // 父节点
                handleParent(this);
            }
        }
        else
        {
            _redNumDict.TryGetValue(tag, out var tmpNum);
            if (tmpNum == num)
            {
                return;
            }
            
            _redNumDict[tag] = num;
            
            // 发送红点事件
            sendRedPointEvent();
            
            // 父节点
            handleParent(this);
        }
    }
    
    /// <summary>
    /// 获取标签红点数
    /// </summary>
    /// <param name="tag"></param>
    /// <returns></returns>
    public int getRedPositionNum(int tag)
    {
        return getRedPositionNum("" + tag);
    }
    
    /// <summary>
    /// 获取标签红点数
    /// </summary>
    /// <param name="tag"></param>
    /// <returns></returns>
    public int getRedPositionNum(string tag)
    {
        if (_redNumDict.TryGetValue(tag, out int num))
        {
            return num;
        }
        return 0;
    }
    
    /// <summary>
    /// 处理父节点红点
    /// </summary>
    /// <param name="redPoint"></param>
    private void handleParent(RedPoint redPoint)
    {
        for (int i = 0; i < redPoint._parents.Count; i++)
        {
            var tmpRedPoint = UserSystemUtils.getRedPosition(_parents[i]);
            tmpRedPoint.sendRedPointEvent();
            tmpRedPoint.handleParent(tmpRedPoint);
        }
    }

    /// <summary>
    /// 添加子红点
    /// </summary>
    /// <param name="id"></param>
    public void addChild(int id)
    {
        _childs.Add(id);
        UserSystemUtils.getRedPosition(id)._parents.Add(this.id);
    }

    /// <summary>
    /// 发送红点事件
    /// </summary>
    public void sendRedPointEvent()
    {
        EventSetRedPointData _event = EventSetRedPointData.create();
        _event.id = id;
        _event.dispatch();
    }
}
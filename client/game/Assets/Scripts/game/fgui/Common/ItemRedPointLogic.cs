/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemRedPointLogic : ItemLogic
{
   public static int showTagLog = -1;
    
    /// <summary>
    /// 绑定红点记录
    /// </summary>
    private static SMap<int, SList<ItemRedPointLogic>> _logicDict = new SMap<int, SList<ItemRedPointLogic>>(10);

    /// <summary>
    /// 父子树
    /// </summary>
    private static SMap<int, SMap<int, SList<ItemRedPointLogic>>> _logicParentDict =
        new SMap<int, SMap<int, SList<ItemRedPointLogic>>>(10);


    private int _curRefreshIndex = 0;

    /// <summary>
    /// 父红点tag
    /// </summary>
    private int _parentRedTag = 0;

    /// <summary>
    /// 当前节点
    /// </summary>
    private int _tag = 0;

    public int tag => _tag;


    private int _redCount = 0;

    private int _timeIndex = 0;

    /// <summary>
    /// 红点数量
    /// </summary>
    public int redCount
    {
        get { return _redCount; }
        set
        {
            _redCount = value;
            model.numLb.text = _redCount.ToString();
        }
    }

    /// <summary>
    /// 刷新条件代理
    /// </summary>
    private Func<int> _refreshFunc;

    private SMap<int, Func<int>> _funcDict = new SMap<int, Func<int>>();
    private int conditionSerialID = 1;

    /// <summary>
    /// 添加一个红点条件（或的关系）
    /// </summary>
    /// <param name="conditionFunc"></param>
    public int addRefreshConditionFunc(Func<int> conditionFunc)
    {
        _funcDict[conditionSerialID] = conditionFunc;
        _refreshFunc += conditionFunc;
        return conditionSerialID++;
    }

    /// <summary>
    /// 移除一个红点条件（或的关系）
    /// </summary>
    /// <param name="conditionFunc"></param>
    public bool removeRefreshConditionFunc(int serialID)
    {
        if (!_funcDict.contains(serialID))
        {
            return false;
        }

        Func<int> tmpFunc = _funcDict[serialID];
        this._refreshFunc -= tmpFunc;
        _funcDict.remove(serialID);
        return true;
    }

    private void bindTag(int tag)
    {
        if (tag == 0)
        {
#if UNITY_EDITOR
            Ctrl.errorLog("[RedPointLogic] 绑定 tag 不可 == 0 ");
#endif
            return;
        }

        if (_tag != 0)
        {
#if UNITY_EDITOR
            Ctrl.errorLog("[RedPointLogic] 绑定 tag 不可更换 ");
#endif
            return;
        }

        _tag = tag;
        if (!_logicDict.contains(_tag))
        {
            _logicDict[tag] = new SList<ItemRedPointLogic>();
        }

        _logicDict[_tag].add(this);
    }

    private void setParentTag(int tag)
    {
        if (_tag == 0)
        {
#if UNITY_EDITOR
            Ctrl.errorLog("[RedPointLogic] 先绑定自己的tag ");
#endif
            return;
        }

        if (_parentRedTag != 0)
        {
#if UNITY_EDITOR
            Ctrl.warnLog("[RedPointLogic] 已经绑定一个父，不可更换 ", _parentRedTag, tag, _tag, serialID);
#endif
            return;
        }

        _parentRedTag = tag;
        // Ctrl.log("[绑定红点]",_parentRedTag,serialID);
        if (!_logicParentDict.contains(_parentRedTag))
        {
            _logicParentDict[_parentRedTag] = new SMap<int, SList<ItemRedPointLogic>>(2);
        }

        if (!_logicParentDict[_parentRedTag].contains(_tag))
        {
            _logicParentDict[_parentRedTag][_tag] = new SList<ItemRedPointLogic>();
        }

        _logicParentDict[_parentRedTag][_tag].add(this);
    }

    /// <summary>
    /// 清除之前红点数据
    /// </summary>
    private void clearParentTag()
    {
        if (_logicParentDict.contains(_parentRedTag))
        {
            if (_logicParentDict[_parentRedTag].contains(_tag))
            {
                _logicParentDict[_parentRedTag][_tag].removeObj(this);
            }
        }
    }

    public override void onShow()
    {
    }

    public override void onParseFromParent()
    {
        if (IsDisposed())
        {
            return;
        }

        int id = 0;
        int.TryParse(model.data?.ToString(), out id);
        initConfigData(id);
    }

    public void initConfigData(int id)
    {
        if (id != 0)
        {
            bindTag(id);
            int parentID = GRedPointConfig.getG(_tag).parentID;
            if (parentID != 0)
            {
                setParentTag(parentID);
            }
        }
    }

    /// <summary>
    /// 清除红点数据
    /// </summary>
    public void clearConfigData()
    {
        if (_tag > 0 && _logicDict.contains(_tag))
        {
            var logicTag = _logicDict[tag];
            if (logicTag != null)
            {
                logicTag.removeObj(this);
                if (_parentRedTag != 0)
                {
                    clearParentTag();
                    //清除父节点相关该节点数据
                    if (_logicParentDict.contains(_parentRedTag))
                    {
                        if (_logicParentDict[_parentRedTag].contains(_tag))
                        {
                            for (var i = 0; i < _logicParentDict[_parentRedTag][_tag].Count; i++)
                            {
                                _logicParentDict[_parentRedTag][_tag][i].refreshRed();
                            }
                        }
                    }

                    _parentRedTag = 0;
                }

                _tag = 0;
                model.visible = false;
            }
        }
    }

    /// <summary>
    /// 清除所有数据
    /// </summary>
    public void clearAllData()
    {
        _funcDict.clear();
        _refreshFunc = null;

        if (_tag != 0)
        {
            _logicDict[_tag].removeObj(this);
            if (_logicDict[_tag].Count == 0)
            {
                _logicDict.remove(_tag);
            }
        }

        if (_parentRedTag != 0 && _tag != 0)
        {
            _logicParentDict[_parentRedTag][_tag].removeObj(this);
            if (_logicParentDict[_parentRedTag][_tag].Count == 0)
            {
                _logicParentDict[_parentRedTag].remove(_tag);
            }

            if (_logicParentDict[_parentRedTag].Count == 0)
            {
                _logicParentDict.remove(_parentRedTag);
            }
        }
        _tag = 0;
        _parentRedTag = 0;
        conditionSerialID = 1;
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
    }

    public override void onDispose()
    {
        _funcDict.clear();
        _refreshFunc = null;

        if (_tag != 0)
        {
            _logicDict[_tag].removeObj(this);
            if (_logicDict[_tag].Count == 0)
            {
                _logicDict.remove(_tag);
            }
        }

        if (_parentRedTag != 0 && _tag != 0)
        {
            _logicParentDict[_parentRedTag][_tag].removeObj(this);
            if (_logicParentDict[_parentRedTag][_tag].Count == 0)
            {
                _logicParentDict[_parentRedTag].remove(_tag);
            }

            if (_logicParentDict[_parentRedTag].Count == 0)
            {
                _logicParentDict.remove(_parentRedTag);
            }
        }

        _tag = 0;
        _parentRedTag = 0;
        conditionSerialID = 1;
    }

    public void refreshRed()
    {
        if (_curRefreshIndex != 0)
        {
             // Ctrl.log($"[红点-覆盖] {_tag} curIndex:{_curRefreshIndex} globalIndex:{LayerHeroLogic.refreshIndex}");
        }
        _curRefreshIndex = ++LayerHeroLogic.refreshIndex;
         // Ctrl.log($"[红点-添加] {_tag} curIndex:{_curRefreshIndex} globalIndex:{LayerHeroLogic.refreshIndex}");
         
         if (_timeIndex == 0)
         {
             _timeIndex = addIntervalFunc((i =>
             {
                 _refreshRed();
             }));
         }
    }

    private void _refreshRed()
    {
        if (_curRefreshIndex == 0)
        {
            return;
        }
        
        _curRefreshIndex-=10;

        if (_curRefreshIndex > 0)
        {
            return;
        }

        // Ctrl.log($"[红点-刷新] {_tag} curIndex:{_curRefreshIndex} globalIndex:{LayerHeroLogic.refreshIndex}");
        _curRefreshIndex = 0;
        redCount = 0;
        if (this.IsDisposed())
        {
            return;
        }

        // Ctrl.log("[刷新红点] tag : " + _tag);

        bool isChildVisible = false;
        bool tmpLastState = this.model.visible;
        bool tmpCurState = tmpLastState;
        int childRedCount = 0;

        if (showTagLog == _tag)
        {
            Ctrl.errorLog("[红点检查] 开始检查 _tag:" + _tag);
        }

        if (_tag > 0 && _logicParentDict.contains(_tag))
        {
            _logicParentDict[_tag].some(((tmpTag, tmpLogicArr) =>
            {
                if (showTagLog == _tag)
                {
                    Ctrl.errorLog("[红点检查] 存在子节点:" + tmpTag);
                }
                
                tmpLogicArr.some(((tmpChildLogic) =>
                {
                    ItemRedPointLogic tmpRedPointLogic = tmpChildLogic as ItemRedPointLogic;

                    if (showTagLog == _tag)
                    {
                        Ctrl.errorLog("[红点检查] 开始检查 子节点容器内节点 - 状态 :" + tmpChildLogic.tag + " tmpRedPointLogic != null && !tmpRedPointLogic.IsDisposed() =>" + (tmpRedPointLogic != null && !tmpRedPointLogic.IsDisposed()));
                    }
                    
                    if (tmpRedPointLogic != null && !tmpRedPointLogic.IsDisposed())
                    {
                        var tmpCount = tmpRedPointLogic._refreshFunc?.Invoke();
                        
                        if (showTagLog == _tag)
                        {
                            Ctrl.errorLog("[红点检查] 开始检查 子节点容器内节点 - 红点数量 : _refreshFunc:" + tmpCount + " tmpRedPointLogic.redCount : " + tmpRedPointLogic.redCount);
                        }
                        
                        if ((tmpCount != null && tmpCount > 0) || tmpRedPointLogic.redCount > 0)
                        {
                            isChildVisible = true;
                            childRedCount += tmpRedPointLogic.redCount;
                        }
                        
                        if (showTagLog == _tag)
                        {
                            Ctrl.errorLog("[红点检查] 开始检查 子节点容器内节点 - 结果是否命中 : isChildVisible:" + isChildVisible);
                        }
                    }
                    return isChildVisible;
                }));
                return isChildVisible;
            }));
        }

        if (isChildVisible)
        {
            redCount = childRedCount;
            tmpCurState = true;
        }
        else
        {
            if (_refreshFunc != null)
            {
                int len = _refreshFunc.GetInvocationList().Length;
                int index = 0;
                var tmpTotalRedCount = 0;
                if (_refreshFunc != null && len > 0)
                {
                    Delegate[] tmpFuncArr = _refreshFunc.GetInvocationList();

                    for (; index < len; index++)
                    {
                        Func<int> tmpFunc = tmpFuncArr[index] as Func<int>;
                        tmpTotalRedCount += tmpFunc();
                    }
                }

                redCount = tmpTotalRedCount + childRedCount;
                tmpCurState = redCount > 0;
            }
            else
            {
                tmpCurState = false;
            }
        }

        this.model.visible = tmpCurState;
        
        if (_timeIndex != 0)
        {
            removeIntervalFunc(_timeIndex);
            _timeIndex = 0;
        }


        if (tmpLastState != tmpCurState)
        {
            if (_parentRedTag != 0 && _logicDict.contains(_parentRedTag))
            {
                _logicDict[_parentRedTag].forEach(redPointLogic => { redPointLogic.refreshRed(); });
            }
        }
    }
}
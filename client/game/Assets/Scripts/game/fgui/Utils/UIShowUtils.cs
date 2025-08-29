using System;
using System.Collections.Generic;
using ShineEngine;

public static class UIShowUtils
{
    public delegate bool ShowPanelActionDelegate();
    private static List<ShowPanelActionDelegate> _showPanelActions = new();

    public static bool isPopShow => _showPanelActions.Count > 0;


    public static void initAndShow()
    {
        //添加需要打开的界面 addPanelAction(action,isTop) //isTop为true时，将会把该界面置顶显示，否则将会按添加的顺序显示
        addPanelAction(() =>
        {
            LayerHeroLogic.show();
            return true;
        },true);
        
        showNextPanel();
    }

    /// <summary>
    /// 展示下一个面板
    /// </summary>
    public static void showNextPanel()
    {
        if (_showPanelActions.Count == 0)
            return;
        ShowPanelActionDelegate actionDelegate = _showPanelActions[0];
        _showPanelActions.RemoveAt(0);
        bool isShow = actionDelegate();
        if (!isShow)
        {
            showNextPanel();
        }
    }

    /// <summary>
    /// 添加一个面板
    /// </summary>
    /// <param name="action"></param>
    /// <param name="isTop">是否置顶</param>
    public static void addPanelAction(ShowPanelActionDelegate action,bool isTop = false)
    {
        if (isTop && _showPanelActions.Count > 0)
        {
            _showPanelActions.Insert(0,action);
        }
        else
        {
            _showPanelActions.Add(action);
        }
        
    }

}
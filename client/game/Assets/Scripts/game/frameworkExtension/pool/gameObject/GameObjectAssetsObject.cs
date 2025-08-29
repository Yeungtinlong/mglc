using System;
using FairyGUI;
using ShineEngine;
using UnityEngine;

public class GameObjectAssetsObject : MonoBehaviour, IAssetsPoolObject
{
    private string _key;

    private AssetsObjectPool _inPool;
    
    private GGraph graph;
    
    public string key
    {
        set => _key = value;
        get => _key;
    }
    
    /// <summary>
    /// 获取fgui绑定对象
    /// </summary>
    /// <returns></returns>
    public GGraph initGraph(GComponent parent)
    {
        if (graph == null)
        {
            graph = new GGraph();
            graph.name = key;
            graph.AddRelation(parent, RelationType.Center_Center);
            graph.SetHome(parent);
            GoWrapper gw = new GoWrapper(gameObject);
            gw.name = key;
            gw.gameObject.name = gw.name;
            graph.SetNativeObject(gw);
            parent.AddChild(graph);
            graph.SetPivot(0.5f, 0.5f);
            graph.position = Vector3.zero;
            transform.localPosition = Vector3.zero;
        }
        return graph;
    }
    
    /// <summary>
    /// 设置X缩放
    /// </summary>
    /// <param name="scaleX"></param>
    public void setGraphScaleX(Vector2 scale)
    {
        if (graph == null)
        {
            return;
        }

        graph.scale = scale;
    }

    
    public void clear()
    {
        _inPool = null;
        gameObject.SetActive(false);
    }

    public void onDestroy()
    {
        if (graph != null)
        {
            var gw = graph.displayObject as GoWrapper;
            if (gw != null && gw.wrapTarget != null)
            {
                gw.wrapTarget = null;
            }
            graph.Dispose();
        }
        Destroy(gameObject);
    }

    public void onUse(AssetsObjectPool pool)
    {
        _inPool = pool;
        
        gameObject.SetActive(true);
    }
    
    
}
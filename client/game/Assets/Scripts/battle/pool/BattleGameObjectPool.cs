using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

public class BattleGameObjectPool : MonoBehaviour
{ 
    [Tooltip("池对象预制体")]
    public GameObject prefab;
    
    // 对象池
    public Queue<GameObject> poolQueue = new();
    
    // 池管理的所有创建的对象
    public SList<GameObject> objList = new();
    
    /// <summary>
    /// 对象池销毁
    /// </summary>
    public void destroy()
    {
        foreach (var obj in objList)
        {
            if (obj != null)
            {
                Object.Destroy(obj);    
            }
        }
        objList.clear();
        poolQueue.Clear();
    }

    /// <summary>
    /// 从对象池中获取
    /// </summary>
    /// <param name="prefab"></param>
    /// <returns></returns>
    public GameObject getFromPool()
    {
        string prefabName = prefab.name;
        
        GameObject obj;
        if (poolQueue.Count <= 0)
        {
            obj = Object.Instantiate(prefab, transform, true);
            objList.add(obj);
        }
        else
        {
            obj = poolQueue.Dequeue();
        }
        obj.name = prefabName;
        obj.SetActive(true);
        return obj;
    }
    
    /// <summary>
    /// 放入池中
    /// </summary>
    /// <param name="obj"></param>
    public void backToPool(GameObject obj)
    {
        obj.SetActive(false);
        poolQueue.Enqueue(obj);
    }
}
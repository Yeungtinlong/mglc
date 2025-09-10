using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

public class BattleObjectPool
{ 
    // 对象池
    private static BattleObjectPool objectPool;

    // 池对象缓存
    private SMap<string, Queue<GameObject>> poolObjectMap = new SMap<string, Queue<GameObject>>();

    // 对象池节点
    private GameObject objectPoolNode;
    
    /// <summary>
    /// 对象池实例
    /// </summary>
    public static BattleObjectPool instance
    {
        get
        {
            if (objectPool == null)
            {
                objectPool = new BattleObjectPool();
            }
            return objectPool;
        }
    }

    public void destroy()
    {
        poolObjectMap.forEachValue(queue =>
        {
            foreach (var obj in queue)
            {
                Object.Destroy(obj);
            }
            queue.Clear();
        });
        poolObjectMap.clear();
        
        if (objectPoolNode)
        {
            Object.Destroy(objectPoolNode);    
        }
    }

    /// <summary>
    /// 从对象池中获取
    /// </summary>
    /// <param name="prefab"></param>
    /// <returns></returns>
    public GameObject getFromPool(GameObject prefab)
    {
        if (objectPoolNode == null)
        {
            objectPoolNode = new GameObject("BattleObjectPool");
        }
        
        GameObject obj;

        string prefabName = prefab.name;
        poolObjectMap.tryGetValue(prefabName, out var tmpQueue);
        if (tmpQueue == null)
        {
            tmpQueue = new Queue<GameObject>();
            poolObjectMap[prefabName] = tmpQueue;
        }

        if (tmpQueue.Count <= 0)
        {
            var poolName = prefabName + "Pool";
            var prefabPool = objectPoolNode.transform.Find(poolName);
            if (prefabPool == null)
            {
                prefabPool = new GameObject(poolName).transform;
                prefabPool.SetParent(objectPoolNode.transform);
            }
            obj = Object.Instantiate(prefab, prefabPool, true);
        }
        else
        {
            obj = tmpQueue.Dequeue();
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
        var prefabName = obj.name.Replace("(Clone)", string.Empty);
        if (!poolObjectMap.tryGetValue(prefabName, out var tmpQueue))
        {
            tmpQueue = new Queue<GameObject>();
            poolObjectMap[prefabName] = tmpQueue;
        }
        obj.SetActive(false);
        tmpQueue.Enqueue(obj);
    }
}
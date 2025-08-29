using System;
using ShineEngine;

/// <summary>
/// 有序Map
/// </summary>
public class SortMap<K,V>
{
    private const int _minCapacity = 128;
    
    /// <summary>
    /// 数据容器
    /// </summary>
    public SMap<K, V> dict;
    
    /// <summary>
    /// 有序Key
    /// </summary>
    public SList<K> kList;

    public SortMap() : this(_minCapacity)
    {
    }
    
    public SortMap(int capacity)
    {
        dict = new SMap<K, V>(capacity);
        kList = new SList<K>(dict.capacity());
    }
    
    public V this[K key]
    {
        get { return this.get(key); }
        set { add(key, value); }
    }

    /// <summary>
    /// 大小
    /// </summary>
    /// <returns></returns>
    public int count()
    {
        return kList.Count;
    }
    
    /// <summary>
    /// 添加
    /// </summary>
    /// <param name="k"></param>
    /// <param name="v"></param>
    public void add(K k, V v)
    {
        if (!kList.contains(k))
        {
            kList.add(k);
        }
        
        dict.Add(k, v);
    }

    /// <summary>
    /// 获取Value
    /// </summary>
    /// <param name="k"></param>
    /// <returns></returns>
    public V get(K k)
    {
        return dict.get(k);
    }

    /// <summary>
    /// 获取指定索引的Key
    /// </summary>
    /// <param name="index"></param>
    /// <returns></returns>
    public K getK(int index)
    {
        return kList.get(index);
    }

    /// <summary>
    /// 获取指定索引的Value
    /// </summary>
    /// <param name="index"></param>
    /// <returns></returns>
    public V getV(int index)
    {
        return get(getK(index));
    }
    
    /// <summary>
    /// 
    /// </summary>
    /// <param name="k"></param>
    /// <param name="v"></param>
    /// <returns></returns>
    public bool tryGetValue(K k, out V v)
    {
        dict.tryGetValue(k, out var tmpV);

        return (v = tmpV) != null;
    }

    /// <summary>
    /// 是否包含Key
    /// </summary>
    /// <returns></returns>
    public bool contains(K k)
    {
        return kList.contains(k);
    }
    
    /// <summary>
    /// 删除
    /// </summary>
    /// <param name="v"></param>
    /// <returns></returns>
    public bool remove(K k)
    {
        bool result = kList.removeObj(k);
        dict.remove(k);
        return result;
    }

    /// <summary>
    /// 清空
    /// </summary>
    public void clear()
    {
        dict.clear();
        kList.clear();
    }

    /// <summary>
    /// 获取所有Key
    /// </summary>
    /// <returns></returns>
    public SList<K> getKeys()
    {
        return kList;
    }

    /// <summary>
    /// 获取所有值
    /// </summary>
    /// <returns></returns>
    public V[] getValues()
    {
        return dict.getValues();
    }

    /// <summary>
    /// 排序
    /// </summary>
    /// <param name="comparator"></param>
    public void sort(Comparison<V> comparator)
    {
        kList.sort((o1, o2) => comparator(dict[o1], dict[o2]));
    }
    
    /// <summary>
    /// 遍历
    /// </summary>
    /// <param name="comparator"></param>
    public void forEach(Action<K,V> func)
    {
        kList.forEach(((K k) =>
        {
            func(k,dict[k]);
        }));
    }
    
    /// <summary>
    /// 遍历 - 只有value
    /// </summary>
    /// <param name="comparator"></param>
    public void forEachValue(Action<V> func)
    {
        kList.forEach(((K k) =>
        {
            func(dict[k]);
        }));
    }
}
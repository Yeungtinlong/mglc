
using System;
using System.Reflection;
using UnityEditor;
using UnityEngine;

namespace Wb.Extend
{
    public interface SingletonInterface<T>
    {
        void init();
    }

    public static class SingletonInterfaceExtend
    {
        public static void AssemblyCreate<T, V>(this T single, string tag, ref V mInterface) where T : SingletonInterface<T>
        {
            Debug.Log("AssemblyCreate " + tag);
            Assembly assembly = Assembly.GetExecutingAssembly(); // 获取当前程序集 

#if UNITY_EDITOR
    #if DY_MINI_GAME
            Debug.Log("AssemblyCreate platform=DY_MINI_GAME");
            mInterface = (V)assembly.CreateInstance("Wb." + tag + "Dy");
    #else
            Debug.Log("AssemblyCreate platform=EDITOR");
            mInterface = (V)assembly.CreateInstance("Wb." + tag + "Pc");
    #endif
#elif UNITY_ANDROID
    #if DY_MINI_GAME
            Debug.Log("AssemblyCreate platform=DY_MINI_GAME");
            mInterface = (V)assembly.CreateInstance("Wb." + tag + "Dy");
    #else
            Debug.Log("AssemblyCreate platform=ANDROID");
            mInterface = (V)assembly.CreateInstance("Wb." + tag + "Android");
    #endif
#elif UNITY_IPHONE
            Debug.Log("AssemblyCreate platform=IPHONE");
            mInterface = (V)assembly.CreateInstance("Wb." + tag + "Ios");
#elif UNITY_WEBGL
    #if DY_MINI_GAME
            Debug.Log("AssemblyCreate platform=DY_MINI_GAME");
            mInterface = (V)assembly.CreateInstance("Wb." + tag + "Dy");
    #else
            Debug.Log("AssemblyCreate platform=WEBGL");
            mInterface = (V)assembly.CreateInstance("Wb." + tag + "Web");
    #endif
#endif
            Type type = mInterface.GetType();
            type.InvokeMember("init",BindingFlags.InvokeMethod | BindingFlags.Public | BindingFlags.Instance,null,mInterface,null);
        }
    }

    [AttributeUsage(AttributeTargets.Class)]
    public class MonoSingletonPath : Attribute
    {
        private string mPathInHierarchy;

        public MonoSingletonPath(string pathInHierarchy)
        {
            mPathInHierarchy = pathInHierarchy;
        }

        public string PathInHierarchy
        {
            get { return mPathInHierarchy; }
        }
    }

    public abstract class MonoSingleton<T, V> : MonoBehaviour where T : MonoSingleton<T, V>, SingletonInterface<T>
    {
        protected static T mInstance = null;
        protected string mTag = "";
        protected V mInterface = default(V);
        protected static bool applicationIsQuitting = false;
        public static T Instance
        {
            get
            {
                 if (applicationIsQuitting) return null;

                if (mInstance == null)
                {
                    mInstance = FindObjectOfType<T>();

                    if (FindObjectsOfType<T>().Length > 1)
                    {
                        Debug.LogError("More than 1!");
                        return mInstance;
                    }

                    if (mInstance == null)
                    {
                        string instanceName = typeof(T).Name;
                        Debug.Log("Instance Name: " + instanceName);
                        GameObject instanceGO = GameObject.Find(instanceName);

                        if (instanceGO == null) instanceGO = new GameObject(instanceName);
                        mInstance = instanceGO.AddComponent<T>();
                        mInstance.mTag = instanceName.Replace("Manager", "");
                        mInstance.AssemblyCreate<T, V>(mInstance.mTag, ref mInstance.mInterface);
                        mInstance.init();

                        DontDestroyOnLoad(instanceGO);  //保证实例不会被释放
                        //Debug.Log("Add New Singleton " + mInstance.name + " in Game!");
                    }
                    else
                    {
                        //Debug.Log("Already exist: " + mInstance.name);
                    }
                }

                return mInstance;
            }
        }
        
        protected virtual void OnDestroy()
        {
            Debug.Log("OnDestroy~~~~~~~");
            applicationIsQuitting = true;
            mInstance = null;
        }
    }


    public interface ISingleton
    {
        void OnSingletonInit();
    }

    public static class SingletonCreator
    {
        public static T CreateSingleton<T>() where T : class, ISingleton
        {
            // 获取私有构造函数
            var ctors = typeof(T).GetConstructors(BindingFlags.Instance | BindingFlags.Public);

            // 获取无参构造函数
            var ctor = Array.Find(ctors, c => c.GetParameters().Length == 0);

            if (ctor == null)
            {
               // throw new Exception("Non-Public Constructor() not found! in " + typeof(T));
				Debug.Log("Non-Public Constructor() not found! in " + typeof(T));
				//Debug.Log("launch manual Constructor");
				return null;
            }

            // 通过构造函数，常见实例
            var retInstance = ctor.Invoke(null) as T;
            retInstance.OnSingletonInit();

            return retInstance;
        }
    }


    public abstract class Singleton<T> : ISingleton where T : Singleton<T>, new()
    {
        protected static T mInstance;

        static object mLock = new object();

        protected Singleton()
        {
        }

        public static T Instance
        {
            get
            {
                lock (mLock)
                {
                    if (mInstance == null)
                    {
                        mInstance = SingletonCreator.CreateSingleton<T>();
                        if (mInstance == null)
                        {
                            Debug.Log("new Instance()");
                            mInstance = new T();
                        }
                    }
                }
                return mInstance;
            }
        }

        public virtual void Dispose()
        {
            mInstance = null;
        }

        public void init()
        {
            throw new System.NotImplementedException();
        }

        public virtual void OnSingletonInit()
        {
        }
    }
}
using System;
using UnityEngine;
using UnityEngine.UI;
#if UNITY_EDITOR
using UnityEditor;
#endif
namespace Wb
{
    public class ResponseDialog : MonoBehaviour
    {
        [SerializeField]
        GameObject sureBtn;
        [SerializeField]
        GameObject cancelBtn;

        public GameObject title;

        static string info = "";
        static Action<bool, string> callBack = null;
        const string PREFAB_PATH = "Assets/Wb/Prefabs/responseDialog/ResponseDialog.prefab";
        static ResponseDialog item = null;
        public static void ShowResponseDialog(string param, Action<bool, string> func)
        {
#if UNITY_EDITOR
            item = Instantiate(AssetDatabase.LoadAssetAtPath<ResponseDialog>(PREFAB_PATH));
            callBack = func;
            info = param;
            item.title.GetComponent<Text>().text = param;
            item.gameObject.SetActive(true);
            DontDestroyOnLoad(item.gameObject);
            item.Init();
#endif
        }

        void Init()
        {

        }

        public void OnClick_Sure()
        {
            Destroy(item.gameObject);
            callBack(true, info); 
        }

        public void OnClick_Cancel()
        {
            Destroy(item.gameObject);
            callBack(false, info);  
        }
    }
}


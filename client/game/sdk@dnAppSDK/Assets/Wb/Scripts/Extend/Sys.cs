using System.Collections;
using System.Collections.Generic;
using UnityEngine;

namespace Wb.Extend
{
    public class Sys
    {
        public static T FindParent<T>(Transform transform)
        {
            Transform parent = transform.parent;
            if (parent == null) return default(T);

            T c = parent.GetComponent<T>();
            if (c != null && c.ToString() != "null") return c;
            return FindParent<T>(parent);
        }

        public static Transform FindChild(Transform trans, string goName)
        {
            Transform child = trans.Find(goName);
            if (child != null)
                return child;

            Transform go = null;
            for (int i = 0; i < trans.childCount; i++)
            {
                child = trans.GetChild(i);
                go = FindChild(child, goName);
                if (go != null)
                    return go;
            }
            return null;
        }


    }
}

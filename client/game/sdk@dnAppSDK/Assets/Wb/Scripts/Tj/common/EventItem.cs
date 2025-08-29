#if UNITY_WEBGL
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;

namespace Wb
{
    public class EventItem : MonoBehaviour
    {
        /// <summary>
        /// 预制体事件上报打点
        /// </summary>
        private static readonly Dictionary<string, int> EventRecords = new Dictionary<string, int>();
        [SerializeField]
        private Text txtEventName; //ÊÂ¼þÃû³Æ
        [SerializeField] 
        private bool idRepeatReport = false; //ÊÇ·ñÖØ¸´ÉÏ±¨
        private void Update()
        {
            var str = txtEventName.text;
            if (string.IsNullOrEmpty(str)) return;
            if (EventRecords.TryGetValue(str, out var status) && status == 1)
            {
                Debug.Log("dnsdk: 预制体 " +str + " 事件已上报，不再触发上报！");
                Destroy(this);
                return;
            }
            if (!idRepeatReport)
            {
                EventRecords.Add(str, 1);
            }
            TjManager.Instance.TJCustomEvent(str);
            Destroy(this);
        }
    }
}
#endif

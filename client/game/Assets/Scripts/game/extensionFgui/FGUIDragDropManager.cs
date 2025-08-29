using System;
using System.Collections.Generic;
using C5;
using UnityEngine;

namespace FairyGUI
{
    /// <summary>
    /// Helper for drag and drop.
    /// 这是一个提供特殊拖放功能的功能类。与GObject.draggable不同，拖动开始后，他使用一个替代的图标作为拖动对象。
    /// 当玩家释放鼠标/手指，目标组件会发出一个onDrop事件。
    /// </summary>
    public class FGUIDragDropManager
    {
        private GComponent _agent;
        private object _sourceData;
        private GObject _source;

        private static FGUIDragDropManager _inst;
        public static FGUIDragDropManager inst
        {
            get
            {
                if (_inst == null)
                    _inst = new FGUIDragDropManager();
                return _inst;
            }
        }

        public FGUIDragDropManager()
        {
            
        }

        /// <summary>
        /// 初始化数据
        /// </summary>
        /// <param name="cb"></param>
        public void initData(Fun<GComponent> cb)
        {
            _agent = cb?.Invoke();
            _agent.gameObjectName = "DragDropAgent";
            _agent.SetHome(GRoot.inst);
            _agent.touchable = false;//important
            _agent.draggable = true;
            _agent.SetSize(_agent.width, _agent.height);
            _agent.SetPivot(0.5f, 0.5f, true);
            _agent.sortingOrder = int.MaxValue;
            _agent.onDragEnd.Add(__dragEnd);
        }

        /// <summary>
        /// 源数据
        /// </summary>
        public object sourceData
        {
            get
            {
                return _sourceData;
            }
        }

        /// <summary>
        /// 拖动源
        /// </summary>
        public object source
        {
            get
            {
                return _source;
            }
        }
        


        /// <summary>
        /// 元数据类型转换
        /// </summary>
        /// <returns></returns>
        public StoneDragParam sourceDataAsStoneDrapParam()
        {
            return sourceData as StoneDragParam;
        }
        

        
        /// <summary>
        /// Loader object for real dragging.
        /// 用于实际拖动的Loader对象。你可以根据实际情况设置loader的大小，对齐等。
        /// </summary>
        public GComponent dragAgent
        {
            get { return _agent; }
        }

        /// <summary>
        /// Is dragging?
        /// 返回当前是否正在拖动。
        /// </summary>
        public bool dragging
        {
            get { return _agent != null && _agent.parent != null; }
        }

        /// <summary>
        /// Start dragging.
        /// 开始拖动。
        /// </summary>
        /// <param name="source">Source object. This is the object which initiated the dragging.</param>
        /// <param name="icon">Icon to be used as the dragging sign.</param>
        /// <param name="sourceData">Custom data. You can get it in the onDrop event data.</param>
        /// <param name="touchPointID">Copy the touchId from InputEvent to here, if has one.</param>
        public void StartDrag(GObject source, Action refreshUI, object sourceData, int touchPointID = -1)
        {
            if (_agent.parent != null)
                return;

            refreshUI?.Invoke();
            _sourceData = sourceData;
            _source = source;
            GRoot.inst.AddChild(_agent);
            _agent.xy = GRoot.inst.GlobalToLocal(Stage.inst.GetTouchPosition(touchPointID));
            _agent.StartDrag(touchPointID);
        }

        /// <summary>
        /// Cancel dragging.
        /// 取消拖动。
        /// </summary>
        public void Cancel()
        {
            if (_agent.parent != null)
            {
                _agent.StopDrag();
                GRoot.inst.RemoveChild(_agent);
                _sourceData = null;
            }
        }

        private void __dragEnd(EventContext evt)
        {
            if (_agent.parent == null) //cancelled
                return;

            GRoot.inst.RemoveChild(_agent);

            object sourceData = _sourceData;
            GObject source = _source;
            _sourceData = null;
            _source = null;

            GObject obj = GRoot.inst.touchTarget;
            while (obj != null)
            {
                if (obj.hasEventListeners("onDrop"))
                {
                    obj.RequestFocus();
                    obj.DispatchEvent("onDrop", sourceData, source);
                    return;
                }
                obj = obj.parent;
            }
        }
    }
    
    /// <summary>
    /// 宝石拖拽参数
    /// </summary>
    public class StoneDragParam
    {
        // 宝石Id
        public int stoneId;

        // 槽位索引
        public int slotIndex;

        // 拖拽结束回调
        public Action<StoneDragParam> dropCb;
    }
}
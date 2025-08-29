using System;

namespace ByteDance.Union
{
    /// <summary>
    /// 买断防破解抽象接口
    /// </summary>
    public abstract class VAbsBuyout : IDisposable
    {

        /// <summary>
        /// demo 测试默认防破解提示不展示，需要手动开启。避免影响其他功能测试
        /// 仅作 Demo 测试使用，对于其他游戏此设置不生效，其他游戏正常展示防破解提示
        /// </summary>
        public abstract void SwitchBuyoutIntercept();

        /// <summary>
        /// 立即展示防破解提示弹窗
        /// 仅作 Demo 测试使用
        /// </summary>
        public abstract void TriggerBuyoutRemind();
        
        public abstract void Dispose();
    }
}
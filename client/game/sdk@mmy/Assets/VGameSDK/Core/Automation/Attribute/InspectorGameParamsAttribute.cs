using System;

namespace ByteDance.Union
{
    [AttributeUsage(AttributeTargets.Field)]
    public class InspectorGameParamsAttribute : Attribute
    {
        // 当前属性是面向哪个平台
        public readonly LGEditorPlatformType PlatformType;

        // 当前属性隶属于哪个组件
        public readonly LGEditorComponentType ComponentType;

        // 当前属性在面板中显示的名字
        public readonly string InspectorPropertyLabel;

        // 参数在目标平台中对应的key
        public readonly string TargetPlatformParameterKey;

        // tip
        public readonly string Tip;

        // 当前属性是否为控制开关，控制其他参数在面板中展示或隐藏
        public readonly bool IsControllerSwitch;

        // 具体平台参数的属性注解
        public InspectorGameParamsAttribute(
            LGEditorPlatformType platformType,
            LGEditorComponentType componentType,
            string inspectorPropertyLabel,
            string targetPlatformParameterKey = "",
            bool isControllerSwitch = false,
            string tip = null)
        {
            this.PlatformType = platformType;
            this.ComponentType = componentType;
            this.InspectorPropertyLabel = inspectorPropertyLabel;
            this.TargetPlatformParameterKey = targetPlatformParameterKey;
            this.IsControllerSwitch = isControllerSwitch;
            this.Tip = tip;
        }
    }
}
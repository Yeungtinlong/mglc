using System;
using System.Reflection;
using UnityEditor;
using UnityEngine;

#if UNITY_EDITOR
namespace ByteDance.Union
{
    public abstract class BaseParamsInspector<T> : Editor
        where T : class
    {
        // 通用标签间的间距
        private const float COMMON_SPACE = 13f;

        // 最大间距
        private const float MAX_SPACE = 25f;

        // 目标对象
        protected T mTargetObject;

        // 字段值改变
        protected Action<string, object> FieldValueChangeListener;

        /// <summary>
        /// 绘制参数面板.
        /// </summary>
        protected abstract void DrawInspector();

        /// <summary>
        /// 系统会回调此方法.
        /// </summary>
        public override void OnInspectorGUI()
        {
            this.mTargetObject = this.target as T;

            // 绘制整体带边框UI
            this.BeginDrawVerticalBox();

            // 交给子类去绘制
            this.DrawInspector();

            // 整体边框绘制结束
            this.EndDrawVerticalBox();
        }

        /// <summary>
        /// 开始绘制垂直方向Box.
        /// </summary>
        protected void BeginDrawVerticalBox()
        {
            EditorGUILayout.BeginVertical("Box", GUILayout.ExpandWidth(true));
        }

        /// <summary>
        /// 结束绘制垂直方向Box.
        /// </summary>
        protected void EndDrawVerticalBox()
        {
            EditorGUILayout.EndVertical();
        }


        // 绘制1级标题
        protected void DrawH1Title(string title)
        {
            DrawAreaTitle(title, Color.yellow, TextAnchor.MiddleCenter, 20);
        }

        // 绘制2级标题
        protected void DrawH2Title(string title)
        {
            DrawAreaTitle(title, Color.cyan, TextAnchor.MiddleLeft, 16);
        }

        // 绘制3级标题
        protected void DrawH3Title(string title)
        {
            DrawAreaTitle(title, Color.magenta, TextAnchor.MiddleLeft, 16);
        }

        /// <summary>
        /// 绘制标题区域.
        /// </summary>
        /// <param name="title">标题.</param>
        /// <param name="color">字体颜色.</param>
        /// <param name="textAnchor">对齐方式.</param>
        /// <param name="fontSize">字体大小.</param>
        private static void DrawAreaTitle(string title, Color color, TextAnchor textAnchor, int fontSize)
        {
            EditorGUILayout.BeginVertical();
            DrawVerticalSpace(MAX_SPACE);

            var guiStyle = new GUIStyle();
            guiStyle.fontSize = fontSize;
            guiStyle.normal.textColor = color;
            guiStyle.alignment = textAnchor;
            EditorGUILayout.TextArea(title, guiStyle);
            EditorGUILayout.EndVertical();
            DrawVerticalSpace(COMMON_SPACE);
        }

        /// <summary>
        /// 绘制文本框控件.
        /// </summary>
        /// <param name="labelName">标签名称.</param>
        /// <param name="fieldName">字段名称.</param>
        protected void DrawTextArea(string labelName, string fieldName)
        {
            // 读取字段中设置的文本
            var text = this.getFieldValue(this.mTargetObject, fieldName) as string;

            var oldText = text;

            EditorGUILayout.BeginHorizontal();

            // 绘制标签名称
            EditorGUILayout.LabelField(new GUIContent(labelName));

            // 监听文本改变，同时设置到目标对象中
            EditorGUI.BeginChangeCheck();
            text = EditorGUILayout.DelayedTextField(text);
            var change = EditorGUI.EndChangeCheck() && text != oldText;
            if (change)
            {
                this.NotifyFeildValueChange(fieldName, text);
            }

            // 绘制结束标记
            EditorGUILayout.EndHorizontal();
            DrawVerticalSpace(COMMON_SPACE);
        }

        /// <summary>
        /// 绘制label
        /// </summary>
        /// <param name="labelName"></param>
        /// <param name="fieldName"></param>
        protected void DrawLabel(string title, string content,string tip)
        {
            if (!string.IsNullOrEmpty(tip))
                EditorGUILayout.HelpBox(tip,MessageType.Info);
            
            EditorGUILayout.BeginHorizontal();
            EditorGUILayout.PrefixLabel(title);
            GUILayoutOption option = GUILayout.Height(MAX_SPACE);
            EditorGUILayout.SelectableLabel(content,option);
            EditorGUILayout.EndHorizontal();
            DrawVerticalSpace(COMMON_SPACE);
        }

        /// <summary>
        /// 绘制开关类型控件.
        /// </summary>
        /// <param name="labelName">标签名称.</param>
        /// <param name="fieldName">字段名称.</param>
        protected void DrawToggle(
            string labelName, string fieldName)
        {
            var value = (bool) this.getFieldValue(this.mTargetObject, fieldName);
            var oldValue = value;

            EditorGUILayout.BeginHorizontal();

            // 监听开关状态改变，同时设置到目标对象中
            EditorGUI.BeginChangeCheck();

            value = EditorGUILayout.Toggle(new GUIContent(labelName), value);
            var change = EditorGUI.EndChangeCheck() && oldValue != value;
            if (change)
            {
                this.NotifyFeildValueChange(fieldName, value);
            }

            EditorGUILayout.EndHorizontal();
            DrawVerticalSpace(COMMON_SPACE);
        }


        /// <summary>
        /// 绘制枚举类型选择框.
        /// </summary>
        /// <param name="labelName">标签名称.</param>
        /// <param name="fieldName">字段名称.</param>
        protected void DrawEnumPopup(string labelName, string fieldName)
        {
            var value = (Enum) this.getFieldValue(this.mTargetObject, fieldName);

            var oldValue = value;

            EditorGUILayout.BeginHorizontal();

            EditorGUI.BeginChangeCheck();

            value = EditorGUILayout.EnumPopup(labelName, value);

            var change = EditorGUI.EndChangeCheck() && !Equals(value, oldValue);

            if (change)
            {
                this.NotifyFeildValueChange(fieldName, value);
            }

            EditorGUILayout.EndHorizontal();
            DrawVerticalSpace(COMMON_SPACE);
        }

        /// <summary>
        /// 绘制垂直方向间距.
        /// </summary>
        /// <param name="pixels">间距.</param>
        private static void DrawVerticalSpace(float pixels)
        {
            GUILayout.Space(pixels);
        }

        private void NotifyFeildValueChange(string fieldName, object value)
        {
            this.FieldValueChangeListener?.Invoke(fieldName, value);
        }

        /// <summary>
        /// 获取字段信息.
        /// </summary>
        /// <param name="t">目标对象.</param>
        /// <param name="fieldName">字段名称.</param>
        /// <returns>字段信息.</returns>
        protected FieldInfo GetFieldInfo(T t, string fieldName)
        {
            if (t == null)
            {
                Log.E("target object is null.");
                return null;
            }

            if (string.IsNullOrEmpty(fieldName))
            {
                Log.E(t.GetType() + " is null.");
                return null;
            }

            var type = t.GetType();
            var myFieldInfo = type.GetField(fieldName);
            return myFieldInfo;
        }

        /// <summary>
        /// 读取对象中字段的值.
        /// </summary>
        /// <param name="t">目标对象.</param>
        /// <param name="fieldName">字段名称.</param>
        /// <returns>字段对应的值.</returns>
        private object getFieldValue(T t, string fieldName)
        {
            var fieldInfo = this.GetFieldInfo(t, fieldName);
            return fieldInfo != null ? fieldInfo.GetValue(this.mTargetObject) : null;
        }

        /// <summary>
        /// 刷新目标对象中字段的值.
        /// </summary>
        /// <param name="obj">目标对象.</param>
        /// <param name="fieldName">字段名.</param>
        /// <param name="value">字段值.</param>
        protected void RefreshFieldValue(T obj, string fieldName, object value)
        {
            var fieldInfo = this.GetFieldInfo(obj, fieldName);
            if (fieldInfo != null)
            {
                fieldInfo.SetValue(obj, value);
            }
        }
    }
}
#endif
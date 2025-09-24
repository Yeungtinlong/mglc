using UnityEngine;
using UnityEditor;

[CustomEditor(typeof(ShapeUI))]
public class ShapeUIEditor : Editor
{
    public override void OnInspectorGUI()
    {
        ShapeUI shapeUI = (ShapeUI)target;
        
        // 绘制默认的序列化字段
        serializedObject.Update();
        
        // 绘制 shapeType 字段
        EditorGUILayout.PropertyField(serializedObject.FindProperty("shapeType"));
        
        // 根据 shapeType 的值决定是否显示 pathNum 字段
        if (shapeUI.shapeType == ColliderShapeType.CIRCLE)
        {
            EditorGUILayout.PropertyField(serializedObject.FindProperty("radius"));
        }
        else if (shapeUI.shapeType == ColliderShapeType.RECT)
        {
            EditorGUILayout.PropertyField(serializedObject.FindProperty("width"));
            EditorGUILayout.PropertyField(serializedObject.FindProperty("height"));
        }
        serializedObject.ApplyModifiedProperties();
    }
}
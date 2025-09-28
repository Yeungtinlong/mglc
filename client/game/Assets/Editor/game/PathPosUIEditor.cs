using UnityEngine;
using UnityEditor;

[CustomEditor(typeof(PathPosUI))]
public class PathPosUIEditor : Editor
{
    public override void OnInspectorGUI()
    {
        PathPosUI pathPosUI = (PathPosUI)target;
        
        // 绘制默认的序列化字段
        serializedObject.Update();
        
        // 绘制 dir 字段
        EditorGUILayout.PropertyField(serializedObject.FindProperty("dir"));
        
        // 绘制 nextPosObj 字段
        EditorGUILayout.PropertyField(serializedObject.FindProperty("nextPosObj"));
        
        // 绘制 isEntryPos 字段
        EditorGUILayout.PropertyField(serializedObject.FindProperty("isEntryPos"));
        
        // 是否可被攻击
        EditorGUILayout.PropertyField(serializedObject.FindProperty("isEntryTrain"));
        
        // 根据 isEntryPos 的值决定是否显示 pathNum 字段
        if (pathPosUI.isEntryPos)
        {
            EditorGUILayout.PropertyField(serializedObject.FindProperty("pathNum"));
        }

        serializedObject.ApplyModifiedProperties();
    }
}
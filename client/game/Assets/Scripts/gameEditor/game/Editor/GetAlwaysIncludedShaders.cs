

using System.Collections.Generic;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;

public class GetAlwaysIncludedShaders : Editor//Window
{
    [MenuItem("Shine/tools/查询未添加到PlayerSetting的shader", false, 99)]
    public static void getAlwaysIncludedShaders()
    {
        //获取PlayerSetting的shader的列表
        List<Shader> haveShaderList = new List<Shader>();
        SerializedObject graphicsSettings = new SerializedObject(GraphicsSettings.GetGraphicsSettings());

        SerializedProperty alwaysIncludedShaders = graphicsSettings.FindProperty("m_AlwaysIncludedShaders");
        if (alwaysIncludedShaders != null)
        {
            for (int i = 0; i < alwaysIncludedShaders.arraySize; i++)
            {
                SerializedProperty shaderProp = alwaysIncludedShaders.GetArrayElementAtIndex(i);
                Shader shader = shaderProp.objectReferenceValue as Shader;
                if (shader != null)
                {
                    haveShaderList.Add(shader);
                }
            }
        }

        List<Material> notHaveList = new List<Material>();

        //获取游戏内的所有材质
        string[] allMaterialGuids = AssetDatabase.FindAssets("t:Material");
        
        foreach (string guid in allMaterialGuids)
        {
            string path = AssetDatabase.GUIDToAssetPath(guid);
            Material material = AssetDatabase.LoadAssetAtPath<Material>(path);
            
            if (material != null)
            {
                Shader shader = material.shader;
                bool isHave = false;
                for (int i = 0; i < haveShaderList.Count; i++)
                {
                    if (shader == haveShaderList[i])
                    {
                        isHave = true;
                        break;
                    }
                }

                if (!isHave)
                {
                    for (int i = 0; i < notHaveList.Count; i++)
                    {
                        if (notHaveList[i].shader == material.shader)
                        {
                            isHave = true;
                            break;
                        }
                    }

                    if (!isHave)//不在PlayerSetting的shader
                    {
                        notHaveList.Add(material);
                        Debug.Log("Material: " + material.name + ", Shader: " + shader.name);
                    }
                }
            }
        }
        
        
        
        
        

    }
}
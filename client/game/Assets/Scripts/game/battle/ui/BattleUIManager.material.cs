using UnityEngine;

public partial class BattleUIManager
{
    [Header("材质")]
    [Tooltip("BOSS红色材质")]
    public Material bossRedSpriteMaterial;

    [HideInInspector] 
    public Material defaultSpriteMaterial;

    /// <summary>
    /// 初始化默认材质
    /// </summary>
    public void initDefaultMaterial()
    {
        Shader spriteShader = Shader.Find("Sprites/Default");
        if (spriteShader != null)
        {
            Material defaultSpriteMaterial = new Material(spriteShader);
            defaultSpriteMaterial.name = "Sprite-Default-Material";
            this.defaultSpriteMaterial = defaultSpriteMaterial;
        }
    }

    /// <summary>
    /// 获取怪物材质
    /// </summary>
    public Material getMonsterMaterial(bool isBoss)
    {
        return isBoss ? bossRedSpriteMaterial : defaultSpriteMaterial;
    }
}
using ShineEngine;
using UnityEngine;

[Hotfix]
public class GGameFactoryControl: GameFactoryControl {
	public override GameApp createGameApp()
	{
		return new GGameApp();
	}

	public override ConfigReadData createConfigReadData()
	{
		return new GConfigReadData();
	}

	public override GameControl createGameMainControl()
	{
		return new GGameControl();
	}
	
	public override RealNameControl createRealNameControl()
	{
		return new GRealNameControl();
	}

	public override KeyboardControl createKeyboardControl()
	{
		return new GKeyboardControl();
	}

	public override Player createPlayer()
	{
		return new GPlayer();
	}

	public override FGUIControl createFGUIControl()
	{
		return new GFGUIControl();
	}
	
	public override DataControl createDataControl()
	{
		return new GDataControl();
	}
	
	public override ConfigControl createConfigControl()
	{
		return new GConfigControl();
	}
	
	public override CloudSaveControl createCloudSaveControl()
	{
		return new GCloudSaveControl();
	}
	
	public override AdControl createAdControl()
	{
		return new GAdControl();
	}
	
	public override BaseServer createGameServer()
	{
		return new GameServer();
	}
	
	public override GameLoginServerControl createGamelogin()
	{
		return new GGameLoginServerControl();
	}

	public override GameOfflineControl createGameOfflineControl()
	{
		return new GGameOfflineControl();
	}
	
	public override ServerDataControl createServerDataControl()
	{
		return new GServerDataControl();
	}
	
}

using System;
using ShineEngine;

public class GDataControl : DataControl
{
	public override void onRegistDataCreator()
	{
		base.onRegistDataCreator();
		// start auto gen...
		registData(EnumDY.user,DYUserData.create);
		registData(EnumDY.battle,DYBattleData.create);
		registData(EnumDY.redPoint,DYRedPointData.create);
// end auto gen...
}
}
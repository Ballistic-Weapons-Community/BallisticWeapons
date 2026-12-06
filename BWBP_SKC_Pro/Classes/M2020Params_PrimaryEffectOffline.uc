//=============================================================================
// M2020Params_PrimaryEffectOffline.
//
// The values most M2020 PrimaryEffectParamsOffline blocks share (4 blocks in Classic, Realistic).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M2020Params_PrimaryEffectOffline extends InstantEffectParams;

defaultproperties
{
	DecayRange=(Min=0.0,Max=0.0)
	HeadMult=2.2
	DamageType=Class'BWBP_SKC_Pro.DT_M2020Off';
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_M2020HeadOff';
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_M2020Off';
	bPenetrate=True
	PDamageFactor=0.600000
	WallPDamageFactor=0.400000
	FlashScaleFactor=1.000000
	Chaos=-1.0
	Inaccuracy=(X=1,Y=1)
	BotRefireRate=0.900000
	WarnTargetPct=0.100000
}

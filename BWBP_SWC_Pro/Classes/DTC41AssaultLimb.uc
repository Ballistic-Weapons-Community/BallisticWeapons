// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=8be498f6e523
//=============================================================================
// DTC41AssaultLimb.
//
// DamageType for the C41 assault rifle primary fire
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTC41AssaultLimb extends DT_BWBullet;
defaultproperties
{
	DeathStrings(0)="%o was gunned down by %k with the C41."
	DeathStrings(1)="%o's foot was shot to ribbons by %k's C41."
	DeathStrings(2)="%k shot %o's kneecaps off with C41."
	DeathStrings(3)="%k reduced %o's arms to nothing with the C41."
	WeaponClass=Class'BWBP_SWC_Pro.C41AssaultRifle'
	DeathString="%o was gunned down by %k with the C41."
	FemaleSuicide="%o nailed herself with the C41."
	MaleSuicide="%o nailed himself with the C41."
	bFastInstantHit=True
	GibPerterbation=0.100000
	KDamageImpulse=3000.000000
	VehicleDamageScaling=0.650000
}

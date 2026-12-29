// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=d59b32b9e617
//=============================================================================
// DTC41Assault.
//
// DamageType for the C41 assault rifle primary fire
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTC41Assault extends DT_BWBullet;
defaultproperties
{
	DeathStrings(0)="%k eliminated %o with the C41."
	DeathStrings(1)="%o was drilled by %k's C41."
	DeathStrings(2)="%k purified %o with C41 rounds."
	WeaponClass=Class'BWBP_SWC_Pro.C41AssaultRifle'
	DeathString="%k eliminated %o with the C41."
	FemaleSuicide="%o nailed herself with the C41."
	MaleSuicide="%o nailed himself with the C41."
	bFastInstantHit=True
	GibPerterbation=0.100000
	KDamageImpulse=3000.000000
	VehicleDamageScaling=0.650000
}

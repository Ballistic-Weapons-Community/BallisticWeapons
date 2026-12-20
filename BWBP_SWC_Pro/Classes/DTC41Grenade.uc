// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=1bb7d3d31e3f
//=============================================================================
// DTC41Grenade.
//
// Damage type for the M900 grenade fired from the C41
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTC41Grenade extends DT_BWExplode;
defaultproperties
{
	DeathStrings(0)="%o was tagged by %k's C41 Grenade."
	DeathStrings(1)="%o was playing with %k's live C41 Grenade."
	WeaponClass=Class'BWBP_SWC_Pro.C41AssaultRifle'
	DeathString="%o was tagged by %k's C41 Grenade."
	FemaleSuicide="%o tagged herself with her own grenade."
	MaleSuicide="%o tagged himself with his own grenade."
	bDelayedDamage=True
	VehicleDamageScaling=2.000000
}

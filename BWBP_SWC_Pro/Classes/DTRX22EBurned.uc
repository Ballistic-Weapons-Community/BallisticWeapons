// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=03e87b379abd
//=============================================================================
// DTRX22ABurned.
//
// Damage type for RX22A primary fire spray
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class DTRX22EBurned extends DT_BWFire;
defaultproperties
{
	DeathStrings(0)="%k sprayed %o with fire."
	DeathStrings(1)="%k's RX22E seared the flesh off %o."
	DeathStrings(2)="%o was torched to a crisp by %k's flame-thrower."
	DeathStrings(3)="%o got cooked alive by %k's RX22E."
	DeathStrings(4)="%k poured fire all over %o's screaming figure."
	WeaponClass=Class'BWBP_SWC_Pro.RX22EFlamer'
	DeathString="%k sprayed %o with fire."
	FemaleSuicide="%o burned herself."
	MaleSuicide="%o burned himself."
	bDelayedDamage=True
	KDamageImpulse=2000.000000
	VehicleDamageScaling=0.400000
}

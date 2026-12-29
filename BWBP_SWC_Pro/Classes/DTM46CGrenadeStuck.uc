// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=2258788812c0
//=============================================================================
// DTM46GrenadeStuck.
//
// Damage type for the M46 Proximity Mine that gets stuck to a player and blows him up!..
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class DTM46CGrenadeStuck extends DT_BWExplode;
defaultproperties
{
	DeathStrings(0)="%k's sticky M46C grenade got stuck to a sticky %o."
	DeathStrings(1)="%o got intertwined with %k's proximity grenade."
	DeathStrings(2)="%k's proximity grenade got latched onto %o's flapping ear."
	WeaponClass=Class'BWBP_SWC_Pro.M46CAssaultRifle'
	DeathString="%k's sticky M46C grenade got stuck to a sticky %o."
	FemaleSuicide="%o tried frantically to remove her own M46C prox grenade from her clothes, and failed."
	MaleSuicide="%o tried frantically to remove his own M46C prox grenade from his clothes, and failed."
	bDelayedDamage=True
	VehicleDamageScaling=2.000000
}

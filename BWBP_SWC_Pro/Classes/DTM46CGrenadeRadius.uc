// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=21ae83975dfc
//=============================================================================
// DTM46GrenadeRadius.
//
// Damage type for the Proximity Grenade fired from the M46
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class DTM46CGrenadeRadius extends DT_BWExplode;
defaultproperties
{
	DeathStrings(0)="%o wandered too close to %k's lurking M46C grenade."
	DeathStrings(1)="%k's waiting proximity grenade detonated %o's feet off."
	DeathStrings(2)="%o lost %vh mind and ran at %k's prox grenade and promptly blew up."
	WeaponClass=Class'BWBP_SWC_Pro.M46CAssaultRifle'
	DeathString="%o wandered too close to %k's lurking M46C grenade."
	FemaleSuicide="%o thought she'd make sure her M46C grenade was armed one last time."
	MaleSuicide="%o thought he'd make sure his M46C grenade was armed one last time."
	bDelayedDamage=True
	VehicleDamageScaling=1.500000
}

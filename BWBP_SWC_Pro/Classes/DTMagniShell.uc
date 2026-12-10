// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=b2c548d5b317
//=============================================================================
// DTG5Mortar.
//
// DamageType for the G5 Bazooka mortar rockets
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTMagniShell extends DT_BWExplode;
defaultproperties
{
	DeathStrings(0)="%o caught %k's Magni shell."
	DeathStrings(1)="%k's Magni shell took %o to Valhalla."
	DeathStrings(2)="%o took an express trip to hell thanks to %k's Magni shell."
	WeaponClass=Class'BWBP_SWC_Pro.MagniCannon'
	DeathString="%o caught %k's M590 shell."
	FemaleSuicide="%o caught one of her own M590 shells."
	MaleSuicide="%o caught one of his own M590 shells."
	bDelayedDamage=True
	GibPerterbation=0.800000
}

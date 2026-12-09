// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=7f278562ee86
//=============================================================================
// DTM46Assault.
//
// DamageType for the M46 assault rifle primary fire
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class DTM46CAssault extends DT_BWBullet;
defaultproperties
{
	DeathStrings(0)="%o was brutally gunned down by %k's rabid M46C assault rifle."
	DeathStrings(1)="%k's Jackal attacked and savaged a terrified %o with shiny silver teeth."
	DeathStrings(2)="%o got shredded by %k's M46C Jackal."
	DeathStrings(3)="%k pumped lead into %o with %kh M46C."
	WeaponClass=Class'BWBP_SWC_Pro.M46CAssaultRifle'
	DeathString="%o was brutally gunned down by %k's rabid M46C assault rifle."
	FemaleSuicide="%o's Jackal tore her to shreds."
	MaleSuicide="%o's Jackal tore him to shreds."
	bFastInstantHit=True
	GibPerterbation=0.100000
	KDamageImpulse=3000.000000
	VehicleDamageScaling=0.650000
}

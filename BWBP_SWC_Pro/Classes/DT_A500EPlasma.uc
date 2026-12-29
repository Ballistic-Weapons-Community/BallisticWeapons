// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=17bf5c432602
//=============================================================================
// DT_RSDarkPlasma.
//
// Damage for DarkStar plasma
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class DT_A500EPlasma extends DT_BWFire;
defaultproperties
{
	DeathStrings(0)="%k's Dragon breath obliterated %o."
	DeathStrings(1)="%o got caught in %k's Dragon ignited chemical blast."
	DeathStrings(2)="%o was seared raw by %k's Dragon."
	DeathStrings(3)="%o writhed in agony as %k's fire raged over %vh."
	DeathStrings(4)="%k poured fire all over %o's screaming figure."
	DamageDescription=",Flame,Hazard,NonSniper"
	WeaponClass=Class'BWBP_SWC_Pro.A500EDragon'
	DeathString="%k's ignited chemical spray obliterated %o."
	FemaleSuicide="%o seared herself raw."
	MaleSuicide="%o seared himself raw."
	bSkeletize=True
	bDelayedDamage=True
	KDamageImpulse=2000.000000
	VehicleDamageScaling=0.400000
}

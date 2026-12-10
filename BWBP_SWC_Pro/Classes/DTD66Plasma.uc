// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=e5536ebbf9d9
//=============================================================================
// DTE23Plasma.
//
// Damage type for E23 projectiles
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class DTD66Plasma extends DT_BWMiscDamage;
defaultproperties
{
	DeathStrings(0)="%k melted a burning hole through %o with the D66."
	DeathStrings(1)="%o begged for mercy before %ve was toasted by %k's D66 Plasma."
	DeathStrings(2)="Did %k fire five shots, or six? It didn't matter, he fried %o with %kh D66"
	DeathStrings(3)="%o was shown %k's Clint Eastwood impression."
	BloodManagerName="BallisticProV55.BloodMan_GRS9Laser"
	bIgniteFires=True
	DamageDescription=",Plasma,"
	bOnlySeverLimbs=True
	WeaponClass=Class'BWBP_SWC_Pro.D66Revolver'
	DeathString="%k melted a burning hole through %o with the D66 Revolver."
	FemaleSuicide="%o's D66 bit her in half."
	MaleSuicide="%o's D66 bit him in half."
	GibModifier=2.000000
	GibPerterbation=0.200000
	KDamageImpulse=1000.000000
	VehicleDamageScaling=0.750000
}

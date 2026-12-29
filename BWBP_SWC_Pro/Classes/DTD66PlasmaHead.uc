// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=48aed49d829f
//=============================================================================
// DTE23PlasmaHead.
//
// Damage type for E23 headshots
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class DTD66PlasmaHead extends DT_BWMiscDamage;
defaultproperties
{
	DeathStrings(0)="%k left %o stumped with %kh D66."
	DeathStrings(1)="%o's head was bitten off by %k's D66."
	DeathStrings(2)="%k scorched and roasted %o's tiny little head with the D66."
	BloodManagerName="BallisticProV55.BloodMan_GRS9Laser"
	bIgniteFires=True
	DamageDescription=",Plasma,"
	WeaponClass=Class'BWBP_SWC_Pro.D66Revolver'
	DeathString="%k left %o stumped with %kh D66."
	FemaleSuicide="%o stumped herself with the D66."
	MaleSuicide="%o stumped himself with the D66."
	bAlwaysSevers=True
	bSpecial=True
	GibPerterbation=0.200000
	KDamageImpulse=1000.000000
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=3797b56752a3
//=============================================================================
// DTVPRLaser.
//
// DT for VPR laser non-headshots
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA666Laser extends DT_BWMiscDamage;
defaultproperties
{
	DeathStrings(0)="%o was burnt in two by %k's sacred fire."
	DeathStrings(1)="%k's burning hot A666 laser surged through %o."
	DeathStrings(2)="%o flapped around as %k scorched %vm with %kh A666 laser."
	BloodManagerName="BallisticProV55.BloodMan_GRS9Laser"
	bIgniteFires=True
	DamageDescription=",Laser,"
	WeaponClass=Class'BWBP_SWC_Pro.A666Centipede'
	DeathString="%o was burnt in two by %k's sacred fire."
	FemaleSuicide="%o accidently scorched her own legs off with the A666 laser."
	MaleSuicide="%o accidently scorched his own legs off with the A666 laser."
	bInstantHit=True
	GibModifier=4.000000
	GibPerterbation=0.200000
	KDamageImpulse=1000.000000
}

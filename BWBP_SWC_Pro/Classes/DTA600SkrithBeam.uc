// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=63ef010b19fd
//=============================================================================
// DTA42SkrithBeam.
//
// Damage type for A42 beams
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA600SkrithBeam extends DT_BWMiscDamage;
defaultproperties
{
	DeathStrings(0)="%o was struck down by the hand of %k."
	BloodManagerName="BallisticProV55.BloodMan_A73Burn"
	DamageDescription=",Plasma,Laser,"
	WeaponClass=Class'BWBP_SWC_Pro.A600SkrithSniperRifle'
	DeathString="%k enlightened %o with A600 fire."
	FemaleSuicide="%o's A600 fused her into a corpse."
	MaleSuicide="%o's A600 fused him into a corpse."
	GibPerterbation=0.200000
	KDamageImpulse=1000.000000
}

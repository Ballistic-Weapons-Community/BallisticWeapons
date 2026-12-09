// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=47daa495ec37
//=============================================================================
// DTA73SkrithHead.
//
// Damage type for A73 headshots
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA74SkrithHead extends DT_BWMiscDamage;
defaultproperties
{
	DeathStrings(0)="%k burned a hole through %o with the A74."
	DeathStrings(1)="%o was scorched in half by %k's A74."
	DeathStrings(2)="%o saw the light of %k's A74."
	DeathStrings(3)="%k lit up %o with the A74."
	BloodManagerName="BallisticProV55.BloodMan_A73Burn"
	bIgniteFires=True
	DamageDescription=",Plasma,"
	WeaponClass=Class'BWBP_SWC_Pro.A74SkrithRifle'
	DeathString="%k burned a hole through %o with the A74."
	FemaleSuicide="%o's A74 turned on her."
	MaleSuicide="%o's A74 turned on him."
	bAlwaysSevers=True
	bSpecial=True
	GibPerterbation=0.200000
	KDamageImpulse=1000.000000
}

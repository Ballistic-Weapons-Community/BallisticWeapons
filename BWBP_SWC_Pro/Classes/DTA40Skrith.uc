// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=ee6002d228db
//=============================================================================
// DTA73Skrith.
//
// Damage type for A73 projectiles
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA40Skrith extends DT_BWMiscDamage;
defaultproperties
{
	DeathStrings(0)="%k burned a hole through %o with the A40."
	DeathStrings(1)="%o was scorched in half by %k's A40."
	DeathStrings(2)="%o saw the light of %k's A40."
	DeathStrings(3)="%k lit up %o with the A40."
	BloodManagerName="BallisticProV55.BloodMan_A73Burn"
	bIgniteFires=True
	DamageDescription=",Plasma,"
	bOnlySeverLimbs=True
	WeaponClass=Class'BWBP_SWC_Pro.A40SkrithPistol'
	DeathString="%k burned a hole through %o with the A40."
	FemaleSuicide="%o's A40 turned on her."
	MaleSuicide="%o's A40 turned on him."
	GibModifier=2.000000
	GibPerterbation=0.200000
	KDamageImpulse=1000.000000
	VehicleDamageScaling=0.750000
}

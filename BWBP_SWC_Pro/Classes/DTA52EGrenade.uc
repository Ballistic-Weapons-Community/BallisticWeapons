// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=e4a6508e57b2
//=============================================================================
// DTT10Grenade.
//
// Damage type for the T10 Grenade hit
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA52EGrenade extends DT_BWBlunt;
defaultproperties
{
	DeathStrings(0)="%k bounced a A52E off %o's head."
	BloodManagerName="BallisticProV55.BloodMan_BluntSmall"
	bDetonatesBombs=False
	DamageDescription=",Blunt,Hazard,"
	WeaponClass=Class'BWBP_SWC_Pro.A52EGrenade'
	DeathString="%k bounce a A52E off %o's head."
	FemaleSuicide="%o tripped on her own A52E."
	MaleSuicide="%o tripped on his own A52E."
	bDelayedDamage=True
	GibPerterbation=0.500000
	KDamageImpulse=20000.000000
}

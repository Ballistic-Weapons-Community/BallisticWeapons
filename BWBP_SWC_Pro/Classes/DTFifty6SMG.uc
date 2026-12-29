// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=0dbf82e6779b
//=============================================================================
// DTFifty9SMG.
//
// Damage type for the Fifty9 SMG
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class DTFifty6SMG extends DT_BWBullet;
defaultproperties
{
	DeathStrings(0)="%k went Fifty-6 on %o."
	DeathStrings(1)="%o was expunged by %k's Fifty-6."
	DeathStrings(2)="%k's Fifty-6 sunk a few rounds into %o."
	DeathStrings(3)="%o thrashed about as %k filled %vm with Fifty-6 rounds."
	EffectChance=0.500000
	WeaponClass=Class'BWBP_SWC_Pro.Fifty6MachinePistol'
	DeathString="%k went Fifty6 on %o."
	FemaleSuicide="%o Fifty-6ed herself."
	MaleSuicide="%o Fifty-6ed himself."
	bFastInstantHit=True
	VehicleDamageScaling=0.600000
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=65501a58caa1
//=============================================================================
// DTFifty9SMGHead.
//
// Damage type for the Fifty9 SMG Headshot
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class DTFifty6SMGHead extends DT_BWBullet;
defaultproperties
{
	bHeaddie=True
	DeathStrings(0)="%k Fifty-6ed %o's head."
	DeathStrings(1)="%o's head was put aside by %k's Fifty-6."
	DeathStrings(2)="%k's Fifty-6 shoved lead into %o's terrified face."
	DeathStrings(3)="%o's cranium blocked Fifty-6 rounds fired by %k."
	EffectChance=0.500000
	WeaponClass=Class'BWBP_SWC_Pro.Fifty6MachinePistol'
	DeathString="%k Fifty-6ed %o's head."
	FemaleSuicide="%o Fifty-6ed her head off."
	MaleSuicide="%o Fifty-6ed his head off."
	bFastInstantHit=True
	bAlwaysSevers=True
	bSpecial=True
	VehicleDamageScaling=1.250000
}

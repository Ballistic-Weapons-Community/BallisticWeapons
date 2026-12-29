// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=6ad45523944a
//=============================================================================
// DTSARRifle.
//
// Damage type for the CSAR74
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class DTCSARRifle extends DT_BWBullet;
defaultproperties
{
	DeathStrings(0)="%o's light was snuffed out by %k's CSAR74."
	DeathStrings(1)="%k tore through %o with %kh CSAR74."
	DeathStrings(2)="%k's CSAR74 riddled %o with holes."
	DeathStrings(3)="%k's CSAR74 consecrated it's way through %o."
	DeathStrings(4)="%k assaulted %o with %kh CSAR74."
	DeathStrings(5)="%k dispatched %o with CSAR74 rounds."
	DeathStrings(6)="%k's CSAR74 cleared the room %o was hiding in."
	EffectChance=0.500000
	WeaponClass=Class'BWBP_SWC_Pro.CSARAssaultRifle'
	DeathString="%o's light was snuffed out by %k's CSAR74."
	FemaleSuicide="%o consecrated herself."
	MaleSuicide="%o consecrated himself."
	bFastInstantHit=True
	VehicleDamageScaling=0.600000
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=5fc0ce6f14cd
//=============================================================================
// DT_RSBlackHoleSuck.
//
// Black hole suck damage
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class DT_A666BlackHoleSuck extends DT_BWExplode;


static function class<Effects> GetPawnDamageEffect( vector HitLocation, float Damage, vector Momentum, Pawn Victim, bool bLowDetail )
{
	if (PlayerController(Victim.Controller) != None)
		PlayerController(Victim.Controller).ClientFlash(default.FlashF, default.FlashV);
	return super.GetPawnDamageEffect(HitLocation, Damage, Momentum, Victim, bLowDetail);
}
defaultproperties
{
	FlashF=0.350000
	DeathStrings(0)="%o ran bravely into %k's black hole."
	FemaleSuicides(0)="%o ran screaming wildly into %k's black-hole."
	FemaleSuicides(1)="%o wondered idly into %k's deadly vortex."
	FemaleSuicides(2)="%o was hopelessly sucked into %k's dark maelstrom."
	FemaleSuicides(3)="%o foolishly got herself swept into %k's innocent black-hole."
	MaleSuicides(0)="%o ran screaming wildly into %k's black-hole."
	MaleSuicides(1)="%o wondered idly into %k's deadly vortex."
	MaleSuicides(2)="%o was hopelessly sucked into %k's dark maelstrom."
	MaleSuicides(3)="%o foolishly got himself swept into %k's innocent black-hole."
	WeaponClass=Class'BWBP_SWC_Pro.A666Centipede'
	DeathString="%o was swept into a black-hole"
	FemaleSuicide="%o wondered into a black hole."
	MaleSuicide="%o wondered into a black hole."
	GibModifier=1.500000
	VehicleDamageScaling=2.000000
	VehicleMomentumScaling=1.500000
}

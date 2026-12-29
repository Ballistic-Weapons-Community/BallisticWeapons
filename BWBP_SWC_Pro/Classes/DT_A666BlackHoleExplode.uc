// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=363364db6eab
//=============================================================================
// DT_RSBlackHoleExplode.
//
// Black hole explosion
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class DT_A666BlackHoleExplode extends DT_BWExplode;


static function class<Effects> GetPawnDamageEffect( vector HitLocation, float Damage, vector Momentum, Pawn Victim, bool bLowDetail )
{
	if (PlayerController(Victim.Controller) != None)
		PlayerController(Victim.Controller).ClientFlash(default.FlashF, default.FlashV);
	return super.GetPawnDamageEffect(HitLocation, Damage, Momentum, Victim, bLowDetail);
}
defaultproperties
{
	FlashF=0.350000
	DeathStrings(0)="%o was annihilated by %k's black-hole"
	FemaleSuicides(0)="%o was caught up in %k's exploding black hole."
	FemaleSuicides(1)="%o got blown into many tiny pieces by %k's vortex."
	FemaleSuicides(2)="%o found herself getting nebulised by %k's collapsing black-hole."
	MaleSuicides(0)="%o was caught up in %k's exploding black hole."
	MaleSuicides(1)="%o got blown into many tiny pieces by a vortex."
	MaleSuicides(2)="%o found himself getting nebulised by a collapsing black-hole."
	WeaponClass=Class'BWBP_SWC_Pro.A666Centipede'
	DeathString="%k fished %o out of the water with %kh lightning gun"
	FemaleSuicide="%o got torn to skinny ribbons by a black-hole."
	MaleSuicide="%o got torn to skinny ribbons by a black-hole"
	GibModifier=1.500000
	VehicleDamageScaling=2.000000
	VehicleMomentumScaling=1.500000
}

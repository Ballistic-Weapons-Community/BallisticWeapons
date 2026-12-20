// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=ad9b10d1bba3
//=============================================================================
// DTD49Revolver.
//
// Damage type for the D49 Revolver
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class DTD66Revolver extends DT_BWBullet;
defaultproperties
{
	DeathStrings(0)="%k dropped %o with %kh six shooter."
	DeathStrings(1)="%o was put down by a shot from %k's D66."
	DeathStrings(2)="%k drew %kh revolver and blew a hole in %o."
	DeathStrings(3)="%k shot %o like a dog."
	DeathStrings(4)="%k blasted %o to death as %vh tried to crawl away."
	DeathStrings(5)="%o was shot to the dirt by %k's magnum."
	WeaponClass=Class'BWBP_SWC_Pro.D66Revolver'
	DeathString="%k dropped %o with %kh six shooter."
	FemaleSuicide="%o shot herself in the foot."
	MaleSuicide="%o shot himself in the foot."
	VehicleDamageScaling=0.500000
}

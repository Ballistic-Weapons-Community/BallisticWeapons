// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=a049efed2956
//=============================================================================
// DTA909Blades.
//
// Damagetype for A909 Blades
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTAdrenShot extends DT_BWBlade;
defaultproperties
{
	DeathStrings(0)="%k did %kh best to remind %o how much needles hurt."
	DeathStrings(1)="%k stabbed %o to death in a crazed frenzy."
	DeathStrings(2)="%k poked %o to death."
	DeathStrings(3)="%o was stabbed by %k's AD-420 syringe."
	DeathStrings(4)="%k cruely exploited %o's fear of needles with %kh syringe."
	DamageDescription=",Stab,"
	WeaponClass=Class'BWBP_SWC_Pro.AdrenShot'
	DeathString="%k did %kh best to remind %o how much needles hurt."
	FemaleSuicide="%o stabbed herself with her syringe."
	MaleSuicide="%o stabbed himself with his syringe."
	bArmorStops=False
	bNeverSevers=True
	KDamageImpulse=1000.000000
	VehicleDamageScaling=0.500000
}

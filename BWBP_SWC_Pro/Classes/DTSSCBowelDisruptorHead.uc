// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=77119b6c2776
//=============================================================================
// DTA909Blades.
//
// Damagetype for A909 Blades
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTSSCBowelDisruptorHead extends DT_BWMiscDamage;
defaultproperties
{
	DeathStrings(0)="%k made %o's head explode."
	DeathStrings(1)="%k blew %o's mind - literally."
	DeathStrings(2)="%k turned %o's brains into a Scanners reference."
	DeathStrings(3)="%o was turned into a refernce to that one Michael Ironside movie by %k."
	DeathStrings(4)="%k gave %o the worst migrane ever."
	DamageDescription=",Special,Hazard,NoSniper"
	WeaponClass=Class'BWBP_SWC_Pro.SSCSoundBlaster'
	DeathString="%k did a %kh Scanners reenactment on %o."
	FemaleSuicide="%o killed herself with her SSC Sound Blaster."
	MaleSuicide="%o killed himself with his SSC Sound Blaster."
	bArmorStops=False
	bSpecial=True
	KDamageImpulse=1000.000000
	VehicleDamageScaling=0.500000
}

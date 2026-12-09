// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=b87b4568a8e8
//=============================================================================
// DTA909Blades.
//
// Damagetype for A909 Blades
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA999BladesNoCharge extends DT_BWBlade;
defaultproperties
{
	DeathStrings(0)="%k did %kh Skrith impression on %o."
	DeathStrings(1)="%k hacked %o to pieces in a wild frenzy."
	DeathStrings(2)="%k turned %o into sushi."
	DeathStrings(3)="%o was filleted by %k's A999 blades."
	DeathStrings(4)="%k savagely skinned %o with %kh Skrith Blades."
	DamageDescription=",Stab,Slash,"
	WeaponClass=Class'BWBP_SWC_Pro.A999SkrithBlades'
	DeathString="%k did %kh Skrith impression on %o."
	FemaleSuicide="%o stabbed herself with her A999 blades."
	MaleSuicide="%o stabbed himself with his A999 blades."
	bArmorStops=False
	bNeverSevers=True
	KDamageImpulse=1000.000000
	VehicleDamageScaling=0.500000
}

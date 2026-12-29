// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=3508921b06af
//=============================================================================
// DTA909Blades.
//
// Damagetype for A909 Blades
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTKnuckles extends DT_BWBlunt;
defaultproperties
{
	DeathStrings(0)="%k did %kh favorite workout routine on %o."
	DeathStrings(1)="%k punched %o to bits in a wild frenzy."
	DeathStrings(2)="%k turned %o into mush."
	DeathStrings(3)="%o was beaten by %k's knuckles."
	DeathStrings(4)="%k viciously beat %o to death with %kh knuckles."
	DamageDescription=",Blunt,Punch,"
	WeaponClass=Class'BWBP_SWC_Pro.KnucklesWeapon'
	DeathString="%k did %kh favorite workout routine on %o."
	FemaleSuicide="%o punched herself with her knuckles."
	MaleSuicide="%o punched himself with his knuckles."
	bArmorStops=False
	KDamageImpulse=1000.000000
	VehicleDamageScaling=0.500000
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=54683bbb3d73
//=============================================================================
// DTA62Stab.
//
// Damagetype for the A62 bayonette attack
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA62Stab extends DT_BWBlade;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
defaultproperties
{
	DeathStrings(0)="%o was impaled on the blades of %k's A62."
	DeathStrings(1)="%o was split like a pear by %k's A62 blades."
	DeathStrings(2)="%k skewered %o with the A62."
	DamageDescription=",Stab,"
	WeaponClass=Class'BWBP_SWC_Pro.A62SkrithStaff'
	DeathString="%o was impaled on the blades of %k's A62."
	FemaleSuicide="%o cut herself on her A62."
	MaleSuicide="%o cut himself on his A62."
	bArmorStops=False
	bNeverSevers=True
	PawnDamageSounds(0)=Sound'BW_Core_WeaponSound.A73.A73StabFlesh'
	KDamageImpulse=2000.000000
	VehicleDamageScaling=0.500000
}

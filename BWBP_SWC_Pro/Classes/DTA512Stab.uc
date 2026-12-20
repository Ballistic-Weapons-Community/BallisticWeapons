// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=4caae5b17eb1
//=============================================================================
// DTA73Stab.
//
// Damagetype for the A73 bayonette attack
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA512Stab extends DT_BWBlade;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
defaultproperties
{
	DeathStrings(0)="%o was impaled on the blades of %k's A512."
	DeathStrings(1)="%o was split like a pear by %k's A512 blades."
	DeathStrings(2)="%k skewered %o with the A512."
	DamageDescription=",Stab,"
	WeaponClass=Class'BWBP_SWC_Pro.A512SkrithAcidPistol'
	DeathString="%o was impaled on the blades of %k's A512."
	FemaleSuicide="%o cut herself on her A512."
	MaleSuicide="%o cut himself on his A512."
	bArmorStops=False
	bNeverSevers=True
	PawnDamageSounds(0)=Sound'BW_Core_WeaponSound.A73.A73StabFlesh'
	KDamageImpulse=2000.000000
	VehicleDamageScaling=0.500000
}

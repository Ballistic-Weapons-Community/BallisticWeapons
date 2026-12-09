// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=c72214fcb816
//=============================================================================
// DTA73StabLimb.
//
// Damagetype for the A73 bayonette attack to limbs
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA512StabLimb extends DT_BWBlade;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
defaultproperties
{
	DeathStrings(0)="%o almost fended off %k's A512 blades."
	DeathStrings(1)="%o tried to kick %k's A512 blades."
	DeathStrings(2)="%k rammed %kh A512 blades into %o's forearm."
	DamageDescription=",Stab,"
	WeaponClass=Class'BWBP_SWC_Pro.A512SkrithAcidPistol'
	DeathString="%o alost fended off %k's A512 blades."
	FemaleSuicide="%o cut herself on her A512."
	MaleSuicide="%o cut himself on his A512."
	bArmorStops=False
	PawnDamageSounds(0)=Sound'BW_Core_WeaponSound.A73.A73StabFlesh'
	KDamageImpulse=2000.000000
}

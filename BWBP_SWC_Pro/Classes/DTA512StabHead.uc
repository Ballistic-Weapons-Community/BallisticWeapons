// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=678602a4ed5c
//=============================================================================
// DTA73StabHead.
//
// Damagetype for the A73 bayonette attack
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA512StabHead extends DT_BWBlade;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
defaultproperties
{
	DeathStrings(0)="%k rammed the blades of the A512 into %o's head."
	DeathStrings(1)="%o was jabbed in the jaw by %k's A512."
	DeathStrings(2)="%o tried to chew on %k's A512."
	DamageDescription=",Stab,"
	WeaponClass=Class'BWBP_SWC_Pro.A512SkrithAcidPistol'
	DeathString="%k rammed the blades of the A512 into %o's head."
	FemaleSuicide="%o sliced her own head in half with the A512."
	MaleSuicide="%o sliced his own head in half with the A512."
	bArmorStops=False
	bAlwaysSevers=True
	bSpecial=True
	PawnDamageSounds(0)=Sound'BW_Core_WeaponSound.A73.A73StabFlesh'
	KDamageImpulse=2000.000000
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=c478159f6385
//=============================================================================
// DT_RSDeathBall.
//
// Damage for Dark/Nova deathball
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class DT_A666DeathBall extends DT_BWExplode;
defaultproperties
{
	DeathStrings(0)="%o was blown to pieces by %k's Deathball."
	DeathStrings(1)="%k's deathball completely devastated %o."
	DeathStrings(2)="%o couldn't scamper away from the might of %k's deathball."
	WeaponClass=Class'BWBP_SWC_Pro.A666Centipede'
	DeathString="%o was blown to pieces by %k's Deathball."
	FemaleSuicide="%o splattered the walls with her gibs using a Deathball."
	MaleSuicide="%o splattered the walls with his gibs using a Deathball."
	bDelayedDamage=True
	VehicleDamageScaling=2.000000
	VehicleMomentumScaling=1.500000
}

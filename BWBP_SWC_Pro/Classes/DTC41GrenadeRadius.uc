// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=a24e92d040c8
//=============================================================================
// DTC41GrenadeRadius.
//
// Damage type for the C41 grenade fired from the C41
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTC41GrenadeRadius extends DT_BWExplode;
defaultproperties
{
	DeathStrings(0)="%o lost a few teeth to %k's C41 Grenade."
	DeathStrings(1)="%k's C41 Grenade turned %o into chunky red ash."
	DeathStrings(2)="%o found %k's C41 Grenade."
	WeaponClass=Class'BWBP_SWC_Pro.C41AssaultRifle'
	DeathString="%o lost a few teeth to %k's C41 Grenade."
	FemaleSuicide="%o found one of her C41 grenades."
	MaleSuicide="%o found one of his C41 grenades."
	bDelayedDamage=True
	VehicleDamageScaling=2.000000
}

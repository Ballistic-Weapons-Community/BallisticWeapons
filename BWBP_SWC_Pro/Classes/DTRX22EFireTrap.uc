// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=107a45d9b96b
//=============================================================================
// DTRX22AFireTrap.
//
// Damage type for RX22A surface fires
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class DTRX22EFireTrap extends DT_BWFire;
defaultproperties
{
	DeathStrings(0)="%o swam in %k's fire."
	DeathStrings(1)="%k's lurking fire found a victim in %o."
	DeathStrings(2)="%o foolishly stumbled into %k's raging inferno."
	DeathStrings(3)="%k left a fiery suprise for %o to find."
	BloodManagerName="BallisticProV55.BloodMan_FireExploded"
	bOnlySeverLimbs=True
	WeaponClass=Class'BWBP_SWC_Pro.RX22EFlamer'
	DeathString="%o swam in %k's fire."
	FemaleSuicide="%o ran into a fire."
	MaleSuicide="%o ran into a fire."
	bDelayedDamage=True
	KDamageImpulse=2000.000000
}

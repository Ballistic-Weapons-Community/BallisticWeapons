// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=5f0b801a276d
//=============================================================================
// DTRX22EImmolation.
//
// Damage type for players caught alight by the RX22E
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTRX22EImmolation extends DT_BWFire;

// Call this to do damage to something. This lets the damagetype modify the things if it needs to
static function Hurt (Actor Victim, float Damage, Pawn Instigator, vector HitLocation, vector Momentum, class<DamageType> DT)
{
	if (Victim != None)
		Victim.TakeDamage(Damage, Instigator, HitLocation, Momentum, DT);
}
defaultproperties
{
	DeathStrings(0)="%o was set ablaze by %k's RX22E."
	DeathStrings(1)="%o ran around in a ball of %k's flames."
	DeathStrings(2)="%o was immolated by %k's RX22E."
	DeathStrings(3)="%o couldn't get to a fire extinguiser before %k's fire finished %vm off."
	DeathStrings(4)="%o ran screaming for the water, but was overcome by %k's flames."
	FemaleSuicides(0)="%o ran around like a maniac in a ball of fire."
	FemaleSuicides(1)="%o did her flaming scarecrow impression."
	MaleSuicides(0)="%o ran around like a maniac in a ball of fire."
	MaleSuicides(1)="%o did his flaming scarecrow impression."
	WeaponClass=Class'BWBP_SWC_Pro.RX22EFlamer'
	DeathString="%o was set a blaze by %k's RX22E."
	FemaleSuicide="%o ran around like a maniac in a ball of fire."
	MaleSuicide="%o ran around like a maniac in a ball of fire."
	bSkeletize=True
	bDelayedDamage=True
	GibPerterbation=0.100000
	KDamageImpulse=200.000000
}

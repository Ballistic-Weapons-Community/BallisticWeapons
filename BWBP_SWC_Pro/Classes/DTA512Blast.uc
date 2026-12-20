// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=39d877a201f1
//=============================================================================
// DTA500Blast.
//
// Damage type for the A500 Blast projectiles.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA512Blast extends DT_BWMiscDamage;

var() float ArmorDrain;

// Call this to do damage to something. This lets the damagetype modify the things if it needs to
static function Hurt (Actor Victim, float Damage, Pawn Instigator, vector HitLocation, vector Momentum, class<DamageType> DT)
{
	local Armor BestArmor;

	Victim.TakeDamage(Damage, Instigator, HitLocation, Momentum, DT);

	// Do additional damage to armor..
	if(Pawn(Victim) != None)
	{
		//Should stop log warnings
		if(Pawn(Victim).Inventory != None)
		{
			BestArmor = Pawn(Victim).Inventory.PrioritizeArmor(Damage*Default.ArmorDrain,Default.Class,HitLocation);
			if(BestArmor != None)
				BestArmor.ArmorAbsorbDamage(Damage*Default.ArmorDrain,Default.Class,HitLocation);
		}
	}
}
defaultproperties
{
	ArmorDrain=0.300000
	DeathStrings(0)="%o was melted into a gooey mess by %k's A512 acid blast."
	DeathStrings(1)="%k acidified %o with the A512."
	DeathStrings(2)="%k's Cobra blast chewed up and spat out %o."
	DeathStrings(3)="%o got liquidised by %k's Skrith Cobra acid."
	DamageDescription=",Corrosive,Hazard,NonSniper,"
	WeaponClass=Class'BWBP_SWC_Pro.A512SkrithAcidPistol'
	DeathString="%o was melted into a gooey mess by %k's A512 acid blast."
	FemaleSuicide="%o melted herself with a face full of A512 acid."
	MaleSuicide="%o melted himself with a face full of A512 acid"
	bDelayedDamage=True
	VehicleDamageScaling=1.500000
}

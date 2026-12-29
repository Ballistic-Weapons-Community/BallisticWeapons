// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=dde3f4987d7b
//=============================================================================
// DTXMK5DartPoison.
//
// DamageType for the XMK5 dart poisoning
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class DTSSCPoison extends DT_BWMiscDamage;

// Plays a sound when this damage is done to pawns
// This is a hook for damage specific blood effects
static function class<Effects> GetPawnDamageEffect( vector HitLocation, float Damage, vector Momentum, Pawn Victim, bool bLowDetail )
{
 	if (xPawn(Victim) != None)
 	{
		if (default.PawnDamageSounds.Length > 0)
			Victim.PlaySound(default.PawnDamageSounds[Rand(default.PawnDamageSounds.Length)],,default.TransientSoundVolume,,default.TransientSoundRadius);
		if (default.EffectChance > 0 && default.EffectChance > FRand())
			DoBloodEffects(HitLocation, Damage, Momentum, Victim, bLowDetail);
	}
	return super.GetPawnDamageEffect(HitLocation, Damage, Momentum, Victim, bLowDetail);
}
defaultproperties
{
	DeathStrings(0)="%k's SSC Sound Blaster proved that %o was full of shit."
	DeathStrings(1)="%o's bowels evacuated themselves thanks to %k's SSC Sound Blaster."
	DeathStrings(2)="%k's Sound Blaster made %o die in humiliation and shame."
	DamageDescription=",Hazard,NonSniper,"
	WeaponClass=Class'BWBP_SWC_Pro.SSCSoundBlaster'
	DeathString="%k's SSC Sound Blaster sent %o to an agonizing, painful, and very smelly death."
	FemaleSuicide="%o hit herself with a sonic wave and subsequently pooped to death."
	MaleSuicide="%o hit himself with a sonic wave and subsequently pooped to death."
	bArmorStops=False
	bFastInstantHit=True
	bDirectDamage=True
	GibPerterbation=0.100000
	KDamageImpulse=3000.000000
	VehicleDamageScaling=0.650000
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=44d7132255c0
//=============================================================================
// DTXMK5DartPoison.
//
// DamageType for the XMK5 dart poisoning
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class DTB14R7Slower extends DT_BWMiscDamage;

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
	DeathStrings(0)="%k's neo-rubber bullets grew too big for %o to handle."
	DeathStrings(1)="%o's died from %k's neo-rubber bullets."
	DeathStrings(2)="%k's Blart made %o die slowly."
	DamageDescription=",Hazard,NonSniper,"
	WeaponClass=Class'BWBP_SWC_Pro.B14R7Pistol'
	DeathString="%k's Blart sent %o to a very slow death."
	FemaleSuicide="%o hit herself with a neo-rubber bullet and subsequently died."
	MaleSuicide="%o hit himself with a neo-rubber bullet and subsequently died."
	bArmorStops=False
	bFastInstantHit=True
	bDirectDamage=True
	GibPerterbation=0.100000
	KDamageImpulse=3000.000000
	VehicleDamageScaling=0.650000
}

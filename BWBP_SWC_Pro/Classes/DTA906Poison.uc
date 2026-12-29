// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=50d42877089b
//=============================================================================
// DTXMK5DartPoison.
//
// DamageType for the XMK5 dart poisoning
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA906Poison extends DT_BWMiscDamage;


// Apply motion blur - use a custom class to ignore settings
static function LocalHitEffects (Pawn Victim, name HitBone, vector HitLocation, vector HitRay, int Damage)
{
	local float ScaleFactor;

	if (/*default.bUseMotionBlur && */Victim.level.NetMode != NM_DedicatedServer && Victim.level.GetLocalPlayerController().ViewTarget == Victim /*Victim.IsLocallyControlled() PlayerController(Victim.Controller) != None*/ && Damage > default.MinMotionBlurDamage)
	{
		//log("Spawned blur");
		ScaleFactor = FMin(1.0, (Damage-default.MinMotionBlurDamage)/default.MotionBlurDamageRange);
		class'A906_MotionBlurActor'.static.DoMotionBlur(PlayerController(Victim.Controller), default.MotionBlurFactor * ScaleFactor, default.MotionBlurTime * ScaleFactor);
	}
}
defaultproperties
{
	DeathStrings(0)="%k's A906 blade poisoned %o to an agonizing death."
	DeathStrings(1)="%o suffered boils and poisoning from %k's poisoned blade."
	DeathStrings(2)="%k's blade poison eventually overcame %o's fragile constitution."
	DamageDescription=",Poison,GearSafe,NonSniper,"
	MinMotionBlurDamage=0.000000
	MotionBlurDamageRange=100.000000
	MotionBlurFactor=10.000000
	bUseMotionBlur=True
	WeaponClass=Class'BWBP_SWC_Pro.A906PoisonSkrithBlades'
	DeathString="%k's A906 Skrith blade poisoned %o to an agonizing death."
	FemaleSuicide="%o pricked herself with an A906 Skrith blade and was subsequently poisoned to death."
	MaleSuicide="%o pricked himself with an A906 Skrith Blade and was subsequently poisoned to death."
	bArmorStops=False
	bFastInstantHit=True
	bDirectDamage=True
	GibPerterbation=0.100000
	KDamageImpulse=3000.000000
	VehicleDamageScaling=0.650000
}

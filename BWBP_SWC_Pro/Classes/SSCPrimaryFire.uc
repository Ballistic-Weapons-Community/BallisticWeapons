// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=5811d1715426
//=============================================================================
// HVCMk9PrimaryFire.
//
// A short range, low damage instant fire that uses s special way of detecting
// enemies. Instead of traces, this finds all colliding, damageable actors
// that withing a certain radius, visible and inside a limited field infront
// of the instigator.
// Applies kick in a way that forces enemies towards a point where the player
// is aiming. This allows all kinds of techniques and gives this weapon its
// true power.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class SSCPrimaryFire extends BallisticProInstantFire;

#exec OBJ LOAD FILE=WeaponSounds.uax
// This is called to DoDamage to an actor found by this fire.
// Adjsuts damage based on Range, Penetrates, WallPenetrates, relative velocities and runs Hurt() to do the deed...
function ApplyDamage(Actor Victim, int Damage, Pawn Instigator, vector HitLocation, vector MomentumDir, class<DamageType> DamageType)
{
	local xPawn xPawnVictim;

	super.ApplyDamage(Victim, Damage, Instigator, HitLocation, MomentumDir, DamageType);
//	Victim.TakeDamage(Damage, Instigator, HitLocation, KickForce * Dir, DamageType);

	xPawnVictim = xPawn(Victim);


	if (Instigator.GetTeamNum() == xPawnVictim.GetTeamNum() && level.Game.bTeamGame)
		return;
	else
		xPawnVictim.TossWeapon(vect(500,10,500));
	/*
	log("At end of do damage - didn't return?");
	log("Instigator.TeamNum is: "$Instigator.GetTeamNum());
	log("Victim.TeamNum is: "$xPawnVictim.GetTeamNum());
	log("Team Game is: "$level.Game.bTeamGame);
	*/
}

defaultproperties
{
	TraceRange=(Min=2000.000000,Max=3000.000000)
	Damage=(Min=1.000000,Max=20.000000)
	DamageType=Class'BWBP_SWC_Pro.DTSSCShockWave'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTSSCBowelDisruptorHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTSSCShockWave'
	KickForce=80000
	MuzzleFlashClass=Class'BWBP_SWC_Pro.SSCSecMuzzleFlash'
	BallisticFireSound=(Sound=Sound'WeaponSounds.BaseFiringSounds.BShieldGunFire')
	FireAnim="Fire2"
	FireRate=1.100000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_SoundBlasterCharge'
	AmmoPerFire=10
	ShakeRotMag=(X=50.000000,Y=50.000000,Z=50.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=2.000000
	ShakeOffsetMag=(X=1.000000,Y=1.000000,Z=1.000000)
	ShakeOffsetRate=(X=1000.000000,Y=1000.000000,Z=1000.000000)
	ShakeOffsetTime=2.000000
	BotRefireRate=0.990000
}

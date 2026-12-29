// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=f92041a7db17
//=============================================================================
// A909SecondaryFire.
//
// Secondary for the A909 holds back the blades until released for a slower,
// but deadlier stab.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A906SecondaryFire extends A909SecondaryFire;
/*
event ModeDoFire()
{
	local float f;

	Super.ModeDoFire();

	f = FRand();
	if (f > 0.66)
	{
		PreFireAnim = 'PrepBigHack1';
		FireAnim = 'BigHack1';
	}
	else if (f > 0.33)
	{
		PreFireAnim = 'PrepBigHack2';
		FireAnim = 'BigHack2';
	}
	else
	{
		PreFireAnim = 'PrepBigHack3';
		FireAnim = 'BigHack3';
	}
}

simulated function bool HasAmmo()
{
	return true;
}
*/

// This is called to DoDamage to an actor found by this fire.
// Adjusts damage based on Range, Penetrates, WallPenetrates, relative velocities and runs Hurt() to do the deed...
function ApplyDamage(Actor Victim, int Damage, Pawn Instigator, vector HitLocation, vector MomentumDir, class<DamageType> DamageType)
{
	local Vector ForceDir;
	local int intDamage;

	super.ApplyDamage(Victim, Damage, Instigator, HitLocation, MomentumDir, DamageType);

	//New - should spawn poison only when the victim takes damage
	intDamage = Damage;
	if (Pawn(Victim).Weapon != None)
		Pawn(Victim).Weapon.AdjustPlayerDamage( intDamage, Instigator, HitLocation, ForceDir, DamageType );

	//log("intdamage is: "$intDamage);
	if (intDamage > 0)
		DoDartEffect(Victim,Instigator);

//	Victim.TakeDamage(Damage, Instigator, HitLocation, KickForce * Dir, DamageType);
}

static function DoDartEffect(Actor Victim, Pawn Instigator)
{
    //local int i;
    //local A906ViewMesser VM;
	local A906Poisoner DP;

	if(Pawn(Victim) == None || Vehicle(Victim) != None || Pawn(Victim).Health <= 0)
		Return;

	/*if (PlayerController(Pawn(Victim).Owner) != None)
	{
		/*for (i=0;i<Pawn(Victim).Owner.Attached.length;i++)
		{
			if (A906ViewMesser(Pawn(Victim).Owner.Attached[i]) != None)
			{
				VM = A906ViewMesser(Pawn(Victim).Owner.Attached[i]);
				break;
			}
		}*/
		/*if (VM == None)
		{
			VM = Victim.Level.Spawn(class'A906ViewMesser', Pawn(Victim).Owner);
			VM.SetBase(Pawn(Victim).Owner);
		}
		VM.SetupTimer();
		VM.AddImpulse(1.0);*/
	}*/
	/*else */if (AIController(Pawn(Victim).Owner) != None)
		class'BC_BotStoopidizer'.static.DoBotStun(AIController(Pawn(Victim).Owner), 2, 12);

	DP = Victim.Level.Spawn(class'A906Poisoner', Pawn(Victim).Owner);

	DP.Instigator = Instigator;

    if(Victim.Role == ROLE_Authority && Instigator != None && Instigator.Controller != None)
		DP.InstigatorController = Instigator.Controller;

	DP.Initialize(Victim);
}
defaultproperties
{
	Damage=(Min=20.000000,Max=500.000000)
	DamageType=Class'BWBP_SWC_Pro.DTA906Blades'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTA906Head'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTA906Limb'
}

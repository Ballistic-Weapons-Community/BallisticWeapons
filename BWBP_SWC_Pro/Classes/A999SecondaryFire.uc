// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=a9f6f018dcf5
//=============================================================================
// A909SecondaryFire.
//
// Secondary for the A909 holds back the blades until released for a slower,
// but deadlier stab.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A999SecondaryFire extends A909SecondaryFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
function bool DoTazerBlurEffect(Actor Victim)
{
	local int i;
	local MRS138ViewMesser VM;

	if (!A999SkrithBlades(BW).bChargeOn && Pawn(Victim) == None || Pawn(Victim).Health < 1 || Pawn(Victim).LastPainTime != Victim.level.TimeSeconds)
		return false;
	if (PlayerController(Pawn(Victim).Controller) != None)
	{
		for (i=0;i<Pawn(Victim).Controller.Attached.length;i++)
			if (MRS138ViewMesser(Pawn(Victim).Controller.Attached[i]) != None)
			{
				MRS138ViewMesser(Pawn(Victim).Controller.Attached[i]).AddImpulse();
				i=-1;
				break;
			}
		if (i != -1)
		{
			VM = Spawn(class'MRS138ViewMesser',Pawn(Victim).Controller);
			VM.SetBase(Pawn(Victim).Controller);
			VM.AddImpulse();
		}
	}
	else if (AIController(Pawn(Victim).Controller) != None)
	{
		AIController(Pawn(Victim).Controller).Startle(Weapon.Instigator);
		class'BC_BotStoopidizer'.static.DoBotStun(AIController(Pawn(Victim).Controller), 2, 15);
	}
	return false;
}

function OnTraceHit(Actor Other, vector HitLocation, vector TraceStart, vector Dir, int PenetrateCount, int WallCount, int WallPenForce, optional vector WaterHitLocation)
{
	super.OnTraceHit(Other, HitLocation, TraceStart, Dir, PenetrateCount, WallCount, WallPenForce, WaterHitLocation);
	if (A999SkrithBlades(BW) != None && A999SkrithBlades(BW).bChargeOn)
		A999SkrithBlades(BW).AddCharge(-0.75);
	if ( Other.bCanBeDamaged && A999SkrithBlades(Weapon).bChargeOn )
	{
		DoTazerBlurEffect(Other);
		A999Attachment(Weapon.ThirdPersonActor).TazerHitActor(HitLocation);
	}
}

// Get aim then run trace...
defaultproperties
{
	Damage=(Min=60.000000,Max=120.000000)
	DamageType=Class'BWBP_SWC_Pro.DTA999Blades'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTA999Head'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTA999Limb'
	BallisticFireSound=(Sound=SoundGroup'BW_Core_WeaponSound.MRS38.RSS-ElectroSwing')
}

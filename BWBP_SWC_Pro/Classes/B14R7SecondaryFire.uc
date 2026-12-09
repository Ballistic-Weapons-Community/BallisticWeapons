// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=5fa97d89fab5
//=============================================================================
// MD24SecondaryFire.
//
// Hold fire to draw back the weapon and release to slash out at your opponent.
// Good for sneaking up on enemies.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class B14R7SecondaryFire extends BallisticMeleeFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated function bool HasAmmo()
{
	return true;
}

function PlayPreFire()
{
	super.PlayPreFire();

	B14R7Pistol(Weapon).bStriking = true;
}


simulated function ModeHoldFire()
{
	B14R7Pistol(Weapon).StartTazer();
	Super.ModeHoldFire();
	//BW.GunLength=1;
}

simulated event ModeDoFire()
{
	B14R7Pistol(Weapon).TazerTime = level.TimeSeconds;
	super.ModeDoFire();
	//BW.GunLength = BW.default.GunLength;
}

function bool DoTazerBlurEffect(Actor Victim)
{
	local int i;
	local MRS138ViewMesser VM;

	if (Pawn(Victim) == None || Pawn(Victim).Health < 1 || Pawn(Victim).LastPainTime != Victim.level.TimeSeconds)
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
	super.OnTraceHit(Other, HitLocation, TraceStart, Dir, PenetrateCount, WallCount, 0);
	if ( Other.bCanBeDamaged )
	{
		DoTazerBlurEffect(Other);
		B14R7Attachment(Weapon.ThirdPersonActor).TazerHitActor(HitLocation);
	}
}
defaultproperties
{
	SwipePoints(0)=(offset=(Pitch=4000,Yaw=2000))
	SwipePoints(1)=(offset=(Yaw=1000))
	SwipePoints(2)=(offset=(Pitch=0,Yaw=0))
	SwipePoints(3)=(Weight=4,offset=(Pitch=-2000,Yaw=-1000))
	SwipePoints(4)=(Weight=2,offset=(Pitch=-4000))
	SwipePoints(5)=(Weight=-1,offset=(Pitch=0,Yaw=0))
	SwipePoints(6)=(Weight=-1,offset=(Pitch=0,Yaw=0))
	WallHitPoint=2
	TraceRange=(Min=96.000000,Max=96.000000)
	Damage=(Min=30.000000,Max=60.000000)
	DamageType=Class'BWBP_SWC_Pro.DTB14R7Tazer'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTB14R7Tazer'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTB14R7Tazer'
	KickForce=100
	HookStopFactor=1.700000
	HookPullForce=100.000000
	bUseWeaponMag=False
	bReleaseFireOnDie=False
	bIgnoreReload=True
	ScopeDownOn=SDO_PreFire
	BallisticFireSound=(Sound=SoundGroup'BW_Core_WeaponSound.MRS38.RSS-ElectroSwing',Radius=32.000000,bAtten=True)
	bAISilent=True
	bFireOnRelease=True
	PreFireAnim="PrepMelee"
	FireAnim="Melee"
	FireRate=1.000000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_B14R7Clip'
	AmmoPerFire=0
	ShakeRotMag=(X=64.000000,Y=128.000000)
	ShakeRotRate=(X=2500.000000,Y=2500.000000,Z=2500.000000)
	ShakeRotTime=2.500000
	BotRefireRate=0.800000
	WarnTargetPct=0.050000
}

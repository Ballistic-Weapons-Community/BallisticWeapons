// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=b39a999a12de
//=============================================================================
// MD24Attachment.
//
// 3rd person weapon attachment for MD24 Pistol
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class B14R7Attachment extends MD24Attachment;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
var   byte					TazerHitCount;
var   vector				TazerHitLocation;
var bool bTazerOn, bTazerOnOld;
var Emitter		TazerEffect;

replication
{
	reliable if ( Role==ROLE_Authority )
		bTazerOn;
	unreliable if (bNetDirty && Role==Role_Authority)
		TazerHitLocation, TazerHitCount;
}


simulated event PostNetReceive()
{
	super.PostNetReceive();
	if (level.NetMode != NM_Client)
		return;
	if (TazerHitCount != default.TazerHitCount)		
	{	
		default.TazerHitCount = TazerHitCount;
		TazerHitEffects();
	}
}

function TazerHitActor(vector HitLocation)
{
	TazerHitLocation = HitLocation;
	TazerHitCount++;

	NetUpdateTime = Level.TimeSeconds - 1;
	if (level.NetMode != NM_DedicatedServer)
		TazerHitEffects();
//		class'IM_JunkTazerHit'.static.StartSpawn(HitLocation, HitNormal, 0, instigator);
}

simulated function TazerHitEffects()
{
	class'IM_MRS138TazerHit'.static.StartSpawn(TazerHitLocation, Normal(TazerHitLocation - Instigator.Location+Instigator.EyePosition()), 0, instigator);
}


simulated function Tick(float DT)
{
	local Vector HitLocation, Start, End, HitNormal, Scale3D, Loc;
	local Rotator X;
	local Actor Other;

	Super.Tick(DT);

	if (bTazerOn != bTazerOnOld)	{
		SwitchTazer();
		bTazerOnOld = bTazerOn;	}

	if (bLaserOn && Role == ROLE_Authority && Handgun != None)
	{
		LaserRot = Instigator.GetViewRotation();
		LaserRot += Handgun.GetAimPivot();
		LaserRot += Handgun.GetRecoilPivot();
	}

	if (Level.NetMode == NM_DedicatedServer)
		return;

	if (Laser == None)
		Laser = Spawn(class'BallisticProV55.LaserActor_Third',,,Location);

	if (bLaserOn != bOldLaserOn)
		bOldLaserOn = bLaserOn;

	if (!bLaserOn || Instigator == None || Instigator.IsFirstPerson() || Instigator.DrivenVehicle != None)
	{
		if (!Laser.bHidden)
			Laser.bHidden = true;
		return;
	}
	else
	{
		if (Laser.bHidden)
			Laser.bHidden = false;
	}

	if (Instigator != None)
		Start = Instigator.Location + Instigator.EyePosition();
	else
		Start = Location;
	X = LaserRot;

	Loc = GetTipLocation();

	End = Start + (Vector(X)*5000);
	Other = Trace (HitLocation, HitNormal, End, Start, true);
	if (Other == None)
		HitLocation = End;

	Laser.SetLocation(Loc);
	Laser.SetRotation(Rotator(HitLocation - Loc));
	Scale3D.X = VSize(HitLocation-Laser.Location)/128;
	Scale3D.Y = 1;
	Scale3D.Z = 1;
	Laser.SetDrawScale3D(Scale3D);
}

simulated function SwitchTazer ()
{
	if (bTazerOn)
		StartTazer();
	else
		KillTazer();
}

simulated function StartTazer()
{
	if (TazerEffect == None)
		TazerEffect = Spawn(class'B14R7TazerEffect',self,,location);
	class'BallisticEmitter'.static.ScaleEmitter(TazerEffect, DrawScale);
	AttachToBone(TazerEffect, 'tip2');
	TazerEffect.bHidden=false;
}

simulated function KillTazer()
{
	if (TazerEffect != None)
		TazerEffect.Kill();
}


simulated function Destroyed()
{
	if (Laser != None)
		Laser.Destroy();
	KillTazer();
	Super.Destroyed();
}



// Do trace to find impact info and then spawn the effect

simulated function GenerateModeInfo()
{
	super.GenerateModeInfo();
	ModeInfos[1].ImpactManager = class'IM_MRS138TazerHit';
	ModeInfos[1].bTracer = false;
}

defaultproperties
{
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.B14R7-3rd'
	InstantMode=MU_Both
	WeaponClass=Class'B14R7Pistol'
}

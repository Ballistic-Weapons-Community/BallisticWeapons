// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=2f991ff5312e
//=============================================================================
// A500Attachment.
//
// 3rd person weapon attachment for A500 Reptile
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class A666Attachment extends BallisticAttachment;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Anims.ukx
var   bool					bLaserOn;	//Is laser currently active
var   bool					bOldLaserOn;//Old bLaserOn
var   LaserActor			Laser;		//The laser actor
var   Rotator				LaserRot;
var   vector				PreviousHitLoc;
var   Emitter				LaserDot;
var	  BallisticWeapon		myWeap;

var Vector		SpawnOffset;

replication
{
	reliable if ( Role==ROLE_Authority )
		bLaserOn;
	unreliable if ( Role==ROLE_Authority )
		LaserRot;
}

simulated Event PostNetBeginPlay()
{
	super.PostNetBeginPlay();
	if (BallisticTurret(Instigator) != None)
		bHidden=true;
}

simulated function Vector GetTipLocation()
{
   // local Vector /*X, Y, Z,*/ Loc;
    local Coords C;

	if (Instigator != None && Instigator.IsFirstPerson() && PlayerController(Instigator.Controller).ViewTarget == Instigator)
		C = Instigator.Weapon.GetBoneCoords('tip');
	else if (BallisticTurret(Instigator) != None)
		C = Instigator.GetBoneCoords('tip');
	else
		C = GetBoneCoords('tip');
	if (Instigator != None && VSize(C.Origin - Instigator.Location) > 250)
		return Instigator.Location;
    return C.Origin;
}
/////////////////////////////////////////////
/*simulated function Vector GetTipLocationOLD()
{
    local Vector /*X, Y, Z,*/ Loc;
   // local Coords C;

	if (Instigator != None && Instigator.IsFirstPerson() && PlayerController(Instigator.Controller).ViewTarget == Instigator)
	{
		//if (A666Centipede(Instigator.Weapon).bScopeView)
		//{
		//	Instigator.Weapon.GetViewAxes(X,Y,Z);
		//	Loc = Instigator.Location + Instigator.EyePosition() + X*20 + Z*-10;
		//}
		//else
			Loc = Instigator.Weapon.GetBoneCoords('tip2').Origin + class'BUtil'.static.AlignedOffset(Instigator.GetViewRotation(), SpawnOffset);
	}
	//else if (BallisticTurret(Instigator) != None)
	//	Loc = Instigator.GetBoneCoords('tip2');
	else
		Loc = GetBoneCoords('tip2').Origin;
	if (VSize(Loc - Instigator.Location) > 200)
		return Instigator.Location;
    return Loc;
}*/
//////////////////////////////////////////
simulated function KillLaserDot()
{
	if (LaserDot != None)
	{
		LaserDot.bHidden=false;
		LaserDot.Kill();
		LaserDot = None;
	}
}
simulated function SpawnLaserDot(vector Loc)
{
	if (LaserDot == None)
	{
		LaserDot = Spawn(class'BWBP_SWC_Pro.IE_A666LaserHit',,,Loc);
		laserDot.bHidden=false;
	}
}
function InitFor(Inventory I)
{
	Super.InitFor(I);

	if (BallisticWeapon(I) != None)
		myWeap = BallisticWeapon(I);
}
simulated function Tick(float DT)
{
	local Vector HitLocation, Start, End, HitNormal, Scale3D, Loc;
	local Rotator X;
	local Actor Other;

	Super.Tick(DT);

	if (bLaserOn && Role == ROLE_Authority && myWeap != None)
	{
		LaserRot = Instigator.GetViewRotation();
		LaserRot += myWeap.GetAimPivot();
		LaserRot += myWeap.GetRecoilPivot();
	}

	if (Level.NetMode == NM_DedicatedServer)
		return;

	//Loc = GetTipLocation();

	if (Laser == None)
		//Laser = Spawn(class'BWBP_SWC_Pro.LaserActor_A666B',,,GetTipLocation());
		Laser = Spawn(class'BWBP_SWC_Pro.LaserActor_A666B',,,Location);

	if (bLaserOn != bOldLaserOn)
		bOldLaserOn = bLaserOn;

	if (!bLaserOn || Instigator == None || Instigator.IsFirstPerson() || Instigator.DrivenVehicle != None)
	{
		if (!Laser.bHidden)
			Laser.bHidden = true;
		if (LaserDot != None)
			KillLaserDot();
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
	if (AIController(Instigator.Controller)!=None)
	{
		HitLocation = mHitLocation;
	}
	else
	{
		End = Start + (Vector(X)*3000);
		Other = Trace (HitLocation, HitNormal, End, Start, true);
		if (Other == None)
			HitLocation = End;
	}

	if (LaserDot == None && Other != None)
		SpawnLaserDot(HitLocation);
	else if (LaserDot != None && Other == None)
		KilllaserDot();
	if (LaserDot != None)
	{
		LaserDot.SetLocation(HitLocation);
		LaserDot.SetRotation(rotator(HitNormal));
		LaserDot.Emitters[5].AutomaticInitialSpawning = Other.bWorldGeometry;
	}

	Laser.SetLocation(Loc);
	Laser.SetRotation(Rotator(HitLocation - Loc));
	Scale3D.X = VSize(HitLocation-Laser.Location)/128;

	Scale3D.Y = 4;
	Scale3D.Z = 4;

	Laser.SetDrawScale3D(Scale3D);
}

simulated function Destroyed()
{
	if (Laser != None)
		Laser.Destroy();
	KillLaserDot();
	Super.Destroyed();
}

simulated function InstantFireEffects(byte Mode)
{
	if (InstantMode == MU_None || (InstantMode == MU_Secondary && Mode == 0) || (InstantMode == MU_Primary && Mode != 0))
		return;
	if (mHitLocation == vect(0,0,0))
		return;
	if (Instigator == none)
		return;

	if (VSize(PreviousHitLoc - mHitLocation) < 2)
		return;
	PreviousHitLoc = mHitLocation;
	ImpactManager = class'IM_A666Beam';
	//Spawn(class'BallisticProV55.IE_RocketExplosion',Owner,,mHitLocation);
	//log("In attachment instantfireeffects");
	super.InstantFireEffects(Mode);
}

simulated function FlashMuzzleFlash(byte Mode)
{
	if (Mode == 0)
		super.FlashMuzzleFlash(Mode);
	else if (AltMuzzleFlash == None && AltMuzzleFlashClass != None)
		class'BUtil'.static.InitMuzzleFlash (AltMuzzleFlash, AltMuzzleFlashClass, DrawScale*FlashScale, self, AltFlashBone);
}

simulated function Timer()
{
	super.Timer();

	if (AltMuzzleFlash != None)
	{
		Emitter(AltMuzzleFlash).Kill();
		AltMuzzleFlash = None;
	}
}
defaultproperties
{
	SpawnOffset=(X=-20.000000)
	MuzzleFlashClass=Class'BWBP_SWC_Pro.A666FlashEmitter'
	AltMuzzleFlashClass=Class'BWBP_SWC_Pro.A666LaserFlashEmitter'
	InstantMode=MU_Secondary
	FlashMode=MU_Both
	LightMode=MU_Both
	WaterTracerMode=MU_None
	bHeavy=True
	bRapidFire=True
	Mesh=SkeletalMesh'BWBP_SkrithWar_Anims.SkrithSuperWeapon-3rd'
	DrawScale=0.175000
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=18461847a711
//=============================================================================
// SARAttachment.
//
// 3rd person weapon attachment for SAR Assault
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class CSARAttachment extends BallisticAttachment;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithWar_Anims.ukx
var   bool					bLaserOn;	//Is laser currently active
var   bool					bOldLaserOn;//Old bLaserOn
var   LaserActor			Laser;		//The laser actor
var   Rotator				LaserRot;
var	  BallisticWeapon		myWeap;
var Vector		SpawnOffset;

replication
{
	reliable if ( Role==ROLE_Authority )
		bLaserOn;
	unreliable if ( Role==ROLE_Authority )
		LaserRot;
}

function InitFor(Inventory I)
{
	Super.InitFor(I);

	if (BallisticWeapon(I) != None)
		myWeap = BallisticWeapon(I);
}

simulated function Tick(float DT)
{
	local Vector HitLocation, Start, End, HitNormal, Scale3D, Loc;//, XV, Y, Z;
	local Rotator X;
	local Actor Other;
 	//local Vector XV, Y, Z; //was commented out

	Super.Tick(DT);
	//commenting out the whole thing; will just use the dot
	if (bLaserOn && Role == ROLE_Authority && myWeap != None)
	{
		LaserRot = Instigator.GetViewRotation();
		LaserRot += myWeap.GetAimPivot();
		LaserRot += myWeap.GetRecoilPivot();
	}

	if (Level.NetMode == NM_DedicatedServer)
		return;

	if (Laser == None /*&& !CSARAssaultRifle(Instigator.Weapon).bScopeView*/)
		Laser = Spawn(class'BallisticProV55.LaserActor_Third',,,Location);

	if (bLaserOn != bOldLaserOn)
		bOldLaserOn = bLaserOn;

	if (!bLaserOn || Instigator == None || Instigator.IsFirstPerson() || Instigator.DrivenVehicle != None )
	{
		//log("!bLaserOn || Instigator == None || Instigator.IsFirstPerson() || Instigator.DrivenVehicle != None");
		if (!Laser.bHidden)
			Laser.bHidden = true;
		return;//was uncommented
	}
	else
	{
		//log("In laser else");
		if (Laser.bHidden)
			Laser.bHidden = false;
	}
	//log("bScope view is "$CSARAssaultRifle(Instigator.Weapon).bScopeView);

	if (Instigator != None)
		Start = Instigator.Location + Instigator.EyePosition();
	else
		Start = Location;
	X = LaserRot;

	//Loc = GetTipLocation();//was uncommented
	/*if (CSARAssaultRifle(Instigator.Weapon).bScopeView)//this if and the else were commented out
	{
		Instigator.Weapon.GetViewAxes(XV,Y,Z);
		Loc = Instigator.Location + Instigator.EyePosition() + XV*20 + Z*-10;
	}*/
	/*else*/
		Loc = GetBoneCoords('tip2').Origin;

	End = Start + (Vector(X)*5000);
	Other = Trace (HitLocation, HitNormal, End, Start, true);
	if (Other == None)
		HitLocation = End;
	//log("Laser location: "$Laser.Location);
	Laser.SetLocation(Loc);
	//log("Laser location: "$Laser.Location);
	Laser.SetRotation(Rotator(HitLocation - Loc));
	Scale3D.X = VSize(HitLocation-Laser.Location)/128;
	Scale3D.Y = 1;
	Scale3D.Z = 1;
	Laser.SetDrawScale3D(Scale3D);
	
}



simulated function Destroyed()
{
	if (Laser != None)
		Laser.Destroy();
	Super.Destroyed();
}

simulated function Vector GetTipLocation()
{
    local Vector X, Y, Z, Loc;

	if (Instigator.IsFirstPerson() )
	{
		
		//Using the iron sights and not using the laser
		if (CSARAssaultRifle(Instigator.Weapon).bScopeView && CSARAssaultRifle(Instigator.Weapon).bZoomOn)
		{
			//log("if (CSARAssaultRifle(Instigator.Weapon).bScopeView)");
			Instigator.Weapon.GetViewAxes(X,Y,Z);
			Loc = Instigator.Location + Instigator.EyePosition() + X*20 + Z*-10;
		}
		//Using the iron sights and using the laser
		else if (CSARAssaultRifle(Instigator.Weapon).bScopeView && !CSARAssaultRifle(Instigator.Weapon).bZoomOn)
		{
			//log("GetTipLocation - fire offset");
			Instigator.Weapon.GetViewAxes(X,Y,Z);
			return Instigator.Location + X*20 + Z*-10;
		}
		//Everything else
		else
		{
			//log("GetTipLocation - muzzle origin");
			Loc = Instigator.Weapon.GetBoneCoords('tip').Origin + class'BUtil'.static.AlignedOffset(Instigator.GetViewRotation(), SpawnOffset);//was uncommented
		}
	}
	else
		Loc = GetBoneCoords('tip').Origin;//tip2
	if (VSize(Loc - Instigator.Location) > 200)
	{
		//log("VSize(Loc - Instigator.Location) > 200");
		return Instigator.Location;
	}
	//log("At end");
    return Loc;
}


//OLD/////////////////////////////////////////////////////////////
/*simulated function Tick(float DT)
{
	local Vector HitLocation, Start, End, HitNormal, Scale3D, Loc;//, XV, Y, Z;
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

	if (Laser == None /*&& !CSARAssaultRifle(Instigator.Weapon).bScopeView*/)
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
	//log("bScope view is "$CSARAssaultRifle(Instigator.Weapon).bScopeView);

	if (Instigator != None)
		Start = Instigator.Location + Instigator.EyePosition();
	else
		Start = Location;
	X = LaserRot;

	Loc = GetTipLocation();
	/*if (CSARAssaultRifle(Instigator.Weapon).bScopeView)
	{
		Instigator.Weapon.GetViewAxes(XV,Y,Z);
		Loc = Instigator.Location + Instigator.EyePosition() + XV*20 + Z*-10;
	}
	else*/
	//	Loc = GetBoneCoords('tip2').Origin;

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
//OLD/////////////////////////////////////////////////////////////
simulated function Vector GetTipLocationOLD()
{
    local Vector X, Y, Z, Loc;

	if (Instigator.IsFirstPerson() )
	{
		if (BallisticWeapon(Instigator.Weapon).bScopeView)//(CSARAssaultRifle(Instigator.Weapon).bScopeView)
		{
			Instigator.Weapon.GetViewAxes(X,Y,Z);
			Loc = Instigator.Location + Instigator.EyePosition() + X*20 + Z*-10;
		}
		else
			Loc = Instigator.Weapon.GetBoneCoords('Muzzle').Origin + class'BUtil'.static.AlignedOffset(Instigator.GetViewRotation(), SpawnOffset);
	}
	else
		Loc = GetBoneCoords('tip2').Origin;
	if (VSize(Loc - Instigator.Location) > 200)
		return Instigator.Location;
    return Loc;
}
*/
defaultproperties
{
	MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter'
	ImpactManager=Class'BallisticProV55.IM_Bullet'
	FlashScale=2.000000
	BrassClass=Class'BallisticProV55.Brass_SAR'
	BrassMode=MU_Both
	InstantMode=MU_Both
	FlashMode=MU_Both
	TracerClass=Class'BallisticProV55.TraceEmitter_Default'
	TracerMix=-3
	WaterTracerClass=Class'BallisticProV55.TraceEmitter_WaterBullet'
	WaterTracerMode=MU_Both
	FlyBySound=(Sound=SoundGroup'BW_Core_WeaponSound.FlyBys.Bullet-Whizz',Volume=0.700000)
	bRapidFire=True
	bAltRapidFire=True
	Mesh=SkeletalMesh'BWBP_SkrithWar_Anims.CSAR-3rd'
	DrawScale=0.100000
}

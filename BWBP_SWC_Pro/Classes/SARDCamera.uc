// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=3a9e0f8fe8bc
//=============================================================================
// M50Camera.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class SARDCamera extends Actor;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
var bool			bBusted;		// Is it dead?
var Rotator			StartRotation;	// Rotation when spawned. This is the rotation of the walls mounting
var Rotator			OldRotation;	// Rotation before viewing from this camera
var Rotator			SwitchViewRot;	// Rotation of player before viewing from this camera
var SARDCameraBase	CamBase;		// The mounting base actor
var() Sound			NoiseSound;		// Ambient sound when damaged
var() Sound			TrackSound;		// Sound to play when moving
var() Sound			DieSound;		// Sound to play when hit
var() Sound			PlaceSound;		// Sound when spawned
var() int			LastFOV;		// The FOV this camera was left with
var   Emitter		DeadEffect;		// Emitter for damaged effects
var   byte			HitCount;		// Used to send damage events to clients
var   Weapon		Weapon;			// The weapon using this camera
var	  Controller	InstigatorController;
var   SARDCamTrigger	MyUseTrigger;	// Trigger for picking up this camera

var() vector SpawnOffset;
var() int ProjectileCount;
var() class<Projectile> ProjectileClass;
var	  Projectile		Proj;				// The projectile actor

var() sound 	BeamFireSound;
var   bool		bLaserFiring, bLaserOn;

var   Emitter				LaserDot;
var	  BallisticWeapon		myWeap;
var   LaserActor			Laser;		//The laser actor
var   Rotator				LaserRot;
var   Rotator				AimVar;
var   Actor		MuzzleFlashBeam;
var() sound FireSoundLoop;

var   Vector			NetLocation;	// Location replicated when needed
var   Rotator			NetRotation;	// Rotation replicated when needed

replication
{
	reliable if ( Role==ROLE_Authority )
		bLaserOn, bBusted, AimVar;//, GetFireAim, GetFireDir;//getfireaim/dir are new
	unreliable if(Role == ROLE_Authority)
		HitCount, Weapon, LaserDot, NetLocation, NetRotation;
}



simulated event PostNetBeginPlay()
{
	Super.PostNetBeginPlay();
	PlaySound(PlaceSound, SLOT_Misc, 0.5, ,32);
	StartRotation = Rotation;
	if (Weapon != None && SARDAssaultRifle(Weapon) != None)
		SARDAssaultRifle(Weapon).CamStart(self);
}

simulated event PostNetReceive()
{
	if (HitCount > default.HitCount)
	{
		bBusted=true;
		default.HitCount = HitCount;
		OnCameraDie();
		if (DeadEffect != None)
			DeadEffect.Trigger(self, Weapon.Instigator);
		else
			DeadEffect = Spawn(class'M50CamDieEmitter',self,,Location);
		AmbientSound=NoiseSound;
		PlaySound(DieSound, SLOT_Misc, 1.0,,64);
	}
	if (NetRotation != default.NetRotation)
	{
		default.NetRotation = NetRotation;
		SetRotation(NetRotation);
	}
}

event TakeDamage(int Damage, Pawn EventInstigator, vector HitLocation, vector Momentum, class<DamageType> DamageType)
{
	if (class<BallisticDamageType>(DamageType) != None && class<BallisticDamageType>(DamageType).static.IsDamage(",GearSafe,"))
		return;
	HitCount++;
	if (Level.NetMode != NM_DedicatedServer)
		PostNetReceive();
}

simulated function PlayTracking()
{
	if (bBusted)
		return;
	if (AmbientSound == None)
		AmbientSound=TrackSound;
	SetTimer(0.15,false);
}

simulated event Timer()
{
	super.Timer();
	/*if (Weapon.Role == ROLE_Authority && ConsumedLoad > 0)
	{
		if (BW != None)
			BW.ConsumeMagAmmo(ThisModeNum,ConsumedLoad);
		else
			Weapon.ConsumeAmmo(ThisModeNum,ConsumedLoad);
	}*/
	//ConsumedLoad=0;

	if (bLaserFiring && (/*!IsFiring() || */!IsInState('PlasmaBeam')))
	{
		//class'BUtil'.static.KillEmitterEffect (MuzzleFlashBeam);
		MuzzleFlashBeam=None;
		bLaserFiring=false;
		AmbientSound = None;
		SARDAssaultRifle(Weapon).SwitchLaser(false);
	}
	AmbientSound=None;
}



simulated event Destroyed()
{
	if (MyUseTrigger != None)
		MyUseTrigger.Destroy();
	if (DeadEffect != None)
		DeadEffect.Kill();
	if (CamBase != None)
		CamBase.Destroy();
	OnCameraDie();
	Super.Destroyed();
}

delegate OnCameraDie();

simulated function Tick(float DT)
{
	Super.Tick(DT);
	if (Rotation != NetRotation)
		NetRotation = Rotation;
	SetRotation(NetRotation);
}

// Get aim then spawn projectile
function DoFireEffect()
{
    local Vector StartTrace, X, Y, Z, Start, End, HitLocation, HitNormal;
    local Rotator Aim;
	local actor Other;
	local int i;

    //Instigator.Weapon.GetViewAxes(X,Y,Z);
    GetViewAxes(X,Y,Z);
    // the to-hit trace always starts right in front of the eye
    Start = Location;// + EyePosition();
//	StartTrace = Start + X*SpawnOffset.X;
//	if (!Weapon.WeaponCentered())
//		StartTrace = StartTrace /*+ Weapon.Hand*/ * Y*SpawnOffset.Y + Z*SpawnOffset.Z;

    StartTrace = Start + X*SpawnOffset.X + Z*SpawnOffset.Z;
    //if(!Weapon.WeaponCentered())
	    StartTrace = StartTrace /*+ Weapon.Hand*/ * Y*SpawnOffset.Y;

	for(i=0; i < ProjectileCount; i++)
	{
		AimVar = GetFireAim(StartTrace);
		//Aim = Rotator(GetFireSpread() >> Aim);
		
		//Aim = Rotator(Rotation >> Aim);
		AimVar = NetRotation;
		End = Start + (Vector(AimVar)*MaxRange());
		Other = Trace (HitLocation, HitNormal, End, Start, true);
		log("AimVar is: "$AimVar);
		log("Rotation is: "$Rotation);
		log("NetRotation is: "$NetRotation);
		if (Other != None)
			AimVar = Rotator(HitLocation-StartTrace);
		SpawnProjectile(StartTrace, AimVar);
		log("At end of projectile loop");
	}

	log("At end of DoFireEffect");
	//SendFireEffect(none, vect(0,0,0), StartTrace, 0);
	//Super.DoFireEffect();
}

simulated function rotator GetFireAim(out Vector StartTrace)
{
	return Rotator(GetFireDir(StartTrace));
}

simulated function vector GetFireDir(out Vector StartTrace)
{
    // the to-hit trace always starts right in front of the eye
	if (StartTrace == vect(0,0,0))
		StartTrace = Location;
	return StartTrace;//Vector(>> AdjustAim(StartTrace);
}

function float MaxRange()
{
	if (ProjectileClass.default.MaxSpeed > ProjectileClass.default.Speed)
	{
		// We know BW projectiles have AccelSpeed
		if (class<BallisticProjectile>(ProjectileClass) != None && class<BallisticProjectile>(ProjectileClass).default.AccelSpeed > 0)
		{
			if (ProjectileClass.default.LifeSpan <= 0)
				return FMin(ProjectileClass.default.MaxSpeed, (ProjectileClass.default.Speed + class<BallisticProjectile>(ProjectileClass).default.AccelSpeed * 2) * 2);
			else
				return FMin(ProjectileClass.default.MaxSpeed, (ProjectileClass.default.Speed + class<BallisticProjectile>(ProjectileClass).default.AccelSpeed * ProjectileClass.default.LifeSpan) * ProjectileClass.default.LifeSpan);
		}
		// For the rest, just use the max speed
		else
		{
			if (ProjectileClass.default.LifeSpan <= 0)
				return ProjectileClass.default.MaxSpeed * 2;
			else
				return ProjectileClass.default.MaxSpeed * ProjectileClass.default.LifeSpan*0.75;
		}
	}
	else // Hopefully this proj doesn't change speed.
	{
		if (ProjectileClass.default.LifeSpan <= 0)
			return ProjectileClass.default.Speed * 2;
		else
			return ProjectileClass.default.Speed * ProjectileClass.default.LifeSpan;
	}
}


function SpawnProjectile (Vector Start, Rotator Dir)
{
	Proj = Spawn(ProjectileClass,,, Start, Dir);
	Proj.Instigator = Instigator;
}

simulated function GetViewAxes( out vector xaxis, out vector yaxis, out vector zaxis )
{

        GetAxes( Rotation, xaxis, yaxis, zaxis );
}


/*
simulated state ProjectileMode
{
	// Became complicated when acceleration came into the picture
	// Override for even wierder situations
	function float MaxRange()
	{
		if (ProjectileClass.default.MaxSpeed > ProjectileClass.default.Speed)
		{
			// We know BW projectiles have AccelSpeed
			if (class<BallisticProjectile>(ProjectileClass) != None && class<BallisticProjectile>(ProjectileClass).default.AccelSpeed > 0)
			{
				if (ProjectileClass.default.LifeSpan <= 0)
					return FMin(ProjectileClass.default.MaxSpeed, (ProjectileClass.default.Speed + class<BallisticProjectile>(ProjectileClass).default.AccelSpeed * 2) * 2);
				else
					return FMin(ProjectileClass.default.MaxSpeed, (ProjectileClass.default.Speed + class<BallisticProjectile>(ProjectileClass).default.AccelSpeed * ProjectileClass.default.LifeSpan) * ProjectileClass.default.LifeSpan);
			}
			// For the rest, just use the max speed
			else
			{
				if (ProjectileClass.default.LifeSpan <= 0)
					return ProjectileClass.default.MaxSpeed * 2;
				else
					return ProjectileClass.default.MaxSpeed * ProjectileClass.default.LifeSpan*0.75;
			}
		}
		else // Hopefully this proj doesn't change speed.
		{
			if (ProjectileClass.default.LifeSpan <= 0)
				return ProjectileClass.default.Speed * 2;
			else
				return ProjectileClass.default.Speed * ProjectileClass.default.LifeSpan;
		}
	}

	// Get aim then spawn projectile
	function DoFireEffect()
	{
		local Vector StartTrace, X, Y, Z, Start, End, HitLocation, HitNormal;
		local Rotator Aim;
		local actor Other;

		log("SARDCamera - at start of dofireeffect");
	    //Weapon.GetViewAxes(X,Y,Z);
    	// the to-hit trace always starts right in front of the eye
	    Start = Instigator.Location + Instigator.EyePosition();

	    StartTrace = Start + X*SpawnOffset.X + Z*SpawnOffset.Z;
    	//if ( !Weapon.WeaponCentered() )
	//	    StartTrace = StartTrace + Weapon.Hand * Y*SpawnOffset.Y;

		Aim = GetFireAim(StartTrace);
		//Aim = Rotator(GetFireSpread() >> Aim);

		End = Start + (Vector(Aim)*MaxRange());
		Other = Trace (HitLocation, HitNormal, End, Start, true);

		if (Other != None)
			Aim = Rotator(HitLocation-StartTrace);
	    SpawnProjectile(StartTrace, Aim);

		//SendFireEffect(none, vect(0,0,0), StartTrace, 0);
		// Skip the instant fire version which would cause instant trace damage.
		//Super(BallisticFire).DoFireEffect();
	}

	function SpawnProjectile (Vector Start, Rotator Dir)
	{
		log("SARDCamera - at start of SpawnProjectile");
		Proj = Spawn (ProjectileClass,,, Start, Dir);
		Proj.Instigator = Instigator;
	}
}*/



/*
simulated state PlasmaBeam
{
	simulated function bool AllowFire()
	{
		//if (!super.AllowFire())
		//{
			if (bLaserFiring)
				StopFiring();
			return false;
		//}
		return true;
	}

	simulated function bool HasAmmo()
	{
		return true;//GRS9Pistol(Weapon).LaserAmmo > 0;
	}

	simulated function bool CheckWeaponMode()
	{
		return true;
	}

	function DoFireEffect()
	{
		SARDAssaultRifle(Weapon).SwitchLaser(true);
		//super.DoFireEffect();
	}

	function PlayFiring()
	{
		log("In playfiring");

    		//FireCount++;

		//CheckClipFinished();

		if (!bLaserFiring)
		{
			log("No bLaserFiring");
			//if (FireSoundLoop != None)
			//	AmbientSound = FireSoundLoop;
			//if (MuzzleFlashBeam == None)
			//	class'BUtil'.static.InitMuzzleFlash (MuzzleFlashBeam, class'E23LaserFlashEmitter', Weapon.DrawScale*FlashScaleFactor, weapon, FlashBone);
		}
		bLaserFiring=true;

	}
	function ServerPlayFiring()
	{
		/*CheckClipFinished();

		BW.SafePlayAnim(FireLoopAnim, FireLoopAnimRate, 0.0, ,"FIRE");*/

		if (FireSoundLoop != None && !bLaserFiring)
			AmbientSound = FireSoundLoop;
		bLaserFiring=true;
	}

	function StopFiring()
	{
		//class'BUtil'.static.KillEmitterEffect (MuzzleFlashBeam);
		//MuzzleFlashBeam=None;
		SARDAssaultRifle(Weapon).SwitchLaser(false);
		bLaserFiring=false;
		Weapon.AmbientSound = None;
	}
	simulated function SendFireEffect(Actor Other, vector HitLocation, vector HitNormal, int Surf, optional vector WaterHitLoc)
	{
		BallisticAttachment(xPawn(Owner).Weapon.ThirdPersonActor).BallisticUpdateHit(Other, HitLocation, HitNormal, Surf, true, WaterHitLoc);
	}
}*/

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
		LaserDot = Spawn(class'BallisticProV55.IE_VPRLaserHit',,,Loc);
		laserDot.bHidden=false;
	}
}
function InitFor(Inventory I)
{
	//Super.InitFor(I);

	if (BallisticWeapon(I) != None)
		myWeap = BallisticWeapon(I);
}
defaultproperties
{
	NoiseSound=Sound'BW_Core_WeaponSound.M50.M50CamNoise'
	TrackSound=Sound'BW_Core_WeaponSound.M50.M50CamTurn'
	DieSound=Sound'BW_Core_WeaponSound.M50.M50CamDie'
	PlaceSound=Sound'BW_Core_WeaponSound.M50.M50CamPlace'
	LastFOV=90
	SpawnOffset=(X=500.000000)
	ProjectileCount=1
	ProjectileClass=Class'BWBP_SWC_Pro.SARDCamProjectile_Std'
	DrawType=DT_StaticMesh
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.M50.M50Camera'
	bDynamicLight=True
	bAlwaysRelevant=True
	bReplicateInstigator=True
	bNetInitialRotation=True
	RemoteRole=ROLE_SimulatedProxy
	bGameRelevant=True
	SoundVolume=192
	SoundRadius=0.100000
	CollisionRadius=30.000000
	CollisionHeight=30.000000
	bCollideActors=True
	bProjTarget=True
	bBlockNonZeroExtentTraces=False
	bNetNotify=True
}

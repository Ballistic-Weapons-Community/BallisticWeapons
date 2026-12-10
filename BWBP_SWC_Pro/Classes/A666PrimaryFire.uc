// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=a5903a686b0f
//=============================================================================
// A500PrimaryFire.
//
// A500 primary fire is a shotgun blast that spawns corrosive projectiles.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class A666PrimaryFire extends BallisticProInstantFire;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Sounds.uax
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
var int	ProjectileCount;

var() sound		PulseFireSound;
var() sound		MultiFireSound;
var() sound 	BeamFireSound;
var() sound		FireSoundLoop;

var   Actor		MuzzleFlashPulse;
var   Actor		MuzzleFlashMulti;
var   Actor		MuzzleFlashBeam;

var() int		SGFireCount;
var   float		NextSGFireTime;

var() Vector			SpawnOffset;		// Projectile spawned at this offset
var	  Projectile		Proj;				// The projectile actor

var   bool		bLaserFiring;
var()   float BeamPower;

function InitEffects()
{
	if (AIController(Instigator.Controller) != None)
		return;
    if (MuzzleFlashPulse == None || MuzzleFlashPulse.bDeleteMe )
		class'BUtil'.static.InitMuzzleFlash (MuzzleFlashPulse, class'A666FlashEmitter', Weapon.DrawScale*FlashScaleFactor, weapon, FlashBone);
    if (MuzzleFlashMulti == None || MuzzleFlashMulti.bDeleteMe )
		class'BUtil'.static.InitMuzzleFlash (MuzzleFlashMulti, class'A666FlashEmitter', Weapon.DrawScale*FlashScaleFactor, weapon, 'tip2');
	MuzzleFlash = MuzzleFlashPulse;
}

// Remove effects
simulated function DestroyEffects()
{
	Super(WeaponFire).DestroyEffects();

	class'BUtil'.static.KillEmitterEffect (MuzzleFlashPulse);
	class'BUtil'.static.KillEmitterEffect (MuzzleFlashMulti);
	class'BUtil'.static.KillEmitterEffect (MuzzleFlashBeam);
}



simulated function SwitchWeaponMode (byte NewMode)
{
	if (NewMode == 0)
	{
		ProjectileClass=Class'A666DeathBall';
		FireRate=0.150000;
		BallisticFireSound.Sound=PulseFireSound;
		FireAnim='Fire';
		FireLoopAnim='';
//		FireEndAnim='';
		MuzzleFlash = MuzzleFlashPulse;
		bLeadTarget=true;
		bInstantHit=false;
		GotoState('ProjectileMode');
		AmmoPerFire=1;
		bSplashDamage=True;
		bRecommendSplashDamage=True;
		BotRefireRate=0.9000;
		WarnTargetPct=0.10000;
	}
	else if (NewMode == 1)
	{
		ProjectileClass=Class'A666BlackHoleBall';
		FireRate=1.250000;
		BallisticFireSound.Sound=MultiFireSound;
		FireAnim='Fire';
		FireLoopAnim='';
//		FireEndAnim='';
		MuzzleFlash = MuzzleFlashPulse;
		bLeadTarget=true;
		bInstantHit=false;
		GotoState('Shotgun');
		AmmoPerFire=6;
		bSplashDamage=True;
		bRecommendSplashDamage=True;
		BotRefireRate=0.8000;
		WarnTargetPct=0.20000;
	}
	else
	{
		ProjectileClass=None;
		FireRate=0.080000;
		BallisticFireSound.Sound=BeamFireSound;
		FireAnim='';
		FireLoopAnim='Idle';
//		FireEndAnim='FireEnd';
		MuzzleFlash = MuzzleFlashBeam;
		bLeadTarget=false;
		bInstantHit=true;
		GotoState('PlasmaBeam');
		AmmoPerFire=3;//1
		FireRecoil=4;
		FireChaos = 0.005;
		bSplashDamage=true;//false;
		bRecommendSplashDamage=true;//false;
		BotRefireRate=0.999000;
		WarnTargetPct=0.010000;
	}
	if (Weapon.bBerserk)
		FireRate *= 0.75;
	if ( Level.GRI.WeaponBerserk > 1.0 )
	    FireRate /= Level.GRI.WeaponBerserk;

	Load=AmmoPerFire;
}


function StartBerserk()
{
	if (BW.CurrentWeaponMode == 3)
    	FireRate = 0.6;
	else if (BW.CurrentWeaponMode == 2)
    	FireRate = 0.08;
	else if (BW.CurrentWeaponMode == 1)
    	FireRate = 1.5;
	else
    	FireRate = 0.15;
   	FireRate *= 0.75;
    FireAnimRate = default.FireAnimRate/0.75;
    ReloadAnimRate = default.ReloadAnimRate/0.75;
}

function StopBerserk()
{
	if (BW.CurrentWeaponMode == 3)
    	FireRate = 0.6;
	else if (BW.CurrentWeaponMode == 2)
    	FireRate = 0.08;
	else if (BW.CurrentWeaponMode == 1)
    	FireRate = 1.5;
	else
    	FireRate = 0.15;
    FireAnimRate = default.FireAnimRate;
    ReloadAnimRate = default.ReloadAnimRate;
}

function StartSuperBerserk()
{
	if (BW.CurrentWeaponMode == 3)
    	FireRate = 0.6;
	else if (BW.CurrentWeaponMode == 2)
    	FireRate = 0.08;
	else if (BW.CurrentWeaponMode == 1)
    	FireRate = 1.5;
	else
    	FireRate = 0.15;
    FireRate /= Level.GRI.WeaponBerserk;
    FireAnimRate = default.FireAnimRate * Level.GRI.WeaponBerserk;
    ReloadAnimRate = default.ReloadAnimRate * Level.GRI.WeaponBerserk;
}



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

	    Weapon.GetViewAxes(X,Y,Z);
    	// the to-hit trace always starts right in front of the eye
	    Start = Instigator.Location + Instigator.EyePosition();

	    StartTrace = Start + X*SpawnOffset.X + Z*SpawnOffset.Z;
    	if ( !Weapon.WeaponCentered() )
		    StartTrace = StartTrace + Weapon.Hand * Y*SpawnOffset.Y;

		Aim = GetFireAim(StartTrace);
		Aim = Rotator(GetFireSpread() >> Aim);

		End = Start + (Vector(Aim)*MaxRange());
		Other = Trace (HitLocation, HitNormal, End, Start, true);

		if (Other != None)
			Aim = Rotator(HitLocation-StartTrace);
	    SpawnProjectile(StartTrace, Aim);

		SendFireEffect(none, vect(0,0,0), StartTrace, 0);
		// Skip the instant fire version which would cause instant trace damage.
		Super(BallisticFire).DoFireEffect();
	}

	function SpawnProjectile (Vector Start, Rotator Dir)
	{
		Proj = Spawn (ProjectileClass,,, Start, Dir);
		Proj.Instigator = Instigator;
	}
}

simulated state Shotgun extends ProjectileMode
{


	function PlayFiring()
	{
		super.PlayFiring();
//		NextSGFireTime = Level.TimeSeconds + FireRate;
		NextSGFireTime = NextFireTime + FireRate;
        NextSGFireTime = FMax(NextSGFireTime, Level.TimeSeconds);
	}
	simulated function EndState()
	{
		NextSGFireTime = NextFireTime;
		NextFireTime -= 1.3;
	}
}

// Used to delay ammo consumtion
simulated event Timer()
{
	super.Timer();
	if (Weapon.Role == ROLE_Authority && ConsumedLoad > 0)
	{
		if (BW != None)
			BW.ConsumeMagAmmo(ThisModeNum,ConsumedLoad);
		else
			Weapon.ConsumeAmmo(ThisModeNum,ConsumedLoad);
	}
	ConsumedLoad=0;

	if (bLaserFiring && (!IsFiring() || !IsInState('PlasmaBeam')))
	{
		class'BUtil'.static.KillEmitterEffect (MuzzleFlashBeam);
		MuzzleFlashBeam=None;
		bLaserFiring=false;
		Weapon.AmbientSound = None;
		A666Centipede(Weapon).SwitchLaser(false);
	}
}


simulated state PlasmaBeam
{
	simulated function bool AllowFire()
	{
		if (!super.AllowFire())
		{
			if (bLaserFiring)
				StopFiring();
			return false;
		}
		return true;
	}

	simulated function bool HasAmmo()
	{
		return GRS9Pistol(Weapon).LaserAmmo > 0;
	}

	simulated function bool CheckWeaponMode()
	{
		return true;
	}

	function DoFireEffect()
	{
		A666Centipede(Weapon).SwitchLaser(true);
		super.DoFireEffect();
	}

	function PlayFiring()
	{
		if (Weapon.HasAnim(FireLoopAnim))
            BW.SafePlayAnim(FireLoopAnim, FireLoopAnimRate, 0.0, ,"FIRE");
	    ClientPlayForceFeedback(FireForce);  // jdf
    	FireCount++;

		CheckClipFinished();

		if (!bLaserFiring)
		{
			if (FireSoundLoop != None)
				Weapon.AmbientSound = FireSoundLoop;
			if (MuzzleFlashBeam == None)
				class'BUtil'.static.InitMuzzleFlash (MuzzleFlashBeam, class'A666LaserFlashEmitter', Weapon.DrawScale*FlashScaleFactor, weapon, FlashBone);
		}
		bLaserFiring=true;

	}
	function ServerPlayFiring()
	{
		CheckClipFinished();

		BW.SafePlayAnim(FireLoopAnim, FireLoopAnimRate, 0.0, ,"FIRE");

		if (FireSoundLoop != None && !bLaserFiring)
			Weapon.AmbientSound = FireSoundLoop;
		bLaserFiring=true;
	}

	function StopFiring()
	{
		class'BUtil'.static.KillEmitterEffect (MuzzleFlashBeam);
		MuzzleFlashBeam=None;
		A666Centipede(Weapon).SwitchLaser(false);
		bLaserFiring=false;
		Weapon.AmbientSound = None;
	}
	simulated function SendFireEffect(Actor Other, vector HitLocation, vector HitNormal, int Surf, optional vector WaterHitLoc)
	{
		BallisticAttachment(Weapon.ThirdPersonActor).BallisticUpdateHit(Other, HitLocation, HitNormal, Surf, true, WaterHitLoc);
	}
}


simulated function bool ImpactEffect(vector HitLocation, vector HitNormal, Material HitMat, Actor Other, optional vector WaterHitLoc)
{
	Weapon.HurtRadius(60.0*BeamPower, 48+48.0*BeamPower, DamageType, 25000, HitLocation);
	return super.ImpactEffect(HitLocation, HitNormal, HitMat, Other, WaterHitLoc);
}
defaultproperties
{
	PulseFireSound=Sound'BWBP_SkrithWar_Sounds.SG_MediumFire'
	MultiFireSound=Sound'BWBP_SkrithWar_Sounds.SG_HeavyFire'
	BeamFireSound=Sound'BW_Core_WeaponSound.VPR.VPR-Fire'
	FireSoundLoop=Sound'BW_Core_WeaponSound.VPR.VPR-LaserLoop'
	SGFireCount=9
	SpawnOffset=(X=20.000000,Y=9.000000,Z=-9.000000)
	BeamPower=4.000000
	TraceRange=(Min=6000.000000,Max=6000.000000)
	Damage=(Min=40.000000,Max=60.000000)
	RangeAtten=0.400000
	WaterRangeAtten=0.800000
	DamageType=Class'BWBP_SWC_Pro.DTA666Laser'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTA666LaserHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTA666Laser'
	PenetrateForce=200
	bPenetrate=True
	MuzzleFlashClass=Class'BWBP_SWC_Pro.A666FlashEmitter'
	XInaccuracy=8.000000
	YInaccuracy=4.000000
	BallisticFireSound=(Sound=Sound'BWBP_SkrithWar_Sounds.SG_MediumFire',Volume=2.200000,Slot=SLOT_Interact,bNoOverride=False)
	bPawnRapidFireAnim=True
	FireLoopAnim="Idle"
	FireEndAnim=
	TweenTime=0.000000
	FireRate=0.150000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_A666Diamond'
	ShakeRotMag=(X=32.000000,Y=8.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=1.500000
	ShakeOffsetMag=(X=-3.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=1.500000
	ProjectileClass=Class'BWBP_SWC_Pro.A666DeathBall'
	WarnTargetPct=0.200000
	aimerror=400.000000
}

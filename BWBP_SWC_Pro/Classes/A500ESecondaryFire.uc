// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=0563239a9610
//=============================================================================
// A500EPrimaryFire.
//
// A500E primary fire is a shotgun blast that spawns corrosive projectiles.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class A500ESecondaryFire extends BallisticProProjectileFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
var int	ProjectileCount;

var   Actor						MuzzleFlashSlow;
var   Actor						MuzzleFlame;
var() sound		FireSoundLoop;
var() sound		FireSound2;
var   bool		bIsZapping;
var() int		Damage;
var   bool	bPendingOwnerZap;
var   float	PendingZapDamage;
var   bool		bIgnited;
struct ImmolateVic
{
	var actor Vic;
	var float Dist;
	var RSDarkFlameSpray Fire;
};




/* ================== Dark Star Stuff ======================= */


simulated function SwitchA500EMode (byte NewMode)
{


	if (Weapon.bBerserk)
		FireRate *= 0.75;
	if ( Level.GRI.WeaponBerserk > 1.0 )
	    FireRate /= Level.GRI.WeaponBerserk;

	Load=AmmoPerFire;
}
event Timer()
{
	super.Timer();
	if (bIgnited && (!IsFiring() ))  //1
	{
		StopFlaming();
	}
}

function StopFlaming()
{
	bIgnited = false;

	if (MuzzleFlame != None)
	{	Emitter(MuzzleFlame).Kill();	MuzzleFlame = None;	}

		Instigator.AmbientSound = BW.UsedAmbientSound;
	Instigator.SoundVolume = Weapon.default.SoundVolume;
}




function FlashMuzzleFlash();

function StopFiring()
{


	bIgnited = false;

	Instigator.AmbientSound = BW.UsedAmbientSound;
	Instigator.SoundVolume = Weapon.default.SoundVolume;
	if (MuzzleFlame != None)
	{
		Emitter(MuzzleFlame).Kill();
		MuzzleFlame = None;
	}
}	

simulated function bool AllowFire()
{
	if (!super.AllowFire() || Instigator.HeadVolume.bWaterVolume)
	{
		if (bIgnited)
			StopFiring();
		return false;
	}
	return true;
}

function float MaxRange()	{	return 800;	}

function DoFireEffect()
{
	local Vector Start, Dir, End, HitLocation, HitNormal;
   	local Rotator Aim;
	local actor Other;
	local float Dist;
	local int i;
	local A500EFlameProjectile Prj;

    // the to-hit trace always starts right in front of the eye
	Start = Instigator.Location + Instigator.EyePosition();
	Aim = GetFireAim(Start);
	Aim = Rotator(GetFireSpread() >> Aim);

	Dir = Vector(Aim);
	End = Start + (Dir*MaxRange());

	Weapon.bTraceWater=true;
	for (i=0;i<20;i++)
	{
		Other = Trace(HitLocation, HitNormal, End, Start, true);
		if (Other == None || Other.bWorldGeometry || Mover(Other) != none || FluidSurfaceInfo(Other) != None || (PhysicsVolume(Other) != None && PhysicsVolume(Other).bWaterVolume))
			break;
		Start = HitLocation + Dir * FMax(32, (Other.CollisionRadius*2 + 4));
	}
	Weapon.bTraceWater=false;

	if (Other == None)
		HitLocation = End;
	if ( (FluidSurfaceInfo(Other) != None) || ((PhysicsVolume(Other) != None) && PhysicsVolume(Other).bWaterVolume) )
		Other = None;

	Dist = VSize(HitLocation-Start);

	//Prj = Spawn (class'RSDarkFlameProjectile',Instigator,, Start, Rotator(HitLocation-Start));
		
	Prj = Spawn (class'A500EFlameProjectile',Instigator,, Start, Rotator(HitLocation-Start));
	if (Prj != None)
	{
		Prj.Instigator = Instigator;
		Prj.InitFlame(HitLocation);
		Prj.bHitWall = Other != None;
	}
//		GetFireControl().FireShot(Start, HitLocation, Dist, Other != None, HitNormal, Instigator);

	A500EAttachment(Weapon.ThirdPersonActor).DarkUpdateFlameHit(Other, HitLocation, HitNormal);

	Super(BallisticFire).DoFireEffect();
}

//Do the spread on the client side
function PlayFiring()
{
//		BW.SafePlayAnim(FireAnim, FireAnimRate, TweenTime, ,"FIRE");
    ClientPlayForceFeedback(FireForce);  // jdf
    FireCount++;

	Instigator.AmbientSound = FireSoundLoop;
	Instigator.SoundVolume = 255;

	if (!bIgnited)
	{
		BW.SafeLoopAnim(FireLoopAnim, FireAnimRate, TweenTime, ,"FIRE");
		bIgnited = true;
		Weapon.PlayOwnedSound(BallisticFireSound.Sound,BallisticFireSound.Slot,BallisticFireSound.Volume,BallisticFireSound.bNoOverride,BallisticFireSound.Radius,BallisticFireSound.Pitch,BallisticFireSound.bAtten);
	}
		
}

function ServerPlayFiring()
{
	if (!bIgnited)
	{
		bIgnited = true;
		Weapon.PlayOwnedSound(BallisticFireSound.Sound,BallisticFireSound.Slot,BallisticFireSound.Volume,BallisticFireSound.bNoOverride,BallisticFireSound.Radius,BallisticFireSound.Pitch,BallisticFireSound.bAtten);
	}
}
defaultproperties
{
	ProjectileCount=4
	FireChaos=0.015000
	XInaccuracy=300.000000
	YInaccuracy=600.000000
	FireSpreadMode=FSM_Circle
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.RX22A.RX22A-Ignite',Volume=1.500000,Slot=SLOT_Interact,bNoOverride=False)
	bLeadTarget=False
	bInstantHit=True
	FireAnim="'"
	FireLoopAnim="'"
	FireEndAnim="'"
	TweenTime=0.000000
	FireRate=0.100000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_A500ECells'
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=1.500000
	ShakeOffsetMag=(X=-3.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=1.500000
	WarnTargetPct=0.200000
}

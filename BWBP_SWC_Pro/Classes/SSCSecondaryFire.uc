// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=b572c63ac396
//=============================================================================
// HVCMk9SecondaryFire.
//
// A powerful, short range charges instant hit type fire. Can overcharge and
// and hurt nearby actors as well as instigator is it's held to long.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class SSCSecondaryFire extends BallisticProInstantFire;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Sounds.uax
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
var() Sound	ChargeSound;
var() float ChargeTime;
var   float	ChargePower;


simulated function PlayPreFire()
{
	//if (SSCSoundBlaster(Weapon).Spiral == None)
	//	class'bUtil'.static.InitMuzzleFlash(HVCMk9LightningGun(Weapon).Spiral, class'HVCMk9_RedSpiral', Weapon.DrawScale, Weapon, 'drum');
	if (!BW.bScopeView)
		BW.SafeLoopAnim('Idle', 2.0, TweenTime, ,"IDLE");
}

// The shot's damage and push scale with the charge (hold time over ChargeTime), as in BW 2.5
function float ResolveDamageFactors(Actor Other, vector TraceStart, vector HitLocation, int PenetrateCount, int WallCount, int WallPenForce, Vector WaterHitLocation)
{
	local float f;

	f = 1;
	if (ChargeTime > 0)
		f = FMin(HoldTime, ChargeTime) / ChargeTime;
	KickForce = f * default.KickForce;
	return super.ResolveDamageFactors(Other, TraceStart, HitLocation, PenetrateCount, WallCount, WallPenForce, WaterHitLocation) * f;
}

function PlayFiring()
{
	

	BW.SafePlayAnim(FireAnim, FireAnimRate, TweenTime, ,"FIRE");
    ClientPlayForceFeedback(FireForce);  // jdf
    FireCount++;

	if (BallisticFireSound.Sound != None)
		Weapon.PlayOwnedSound(BallisticFireSound.Sound,BallisticFireSound.Slot,BallisticFireSound.Volume,BallisticFireSound.bNoOverride,BallisticFireSound.Radius,BallisticFireSound.Pitch,BallisticFireSound.bAtten);
}


simulated function ModeHoldFire()
{
	Instigator.AmbientSound = ChargeSound;
	Instigator.SoundVolume = 255;
	Instigator.SoundPitch = 56;
	//GotoState('Charging');
	ChargeTime = Default.ChargeTime;
	Super.ModeHoldFire();
}



simulated event ModeDoFire()
{
	local float f;

	if (HoldTime < ChargeTime)//was uncommented
	{
		HoldTime = 0;
		ChargeTime = 0;
		return;
	}

	f = (FMin(HoldTime, ChargeTime) / ChargeTime) * default.AmmoPerFire;
	AmmoPerFire = f;
	//log(AmmoPerFire);
	Weapon.AmbientSound = None;

	super.ModeDoFire();
	HoldTime = 0;
	ChargeTime = 0;
}



// Tells the attachment to play fire anims and so on, but without impact effects
function NoHitEffect (Vector Dir, optional vector Start, optional vector HitLocation, optional vector WaterHitLoc)
{
	if (Weapon != None && level.NetMode != NM_Client)
	{
		SendFireEffect(none, Dir, vect(0,0,0), 0, WaterHitLoc);
	}
}
/*
state Charging
{
	function BeginState()
	{
		SetTimer(0.1,true);
		Timer();
	}
	event Timer()
	{
		if (Weapon.AmmoAmount(0) > 0 /*&& ChargePower < 1*/ && HoldTime > ChargeTime)
		{
			if (Weapon.Role == ROLE_Authority)
				Weapon.ConsumeAmmo(0, 1);
			//ChargePower = FMin(1.0, ChargePower + 0.025);
		}
	}
	function EndState()
	{
		SetTimer(0.0,false);
	}
}*/



//BallisticFireSound=(Sound=Sound'BWBP_SkrithWar_Sounds.SSCBowelDisruptor.Tripod',Volume=0.900000)
defaultproperties
{
	ChargeSound=Sound'BW_Core_WeaponSound.LightningGun.LG-Charge'
	ChargeTime=4.000000
	TraceRange=(Min=2000.000000,Max=3000.000000)
	Damage=(Min=40.000000,Max=65.000000)
	DamageType=Class'BWBP_SWC_Pro.DTSSCBowelDisruptor'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTSSCBowelDisruptorHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTSSCBowelDisruptor'
	KickForce=80000
	MuzzleFlashClass=Class'BWBP_SWC_Pro.SSCSecMuzzleFlash'
	XInaccuracy=2.000000
	YInaccuracy=2.000000
	BallisticFireSound=(Sound=Sound'BWBP_SkrithWar_Sounds.SSCBowelDisruptor.MegaDrop',Volume=5.000000)
	bFireOnRelease=True
	FireAnim="Fire2"
	FireEndAnim=
	FireRate=1.000000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_SoundBlasterCharge'
	AmmoPerFire=50
	ShakeRotMag=(X=128.000000,Y=64.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=2.000000
	ShakeOffsetMag=(X=-10.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=2.000000
	BotRefireRate=1.000000
	WarnTargetPct=0.200000
}

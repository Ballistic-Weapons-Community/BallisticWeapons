// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=db42645ce272
//=============================================================================
// A73SecondaryFire.
//
// Bayonette melee attack for the A73
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A74SecondaryFire extends BallisticProInstantFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated event ModeDoFire()
{
	super.ModeDoFire();
	BW.GunLength = BW.default.GunLength;
}
simulated event ModeHoldFire()
{
	super.ModeHoldFire();
	BW.GunLength=1;
}
defaultproperties
{
	TraceRange=(Min=160.000000,Max=160.000000)
	Damage=(Min=80.000000,Max=100.000000)
	DamageType=Class'BWBP_SWC_Pro.DTA74Stab'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTA74StabHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTA74Stab'
	KickForce=100
	HookStopFactor=1.700000
	HookPullForce=100.000000
	bUseRunningDamage=True
	RunningSpeedThresh=1000.000000
	bUseWeaponMag=False
	bReleaseFireOnDie=False
	bIgnoreReload=True
	ScopeDownOn=SDO_PreFire
	BallisticFireSound=(Sound=SoundGroup'BW_Core_WeaponSound.EKS43.EKS-Slash',Radius=32.000000,bAtten=True)
	bAISilent=True
	bFireOnRelease=True
	PreFireAnim="PrepStab"
	FireAnim="Stab"
	TweenTime=0.000000
	FireRate=0.300000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_A74Cells'
	AmmoPerFire=0
	ShakeRotTime=1.000000
	ShakeOffsetMag=(X=5.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=1.000000
	BotRefireRate=0.700000
	WarnTargetPct=0.050000
}

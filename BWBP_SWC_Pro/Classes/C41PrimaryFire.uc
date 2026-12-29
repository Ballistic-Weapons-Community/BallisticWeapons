// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=e57303b153b4
//=============================================================================
// M50PrimaryFire.
//
// Very automatic, bullet style instant hit. Shots are long ranged, powerful
// and accurate when used carefully. The dissadvantages are severely screwed up
// accuracy after firing a shot or two and the rapid rate of fire means ammo
// dissapeares quick.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class C41PrimaryFire extends BallisticProInstantFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Sounds.uax
simulated function SwitchFireMode (byte NewMode)
{
	if (NewMode == 1)
	{
		//if (C41AssaultRifle(Weapon).!bOnStim)
		FireRate = Default.FireRate;

	}
	else if (NewMode == 2)
	{
		FireRate *= 0.75;
	}
	//if (C41AssaultRifle(Weapon).bOnStim)
	//	FireRate *= 0.75;

	if (Weapon.bBerserk)
		FireRate *= 0.75;
	if ( Level.GRI.WeaponBerserk > 1.0 )
	    FireRate /= Level.GRI.WeaponBerserk;

	Load=AmmoPerFire;
}
defaultproperties
{
	TraceRange=(Min=12000.000000,Max=15000.000000)
	Damage=(Min=25.000000,Max=35.000000)
	WaterRangeAtten=0.800000
	DamageType=Class'BWBP_SWC_Pro.DTC41Assault'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTC41AssaultHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTC41AssaultLimb'
	KickForce=20000
	PenetrateForce=175
	bPenetrate=True
	DryFireSound=(Sound=Sound'BW_Core_WeaponSound.D49.D49-DryFire',Volume=0.700000)
	bCockAfterEmpty=True
	MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter'
	FlashScaleFactor=0.800000
	BrassClass=Class'BallisticProV55.Brass_Rifle'
	BrassBone="tip"
	BrassOffset=(X=-80.000000,Y=1.000000)
	XInaccuracy=2.000000
	YInaccuracy=2.000000
	BallisticFireSound=(Sound=Sound'BWBP_SkrithInv_Sounds.C41.C14MFire5',Volume=255.000000,Slot=SLOT_Interact,bNoOverride=False)
	bPawnRapidFireAnim=True
	FireEndAnim=
	TweenTime=0.000000
	FireRate=0.125000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_C41Bullets'
	ShakeRotMag=(X=128.000000,Y=64.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=2.000000
	ShakeOffsetMag=(X=-20.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=2.000000
	WarnTargetPct=0.200000
	aimerror=900.000000
}

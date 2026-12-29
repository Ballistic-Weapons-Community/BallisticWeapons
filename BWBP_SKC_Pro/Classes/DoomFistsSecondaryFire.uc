// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=3c16ce54c039
//=============================================================================
// A909PrimaryFire.
//
// Rapid, two handed jabs with reasonable range. Everything is timed by notifys
// from the anims
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DoomFistsSecondaryFire extends BallisticMeleeFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated function bool HasAmmo()
{
	return true;
}

function StartBerserk()
{
    	FireRate = 0.6;
		Damage = 295;
		HeadMult = 1.102;
		LimbMult = 0.458;
	      DamageType=Class'BWBP_SKC_Pro.DTBERSERK';
    	      DamageTypeHead=Class'BWBP_SKC_Pro.DTBERSERK';
    		DamageTypeArm=Class'BWBP_SKC_Pro.DTBERSERK';
    FireAnimRate = 1.6;
}

function StopBerserk()
{
      FireRate = default.FireRate;
		ApplyFireEffectParams(Params.FireEffectParams[0]); // back to the params' damage
     DamageType=Class'BWBP_SKC_Pro.DTBrawling';
     DamageTypeHead=Class'BWBP_SKC_Pro.DTBrawlingHead';
     DamageTypeArm=Class'BWBP_SKC_Pro.DTBrawlingLimb';
    FireAnimRate = default.FireAnimRate;
}
defaultproperties
{
	SwipePoints(0)=(offset=(Pitch=0,Yaw=3000))
	SwipePoints(1)=(offset=(Pitch=0,Yaw=1500))
	SwipePoints(2)=(offset=(Pitch=0,Yaw=0))
	SwipePoints(3)=(Weight=4,offset=(Yaw=-1500))
	SwipePoints(4)=(Weight=2,offset=(Pitch=0,Yaw=3000))
	WallHitPoint=2
	NumSwipePoints=5
	TraceRange=(Min=80.000000,Max=80.000000)
	Damage=(Min=20.000000,Max=40.000000)
	DamageType=Class'BWBP_SKC_Pro.DTBrawling'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTBrawlingHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTBrawlingLimb'
	KickForce=30000
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.M763.M763Swing',Radius=32.000000,bAtten=True)
	bAISilent=True
	FireAnim="PunchR"
	FireAnimRate=1.700000
	FireRate=1.000000
	AmmoClass=Class'BallisticProV55.Ammo_Knife'
	AmmoPerFire=0
	ShakeRotMag=(X=64.000000,Y=384.000000)
	ShakeRotRate=(X=3500.000000,Y=3500.000000,Z=3500.000000)
	ShakeRotTime=2.000000
	BotRefireRate=0.800000
	WarnTargetPct=0.050000
}

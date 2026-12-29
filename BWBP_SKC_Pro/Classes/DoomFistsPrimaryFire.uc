// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=69f01131750c
//=============================================================================
// A909PrimaryFire.
//
// Rapid, two handed jabs with reasonable range. Everything is timed by notifys
// from the anims
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DoomFistsPrimaryFire extends BallisticMeleeFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated function bool HasAmmo()
{
	return true;
}

function StartBerserk()
{
    	FireRate = 0.4;
		Damage = 135;
		HeadMult = 2.037;
		LimbMult = 0.519;
	      DamageType=Class'BWBP_SKC_Pro.DTBERSERK';
    	      DamageTypeHead=Class'BWBP_SKC_Pro.DTBERSERK';
    		DamageTypeArm=Class'BWBP_SKC_Pro.DTBERSERK';
    		FireAnimRate = 2;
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
	SwipePoints(0)=(offset=(Pitch=0))
	SwipePoints(1)=(offset=(Pitch=0))
	SwipePoints(2)=(offset=(Pitch=0))
	SwipePoints(4)=(offset=(Pitch=0))
	SwipePoints(5)=(offset=(Pitch=0))
	SwipePoints(6)=(offset=(Pitch=0))
	TraceRange=(Min=80.000000,Max=80.000000)
	Damage=(Min=15.000000,Max=20.000000)
	DamageType=Class'BWBP_SKC_Pro.DTBrawling'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTBrawlingHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTBrawlingLimb'
	KickForce=30000
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.M763.M763Swing',Radius=32.000000,bAtten=True)
	bAISilent=True
	FireAnim="Punch"
	FireAnimRate=1.300000
	FireRate=0.550000
	AmmoClass=Class'BallisticProV55.Ammo_Knife'
	AmmoPerFire=0
	ShakeRotMag=(X=64.000000,Y=384.000000)
	ShakeRotRate=(X=3500.000000,Y=3500.000000,Z=3500.000000)
	ShakeRotTime=2.000000
	BotRefireRate=0.800000
	WarnTargetPct=0.050000
}

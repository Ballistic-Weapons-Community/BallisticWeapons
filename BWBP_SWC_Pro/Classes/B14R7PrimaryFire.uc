// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=57f1138e2967
//=============================================================================
// MD24PrimaryFire.
//
// Decent pistol shots that are accurate if the gun is steady enough
//
// by //logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class B14R7PrimaryFire extends BallisticProInstantFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
//Do the spread on the client side
function PlayFiring()
{
	if (BW.MagAmmo - ConsumedLoad < 1)
	{
		BW.IdleAnim = 'OpenIdle';
		BW.ReloadAnim = 'OpenReload';
		FireAnim = 'OpenFire';
	}
	else
	{
		BW.IdleAnim = 'Idle';
		BW.ReloadAnim = 'Reload';
		FireAnim = 'Fire';
	}
	super.PlayFiring();
}

simulated function SwitchAmmoType (bool bNewValue/*byte NewMode*/)
{
	////log("bRubberBullets is: "$B14R7Pistol(BW).bRubberBullets);
	//log("B14R7Primary - NewMode is: "$NewMode);
	//log("B14R7Primary - bNewValue is: "$bNewValue);
	//log("B14R7Primary - bRubberBullets is: "$bRubberBullets);
	if (bNewValue/*NewMode == 1*/)
	{
		KickForce = 20000;//9999;
     		Damage = 3.75;
     		HeadMult = 1.733;
     		LimbMult = 1;
		//log("Rubber damage values:");
		//log(Damage.Min);
		//log(Damage.Max);
		//log(DamageHead.Min);
		//log(DamageHead.Max);
		//log(DamageLimb.Min);
		//log(DamageLimb.Max);
		DamageType=(Class'BWBP_SWC_Pro.DTB14R7PistolRubber');
		DamageTypeHead=(Class'BWBP_SWC_Pro.DTB14R7PistolHeadRubber');
		DamageTypeArm=(Class'BWBP_SWC_Pro.DTB14R7PistolRubber');
		//log(DamageType);
		//log(DamageTypeArm);
		//log(DamageTypeHead);
		//log("Switched ammo");
		GotoState('');
	}
	else
	{
		KickForce = Default.KickForce;
     		ApplyFireEffectParams(Params.FireEffectParams[0]); // back to the params' damage
		//log("Normal damage values:");
		//log(Damage.Min);
		//log(Damage.Max);
		//log(DamageHead.Min);
		//log(DamageHead.Max);
		//log(DamageLimb.Min);
		//log(DamageLimb.Max);
		DamageType=(Class'BWBP_SWC_Pro.DTB14R7Pistol');
		DamageTypeHead=(Class'BWBP_SWC_Pro.DTB14R7PistolHead');
		DamageTypeArm=(Class'BWBP_SWC_Pro.DTB14R7Pistol');
		//log(DamageType);
		//log(DamageTypeArm);
		//log(DamageTypeHead);
		//log("switched ammo - default");
	}


	if (Weapon.bBerserk)
		FireRate *= 0.75;
	if ( Level.GRI.WeaponBerserk > 1.0 )
	    FireRate /= Level.GRI.WeaponBerserk;

	Load=AmmoPerFire;
}
/*
// Figure out the damage, damagetype and potentially change victim, e.g. driver instead of vehicle
// This is called to DoDamage to an actor found by this fire.
// Adjsuts damage based on Range, Penetrates, WallPenetrates, relative velocities and runs Hurt() to do the deed...
function ApplyDamage(Actor Victim, int Damage, Pawn Instigator, vector HitLocation, vector MomentumDir, class<DamageType> DamageType)
{
	super.ApplyDamage(Victim, Damage, Instigator, HitLocation, MomentumDir, DamageType);
//	Victim.TakeDamage(Damage, Instigator, HitLocation, KickForce * Dir, DamageType);
}

*/
defaultproperties
{
	TraceRange=(Max=6000.000000)
	Damage=(Min=35.000000,Max=50.000000)
	WaterRangeAtten=0.500000
	DamageType=Class'BWBP_SWC_Pro.DTB14R7Pistol'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTB14R7PistolHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTB14R7Pistol'
	KickForce=6000
	PenetrateForce=150
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter'
	FlashScaleFactor=0.750000
	BrassClass=Class'BallisticProV55.Brass_Pistol'
	BrassOffset=(X=-10.000000)
	XInaccuracy=4.000000
	YInaccuracy=4.000000
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.MD24.MD24_Fire',Volume=4.000000)
	FireEndAnim=
	TweenTime=0.000000
	FireRate=0.250000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_B14R7Clip'
	ShakeRotMag=(X=64.000000,Y=32.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=2.000000
	ShakeOffsetMag=(X=-5.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=2.000000
	BotRefireRate=0.900000
	WarnTargetPct=0.100000
}

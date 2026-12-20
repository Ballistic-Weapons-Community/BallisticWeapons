// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=e18e26d2753c
//=============================================================================
// D49PrimaryFire.
//
// BANG! You're dead!
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class D66PrimaryFire extends BallisticProInstantFire;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Sounds.uax
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
//var   bool			bSecondary;

simulated function FlashMuzzleFlash()
{
	//if (bSecondary)
	//	D66SecondaryFire(Weapon.GetFireMode(1)).FlashSingleMuzzleFlash();
	//else
		super.FlashMuzzleFlash();
}
simulated function PlayFiring()
{
//	D66Revolver(Weapon).RevolverFired(ThisModeNum);
	super.PlayFiring();
}

simulated event ModeDoFire()
{
	if (!AllowFire())
		return;
	switch(D66Revolver(Weapon).GetBarrelMode())
	{
		case BM_Neither:
			D66Revolver(Weapon).RevolverFired(BM_Neither);
			BW.FireCount++;
	        NextFireTime += FireRate*0.5;
    	    NextFireTime = FMax(NextFireTime, Level.TimeSeconds);
			return;
		case BM_Primary:
			break;
		case BM_Secondary:
			//bSecondary = true;
			break;
		default:
			break;
	}
	super.ModeDoFire();
	//if (bSecondary)
	//	D66Revolver(Weapon).RevolverFired(BM_Secondary);
	//else
		D66Revolver(Weapon).RevolverFired(BM_Primary);
	//bSecondary = false;
}

// The headshot line ("Good, bad, ugly") plays on a headshot, as in BW 2.5
function ApplyDamage(Actor Victim, int Damage, Pawn Instigator, vector HitLocation, vector MomentumDir, class<DamageType> DamageType)
{
	if (DamageType == DamageTypeHead && Pawn(Victim) != None && Vehicle(Victim) == None)
		Weapon.PlaySound(Sound'BWBP_SkrithWar_Sounds.D66Revolver.Good_Bad_Ugly',SLOT_Interact,5,,500);
	super.ApplyDamage(Victim, Damage, Instigator, HitLocation, MomentumDir, DamageType);
}

defaultproperties
{
	TraceRange=(Min=8000.000000,Max=9000.000000)
	Damage=(Min=80.000000,Max=100.000000)
	WaterRangeAtten=0.800000
	DamageType=Class'BWBP_SWC_Pro.DTD66Revolver'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTD66RevolverHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTD66Revolver'
	KickForce=30000
	PenetrateForce=200
	bPenetrate=True
	MuzzleFlashClass=Class'BallisticProV55.D49FlashEmitter'
	FlashScaleFactor=1.200000
	XInaccuracy=4.000000
	YInaccuracy=4.000000
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.D49.D49-FireSingle',Volume=1.200000)
	FireAnim="FireSingle"
	FireEndAnim=
	TweenTime=0.000000
	AmmoClass=Class'BallisticProV55.Ammo_44Magnum'
	ShakeRotMag=(X=64.000000,Y=32.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=2.000000
	ShakeOffsetMag=(X=-5.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=2.000000
	BotRefireRate=0.900000
	WarnTargetPct=0.100000
}

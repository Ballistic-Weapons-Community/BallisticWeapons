// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=b2f97d679a2b
//=============================================================================
// D49SecondaryFire.
//
// Big double barreled revolver shot. Won't not fire both bullets if one of
// two chambers is empty
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class D66SecondaryFire extends BallisticProProjectileFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
//BallisticInstantFire;

var int	ProjectileCount;

function DoFireEffect()
{
	local Vector StartTrace, X, Y, Z, Start, End, HitLocation, HitNormal;
	local Rotator Aim;
	local actor Other;
	local int i;

	D66Revolver(Weapon).LaserAmmo -= 1;
	//log("Laser ammo is: "$D66Revolver(Weapon).LaserAmmo);


    Weapon.GetViewAxes(X,Y,Z);
    // the to-hit trace always starts right in front of the eye
    Start = Instigator.Location + Instigator.EyePosition();
//	StartTrace = Start + X*SpawnOffset.X;
//	if (!Weapon.WeaponCentered())
//		StartTrace = StartTrace + Weapon.Hand * Y*SpawnOffset.Y + Z*SpawnOffset.Z;

    StartTrace = Start + X*SpawnOffset.X + Z*SpawnOffset.Z;
    if(!Weapon.WeaponCentered())
	    StartTrace = StartTrace + Weapon.Hand * Y*SpawnOffset.Y;

	for(i=0; i < ProjectileCount; i++)
	{
		Aim = GetFireAim(StartTrace);
		Aim = Rotator(GetFireSpread() >> Aim);

		End = Start + (Vector(Aim)*MaxRange());
		Other = Trace (HitLocation, HitNormal, End, Start, true);

		if (Other != None)
			Aim = Rotator(HitLocation-StartTrace);
		SpawnProjectile(StartTrace, Aim);
	}

	SendFireEffect(none, vect(0,0,0), StartTrace, 0);
	super.DoFireEffect();
}


simulated function bool HasAmmo()
{
	return D66Revolver(Weapon).LaserAmmo > 0;
}

// Check if there is ammo in clip if we use weapon's mag or is there some in inventory if we don't
simulated function bool AllowFire()
{	if (!CheckWeaponMode())
		return false;
	if (!CheckReloading())
		return false;		// Is weapon busy reloading
	if (D66Revolver(Weapon).LaserAmmo < 1)
		return false;

    return true;
}
defaultproperties
{
	ProjectileCount=1
	SpawnOffset=(X=50.000000,Y=8.000000,Z=-5.000000)
	MuzzleFlashClass=Class'BallisticProV55.E23FlashEmitter'
	FlashBone="tip2"
	FlashScaleFactor=1.200000
	XInaccuracy=4.000000
	YInaccuracy=4.000000
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.VPR.VPR-Fire',Volume=1.300000)
	FireEndAnim=
	TweenTime=0.000000
	AmmoClass=Class'BallisticProV55.Ammo_44Magnum'
	AmmoPerFire=0
	ShakeRotMag=(X=64.000000,Y=32.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=2.000000
	ShakeOffsetMag=(X=-5.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=2.000000
	ProjectileClass=Class'BWBP_SWC_Pro.D66Projectile_Std'
	BotRefireRate=0.900000
	WarnTargetPct=0.100000
}

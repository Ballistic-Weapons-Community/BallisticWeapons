// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=34a0dbafd10e
//=============================================================================
// RX22ASecondaryFire.
//
// Unignited fuel spray. Creates different kinds of fuel deposits depending
// on what it hits. These can be ignited later on.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class RX22ESecondaryFire extends BallisticProProjectileFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
var int	ProjectileCount;

var   Actor		MuzzleFlame;
var   Actor		Heater;

// Get aim then spawn projectile
function DoFireEffect()
{
	local Vector StartTrace, X, Y, Z, Start, End, HitLocation, HitNormal;
	local Rotator Aim;
	local actor Other;
	local int i;



    Weapon.GetViewAxes(X,Y,Z);
    // the to-hit trace always starts right in front of the eye
    Start = Instigator.Location + Instigator.EyePosition();
//	StartTrace = Start + X*SpawnOffset.X;
//	if (!Weapon.WeaponCentered())
//		StartTrace = StartTrace + Weapon.Hand * Y*SpawnOffset.Y + Z*SpawnOffset.Z;

    StartTrace = Start + X*SpawnOffset.X + Z*SpawnOffset.Z;
    if(!Weapon.WeaponCentered())
	    StartTrace = StartTrace + Weapon.Hand * Y*SpawnOffset.Y;
	
	ApplyRecoil();
	for(i=0; i < ProjectileCount; i++)
	{
		Aim = GetFireAim(StartTrace);
		//log("Aim (StarTrace) is: "$Aim);
		Aim = Rotator(GetFireSpread() >> Aim);
		//log("Aim (GetFireSpread) is: "$Aim);
		//End = Start + (Vector(Aim)/* *MaxRange() */);
		End = Start + (Vector(Aim)*MaxRange());
		Other = Trace (HitLocation, HitNormal, End, Start, true);
		//log("End is: "$End);
		//log("Other is: "$Other);
		if (Other != None && (!Other.IsA('RX22ETank')))
			Aim = Rotator(HitLocation-StartTrace);
		SpawnProjectile(StartTrace, Aim);
	}

	SendFireEffect(none, vect(0,0,0), StartTrace, 0);
	//super.DoFireEffect();
}
function SpawnProjectile (Vector Start, Rotator Dir)
{
	Proj = Spawn (ProjectileClass,,, Start, Dir);
	Proj.Instigator = Instigator;
}

simulated function InitEffects()
{
	if (AIController(Instigator.Controller) != None)
		return;
	if (Heater == None || Heater.bDeleteMe )
		class'BUtil'.static.InitMuzzleFlash (Heater, class'RX22AHeater', Weapon.DrawScale*FlashScaleFactor, weapon, 'tip');
	RX22AHeater(Heater).SetHeat(0.0);
	RX22EFlamer(Weapon).Heater = RX22AHeater(Heater);
	
}

simulated function DestroyEffects()
{
	Super.DestroyEffects();
	if (Heater != None)
		Heater.Destroy();
	if (MuzzleFlame != None)
		MuzzleFlame.Destroy();
}
defaultproperties
{
	ProjectileCount=1
	SpawnOffset=(X=80.000000,Y=8.000000,Z=-7.000000)
	FireChaos=0.020000
	XInaccuracy=10.000000
	YInaccuracy=10.000000
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.DarkStar.Dark-Fire',Slot=SLOT_Interact,bNoOverride=False)
	bSplashDamage=True
	bRecommendSplashDamage=True
	FireAnim="FireLoop"
	FireEndAnim=
	FireRate=1.000000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_RX22EFlamerGas'
	AmmoPerFire=5
	ShakeRotMag=(X=32.000000,Y=8.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=1.500000
	ShakeOffsetMag=(X=-3.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=1.500000
	ProjectileClass=Class'BWBP_SWC_Pro.RX22EBallProjectile'
	WarnTargetPct=0.200000
}

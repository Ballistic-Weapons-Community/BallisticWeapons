// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=28791f867923
//=============================================================================
// RX22ASecondaryFire.
//
// Unignited fuel spray. Creates different kinds of fuel deposits depending
// on what it hits. These can be ignited later on.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class MagniPrimaryFire extends BallisticProProjectileFire;

#exec OBJ LOAD FILE=BWBP_Vehicles_Sound.uax
var int	ProjectileCount;
var() Actor						MuzzleFlash2;		// The muzzleflash actor



simulated function bool AllowFire()
{
	local bool bResult;

	AmmoPerFire=1;
	bResult=super.AllowFire();
	AmmoPerFire=2;

	return bResult;
}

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
	
	//start of stuff from original dofireeffect to fix recoil
	Aim = GetFireAim(StartTrace);
	Aim = Rotator(GetFireSpread() >> Aim);

	End = Start + (Vector(Aim)*MaxRange());
	Other = Trace (HitLocation, HitNormal, End, Start, true);
	ApplyRecoil();
	//end of stuff

	if (Other != None)
		Aim = Rotator(HitLocation-StartTrace);

	for(i=0; i < ProjectileCount; i++)
	{
		Aim = GetFireAim(StartTrace);
		//log("Aim (StarTrace) is: "$Aim);
		Aim = Rotator(GetFireSpread() >> Aim);
		//log("Aim (GetFireSpread) is: "$Aim);
		End = Start + (Vector(Aim)/* *MaxRange() */);
		Other = Trace (HitLocation, HitNormal, End, Start, true);
		//log("End is: "$End);
		//log("Other is: "$Other);
		if (Other != None && (!Other.IsA('RX22ATank')))
			Aim = Rotator(HitLocation-StartTrace);
		SpawnProjectile(StartTrace, Aim);
	}

	SendFireEffect(none, vect(0,0,0), StartTrace, 0); //before 7/27/16
	//Super.DoFireEffect();//was commented out before 7/27/16
}
function SpawnProjectile (Vector Start, Rotator Dir)
{
	Proj = Spawn (ProjectileClass,,, Start, Dir);
	if (Proj != None)
		Proj.Instigator = Instigator;
}

/*function InitEffects()
{
}*/

function InitEffects()
{
	if (AIController(Instigator.Controller) != None)
		return;

   	if ((MuzzleFlashClass != None) && ((MuzzleFlash == None) || MuzzleFlash.bDeleteMe) )
		class'BUtil'.static.InitMuzzleFlash (MuzzleFlash, MuzzleFlashClass, Weapon.DrawScale*FlashScaleFactor, weapon, FlashBone);
   	
	if ((MuzzleFlashClass != None) && ((MuzzleFlash2 == None) || MuzzleFlash2.bDeleteMe) )
		class'BUtil'.static.InitMuzzleFlash (MuzzleFlash2, MuzzleFlashClass, Weapon.DrawScale*FlashScaleFactor, weapon, 'tip2');
}


event ModeDoFire()
{
	if (!MagniCannon(Weapon).bLeftLoaded && MagniCannon(Weapon).bRightLoaded)
		MagniSecondaryFire(BW.BFireMode[1]).ModeDoFire();
	else
		super.ModeDoFire();
}

function FlashMuzzleFlash()
{
	local Coords C;
	local vector Start;
	local Actor MuzzleSmoke;

    if ( (Level.NetMode == NM_DedicatedServer) || (AIController(Instigator.Controller) != None) )
		return;
	if (!Instigator.IsFirstPerson() || PlayerController(Instigator.Controller).ViewTarget != Instigator)
		return;

	//BW.BFireMode[1].MuzzleFlash.Trigger(Weapon, Instigator);
	//MagniSecondaryFire(BW.BFireMode[1]).MuzzleFlash.Trigger(Weapon, Instigator);
	//MuzzleFlash.Trigger(Weapon, Instigator);
	//MagniSecondaryFire(BW.BFireMode[1]).MuzzleFlash2.Trigger(Weapon, Instigator);

    if (MuzzleFlash2 != None)
    {
	C = Weapon.GetBoneCoords('tip2');
        MuzzleFlash2.Trigger(Weapon, Instigator);
    }
    if (MuzzleFlash != None)
    {
	C = Weapon.GetBoneCoords('tip');
        MuzzleFlash.Trigger(Weapon, Instigator);
    }

	if (!class'BallisticMod'.default.bMuzzleSmoke)
		return;
	C = Weapon.GetBoneCoords('tip2');
	Start = C.Origin + C.XAxis * -5 + C.YAxis * 3 + C.ZAxis * 0;
	MuzzleSmoke = Spawn(class'MRT6Smoke', weapon,, Start, Rotator(C.XAxis));
	C = Weapon.GetBoneCoords('tip');
	Start = C.Origin + C.XAxis * -5 + C.YAxis * 3 + C.ZAxis * 0;
	MuzzleSmoke = Spawn(class'MRT6Smoke', weapon,, Start, Rotator(C.XAxis));

	if (!bBrassOnCock)
		EjectBrass();
}

simulated function DestroyEffects()
{
	Super.DestroyEffects();
}

function EjectBrass()
{
	BrassBone='EjectorL';
	BrassClass=Class'BWBP_SWC_Pro.Brass_MiniThorLeft';
	super.EjectBrass();
	BrassBone='EjectorR';
	BrassClass=Class'BWBP_SWC_Pro.Brass_MiniThorRight';
	super.EjectBrass();
}
simulated function ApplyFireEffectParams(FireEffectParams params)
{
	super.ApplyFireEffectParams(params);
	ProjectileClass = class'MagniShell';
	default.ProjectileClass = class'MagniShell';
}

defaultproperties
{
	ProjectileCount=2
	SpawnOffset=(X=100.000000,Y=8.000000,Z=-7.000000)
	bCockAfterFire=True
	MuzzleFlashClass=Class'BWBP_SWC_Pro.MagniMuzzleFlash'
	BrassClass=Class'BWBP_SWC_Pro.Brass_Minithor'
	BrassBone="EjectorR"
	bBrassOnCock=True
	BrassOffset=(X=-30.000000,Y=-5.000000,Z=5.000000)
	FireChaos=0.020000
	XInaccuracy=1200.000000
	YInaccuracy=20.000000
	FireSpreadMode=FSM_Circle
	BallisticFireSound=(Sound=Sound'BWBP_Vehicles_Sound.ThorTank.ThorTankCannon',Slot=SLOT_Interact,bNoOverride=False)
	bSplashDamage=True
	bRecommendSplashDamage=True
	FireEndAnim=
	FireRate=0.150000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_Magni'
	AmmoPerFire=2
	ShakeRotMag=(X=32.000000,Y=8.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=1.500000
	ShakeOffsetMag=(X=-3.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=1.500000
	ProjectileClass=Class'BWBP_SWC_Pro.MagniShell'
	WarnTargetPct=0.200000
}

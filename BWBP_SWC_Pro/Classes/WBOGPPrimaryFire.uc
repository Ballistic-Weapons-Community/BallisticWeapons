// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=21e693ec2968
//=============================================================================
// BOGPPrimaryFire.
//
// Fires either an explode on impact grenade, or a burning hot flare to set players ablaze!
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class WBOGPPrimaryFire extends BallisticProProjectileFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
var() BUtil.FullSound			FlareFireSound;

// Has it been cocked?, otherwise we can't fire!.
simulated function bool AllowFire()
{
	//if(BW.bNeedCock)
	//	return false;

	return Super.AllowFire();
}


// Get aim then spawn projectile
function DoFireEffect()
{
    local Vector StartTrace, X, Y, Z, Start, End, HitLocation, HitNormal;
    local Rotator Aim;
	local actor Other;

    Weapon.GetViewAxes(X,Y,Z);
    // the to-hit trace always starts right in front of the eye
    Start = Instigator.Location + Instigator.EyePosition();
//	StartTrace = Start + X*SpawnOffset.X;
//	if (!Weapon.WeaponCentered())
//		StartTrace = StartTrace + Weapon.Hand * Y*SpawnOffset.Y + Z*SpawnOffset.Z;

    StartTrace = Start + X*SpawnOffset.X + Z*SpawnOffset.Z;
    if ( !Weapon.WeaponCentered() )
	    StartTrace = StartTrace + Weapon.Hand * Y*SpawnOffset.Y;

	Aim = GetFireAim(StartTrace);
	Aim = Rotator(GetFireSpread() >> Aim);

	End = Start + (Vector(Aim)*MaxRange());
	Other = Trace (HitLocation, HitNormal, End, Start, true);

	if (Other != None)
		Aim = Rotator(HitLocation-StartTrace);
    SpawnProjectile(StartTrace, Aim);

	SendFireEffect(none, vect(0,0,0), StartTrace, 0);
	Super(BallisticFire).DoFireEffect();
}

function SpawnProjectile(Vector Start, Rotator Dir)
{
	//if(!WBOGPPistol(Weapon).bUseFlare)
		Proj = Spawn (ProjectileClass,,, Start, Dir);
	/*else
		Proj = Spawn (Class'BallisticProV55.BOGPFlare',,, Start, Dir);*/

	Proj.Instigator = Instigator;
}

function ServerPlayFiring()
{
	/*if(WBOGPPistol(Weapon).bUseFlare)
		BallisticFireSound = FlareFireSound;
	else*/
		BallisticFireSound = Default.BallisticFireSound;

	Super.ServerPlayFiring();
}

function PlayFiring()
{
	/*if(WBOGPPistol(Weapon).bUseFlare)
		BallisticFireSound = FlareFireSound;
	else*/
		BallisticFireSound = Default.BallisticFireSound;

	WBOGPPistol(Weapon).bHideHead = true;

	Super.PlayFiring();
}
defaultproperties
{
	FlareFireSound=(Sound=Sound'BW_Core_WeaponSound.BOGP.BOGP_FlareFire',Volume=2.000000,Radius=255.000000,Pitch=1.000000,bNoOverride=True)
	SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
	MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
	FlashBone="Muzzle"
	BallisticFireSound=(Sound=SoundGroup'BW_Core_WeaponSound.BOGP.BOGP_Fire',Volume=1.750000)
	bTossed=True
	bModeExclusive=False
	PreFireAnim=
	FireForce="AssaultRifleAltFire"
	FireRate=0.100000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_WBOGPGrenades'
	ShakeRotTime=2.000000
	ShakeOffsetMag=(X=-20.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=2.500000
	ProjectileClass=Class'BWBP_SWC_Pro.WBortStickyProjectile'
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
}

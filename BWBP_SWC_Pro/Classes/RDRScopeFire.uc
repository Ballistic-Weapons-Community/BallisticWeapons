// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=14236fa59172
//=============================================================================
// BallisticScopeFire.
//
// Use this for when a firemode should use the scope or sights.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class RDRScopeFire extends BallisticFire;

// Match ammo to other mode
simulated function PostBeginPlay()
{
	if (ThisModeNum == 0 && Weapon.AmmoClass[1] != None)
		AmmoClass = Weapon.AmmoClass[1];
	else if (Weapon.AmmoClass[0] != None)
		AmmoClass = Weapon.AmmoClass[0];
	super.PostBeginPlay();
}
// Allow scope down when cocking
simulated function bool CheckReloading()
{
	if (BW.bScopeView && BW.ReloadState == RS_Cocking)
		return true;
	return super.CheckReloading();
}
// Send sight key release event to weapon
simulated event ModeDoFire()
{
	if (AllowFire() && Instigator.IsLocallyControlled() && BW != None)
    	BW.ScopeViewRelease();
}
// Send sight key press event to weapon
simulated function PlayPreFire()
{
	if (Instigator.IsLocallyControlled() && BW != None)
		BW.ScopeView();
}
defaultproperties
{
	bUseWeaponMag=False
	bFireOnRelease=True
	bModeExclusive=False
	FireAnim=
	TweenTime=0.000000
	FireRate=0.200000
	AmmoClass=Class'BallisticProV55.Ammo_X4Knife'
	AmmoPerFire=0
	BotRefireRate=0.300000
}

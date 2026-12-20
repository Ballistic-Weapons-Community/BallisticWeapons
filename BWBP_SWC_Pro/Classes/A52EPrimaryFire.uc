// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=e0cd5b7dee80
//=============================================================================
// A52EPrimaryFire.
//
// A52E Grenade thrown overhand
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class A52EPrimaryFire extends BallisticHandGrenadeFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
defaultproperties
{
	NoClipPreFireAnim="ThrowNoClip"
	SpawnOffset=(X=25.000000,Y=10.000000,Z=2.000000)
	BrassBone="tip"
	BrassOffset=(X=-20.000000,Z=-2.000000)
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.NRP57.NRP57-Throw',Radius=32.000000,bAtten=True)
	PreFireAnim="PrepThrow"
	FireAnim="Throw"
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_A52EGrenades'
	ShakeRotMag=(X=32.000000,Y=8.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=1.500000
	ShakeOffsetMag=(X=-3.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=1.500000
	ProjectileClass=Class'BWBP_SWC_Pro.A52EThrown'
}

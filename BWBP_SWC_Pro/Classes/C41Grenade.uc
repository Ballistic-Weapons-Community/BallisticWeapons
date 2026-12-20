// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=23e2be8dbef8
//=============================================================================
// M50Grenade.
//
// Grenade fired by M900 Attached grenade launcher.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class C41Grenade extends BallisticGrenade;

#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
defaultproperties
{
	DetonateOn=DT_Impact
	bNoInitialSpin=True
	bAlignToVelocity=True
	DetonateDelay=1.000000
	ImpactDamage=125
	ImpactDamageType=Class'BWBP_SWC_Pro.DTC41Grenade'
	ImpactManager=Class'BallisticProV55.IM_Grenade'
	TrailClass=Class'BallisticProV55.M50GrenadeTrail'
	TrailOffset=(X=-8.000000)
	MyRadiusDamageType=Class'BWBP_SWC_Pro.DTC41GrenadeRadius'
	SplashManager=Class'BallisticProV55.IM_ProjWater'
	ShakeRadius=512.000000
	MotionBlurRadius=380.000000
	MotionBlurFactor=3.000000
	MotionBlurTime=4.000000
	Damage=125.000000
	MyDamageType=Class'BWBP_SWC_Pro.DTC41GrenadeRadius'
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.M900.M900Grenade'
	RotationRate=(Roll=0)
}

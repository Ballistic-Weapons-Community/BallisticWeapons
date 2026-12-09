// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=7f8826bb24ac
//=============================================================================
// R78NSPrimaryFire.
//
// Very accurate, long ranged and powerful bullet fire. Headshots are
// especially dangerous.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class R78NSPrimaryFire extends BallisticProInstantFire;

#exec OBJ LOAD FILE=BWBP_SKBP10_Sounds.uax
var() sound		PowerFireSound;
var() sound		SuperFireSound;
var() sound		MegaFireSound;
var() sound		SpecialFireSound;

simulated event ModeDoFire()
{
	if (R78NSRifle(Weapon).SKCamoIndex == 8) 
		     BallisticFireSound.Sound=PowerFireSound;
	else if (R78NSRifle(Weapon).SKCamoIndex == 5 || R78NSRifle(Weapon).SKCamoIndex == 4) 
		     BallisticFireSound.Sound=SuperFireSound;
	else if (R78NSRifle(Weapon).SKCamoIndex == 7) 
		     BallisticFireSound.Sound=MegaFireSound;
	else if (R78NSRifle(Weapon).SKCamoIndex == 6) 
		     BallisticFireSound.Sound=SpecialFireSound;
	Super.ModeDoFire();

}
defaultproperties
{
	PowerFireSound=Sound'BWBP_SKBP10_Sounds.X82.X82-Fire3'
	SuperFireSound=Sound'BWBP_SKBP10_Sounds.R78NS.R78NS-Fire2'
	MegaFireSound=Sound'BWBP_SKBP10_Sounds.R78NS.R78NS-Fire3'
	SpecialFireSound=Sound'BWBP_SKBP10_Sounds.R78NS.R78NS-Fire4'
	TraceRange=(Min=12500.000000,Max=12500.000000)
	Damage=(Min=95.000000,Max=105.000000)
	WaterRangeAtten=0.800000
	DamageType=Class'BWBP_SKC_Pro.DTR98Rifle'
	DamageTypeHead=Class'BWBP_SKC_Pro.DTR98RifleHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DTR98Rifle'
	KickForce=25000
	PenetrateForce=125
	bPenetrate=True
	bCockAfterFire=True
	MuzzleFlashClass=Class'BallisticProV55.R78FlashEmitter'
	BrassClass=Class'BallisticProV55.Brass_Rifle'
	bBrassOnCock=True
	BrassOffset=(X=-10.000000,Y=1.000000,Z=-1.000000)
	FireChaos=1.250000
	XInaccuracy=2.500000
	YInaccuracy=4.500000
	BallisticFireSound=(Sound=Sound'BWBP_SKBP10_Sounds.R78NS.R78NS-Fire')
	FireEndAnim=
	FireAnimRate=1.500000
	TweenTime=0.000000
	FireRate=0.300000
	AmmoClass=Class'BallisticProV55.Ammo_42Rifle'
	ShakeRotMag=(X=400.000000,Y=32.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=2.000000
	ShakeOffsetMag=(X=-5.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=2.000000
	BotRefireRate=0.200000
	WarnTargetPct=0.050000
	aimerror=400.000000
}

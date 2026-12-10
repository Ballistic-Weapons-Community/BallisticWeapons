// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=e7f548ddb4c3
//=============================================================================
// DTVPRLaserHead.
//
// DT for VPR laser headshots.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA666LaserHead extends DT_BWMiscDamage;


static function class<Effects> GetPawnDamageEffect( vector HitLocation, float Damage, vector Momentum, Pawn Victim, bool bLowDetail )
{
	if (PlayerController(Victim.Controller) != None)
		PlayerController(Victim.Controller).ClientFlash(default.FlashF, default.FlashV);
	return super.GetPawnDamageEffect(HitLocation, Damage, Momentum, Victim, bLowDetail);
}
defaultproperties
{
	FlashF=0.300000
	FlashV=(X=2000.000000,Y=2000.000000,Z=1500.000000)
	DeathStrings(0)="%k swept %kh Centipede laser across %o's stunned face."
	DeathStrings(1)="%o's head was caught up in %k's A666 laser-beam."
	DeathStrings(2)="%k's A666 beam cauterized %o's head in half."
	BloodManagerName="BallisticProV55.BloodMan_GRS9Laser"
	bIgniteFires=True
	DamageDescription=",Laser,"
	MinMotionBlurDamage=5.000000
	MotionBlurDamageRange=20.000000
	MotionBlurFactor=3.000000
	bUseMotionBlur=True
	WeaponClass=Class'BWBP_SWC_Pro.A666Centipede'
	DeathString="%k swept %kh Centipede laser across %o's stunned face."
	FemaleSuicide="%o scorched her own head off with an A666."
	MaleSuicide="%o scorched his own head off with an A666."
	bInstantHit=True
	GibModifier=3.000000
	GibPerterbation=0.200000
	KDamageImpulse=1000.000000
}

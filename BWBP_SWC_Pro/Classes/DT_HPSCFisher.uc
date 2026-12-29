// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=4978148959f9
//=============================================================================
// DT_HVCFisher.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class DT_HPSCFisher extends DT_BWMiscDamage;


static function class<Effects> GetPawnDamageEffect( vector HitLocation, float Damage, vector Momentum, Pawn Victim, bool bLowDetail )
{
	if (PlayerController(Victim.Controller) != None)
		PlayerController(Victim.Controller).ClientFlash(default.FlashF, default.FlashV);
	return super.GetPawnDamageEffect(HitLocation, Damage, Momentum, Victim, bLowDetail);
}
defaultproperties
{
	FlashV=(X=800.000000,Y=800.000000,Z=2000.000000)
	DeathStrings(0)="%k fished %o out of the water with %kh lightning gun"
	DeathStrings(1)="%o swam too near lightning crazy %k."
	DeathStrings(2)="%k blew %o out of the water with a depth charge."
	DeathStrings(3)="%k did %kh electric eel impression on %o."
	FemaleSuicides(0)="%o found a sting-ray."
	FemaleSuicides(1)="%o tried some lightning fishing and blew herself to hell."
	FemaleSuicides(2)="%o fished herself out of the water."
	FemaleSuicides(3)="%o successfuly made a flash bang."
	MaleSuicides(0)="%o found a sting-ray."
	MaleSuicides(1)="%o tried some lightning fishing and blew himself to hell."
	MaleSuicides(2)="%o fished himself out of the water."
	MaleSuicides(3)="%o successfuly made a flash bang."
	BloodManagerName="BallisticProV55.BloodMan_Blunt"
	bIgniteFires=True
	DamageDescription=",Electro,GearSafe,Hazard,"
	WeaponClass=Class'BWBP_SWC_Pro.HPSCMk3LightningGun'
	DeathString="%k fished %o out of the water with %kh lightning gun"
	FemaleSuicide="%o found a sting-ray."
	MaleSuicide="%o found a sting-ray."
	bInstantHit=True
	bCauseConvulsions=True
	GibModifier=2.000000
	GibPerterbation=0.700000
	KDamageImpulse=20000.000000
}

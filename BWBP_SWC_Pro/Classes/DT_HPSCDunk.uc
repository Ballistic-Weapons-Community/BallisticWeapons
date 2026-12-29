// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=f5e87b883dd7
//=============================================================================
// DT_HVCDunk.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class DT_HPSCDunk extends DT_BWMiscDamage;


static function class<Effects> GetPawnDamageEffect( vector HitLocation, float Damage, vector Momentum, Pawn Victim, bool bLowDetail )
{
	if (PlayerController(Victim.Controller) != None)
		PlayerController(Victim.Controller).ClientFlash(default.FlashF, default.FlashV);
	return super.GetPawnDamageEffect(HitLocation, Damage, Momentum, Victim, bLowDetail);
}
defaultproperties
{
	FlashF=0.350000
	FlashV=(X=400.000000,Y=400.000000,Z=1500.000000)
	FemaleSuicides(0)="%o went wading with her lightning gun."
	FemaleSuicides(1)="%o shrieked and flapped around in the water with her HPSC."
	FemaleSuicides(2)="A suicidal %o flung herself and her lightning gun into the water."
	FemaleSuicides(3)="%o floated to the surface."
	MaleSuicides(0)="%o went wading with his lightning gun."
	MaleSuicides(1)="%o shrieked and flapped around in the water with his HPSC."
	MaleSuicides(2)="A suicidal %o flung himself and his lightning gun into the water."
	MaleSuicides(3)="%o floated to the surface."
	bIgniteFires=True
	DamageDescription=",Electro,Hazard,"
	WeaponClass=Class'BWBP_SWC_Pro.HPSCMk3LightningGun'
	DeathString="%k zapped %o."
	FemaleSuicide="%o floated to the surface."
	MaleSuicide="%o floated to the surface."
	bArmorStops=False
	bInstantHit=True
	bNeverSevers=True
	GibModifier=0.000000
	GibPerterbation=0.700000
}

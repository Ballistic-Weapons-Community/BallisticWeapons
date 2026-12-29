// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=77b79b0d1fcc
//=============================================================================
// DT_HVCOverheat.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class DT_HPSCOverheat extends DT_BWMiscDamage;

#exec OBJ LOAD FILE=XGameShaders.utx
static function class<Effects> GetPawnDamageEffect( vector HitLocation, float Damage, vector Momentum, Pawn Victim, bool bLowDetail )
{
	if (PlayerController(Victim.Controller) != None)
		PlayerController(Victim.Controller).ClientFlash(default.FlashF, default.FlashV);
	return super.GetPawnDamageEffect(HitLocation, Damage, Momentum, Victim, bLowDetail);
}
defaultproperties
{
	FlashF=0.100000
	FlashV=(X=2000.000000,Y=600.000000,Z=600.000000)
	DeathStrings(0)="%o was overheated by %k."
	DeathStrings(1)="%k overcharged %kh lightning gun in %o's face."
	FemaleSuicides(0)="%o forgot to release the trigger of her HPSC."
	FemaleSuicides(1)="%o obliterated herself with her overcharged lightning gun."
	FemaleSuicides(2)="%o's lightning gun blew up in her face."
	MaleSuicides(0)="%o forgot to release the trigger of his HPSC."
	MaleSuicides(1)="%o obliterated himself with his overcharged lightning gun."
	MaleSuicides(2)="%o's lightning gun blew up in his face."
	BloodManagerName="BallisticProV55.BloodMan_Lightning"
	ShieldDamage=15
	bIgniteFires=True
	DamageDescription=",Electro,Hazard,"
	WeaponClass=Class'BWBP_SWC_Pro.HPSCMk3LightningGun'
	DeathString="%o was overheated by %k."
	FemaleSuicide="%o forgot to release the trigger of her HPSC."
	MaleSuicide="%o forgot to release the trigger of his HPSC."
	bInstantHit=True
	bCauseConvulsions=True
	bCausesBlood=False
	bFlaming=True
	GibModifier=1.500000
	DamageOverlayMaterial=Shader'XGameShaders.PlayerShaders.WeaponUDamageShader'
	DamageOverlayTime=0.900000
	GibPerterbation=0.400000
	KDamageImpulse=20000.000000
}

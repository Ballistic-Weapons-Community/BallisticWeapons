// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=047db78afeb0
//=============================================================================
// DT_HVCRedLightning.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class DT_HPSCLightningBolt extends DT_BWMiscDamage;

#exec OBJ LOAD FILE=XGameShaders.utx
static function class<Effects> GetPawnDamageEffect( vector HitLocation, float Damage, vector Momentum, Pawn Victim, bool bLowDetail )
{
	if (PlayerController(Victim.Controller) != None)
		PlayerController(Victim.Controller).ClientFlash(default.FlashF, default.FlashV);
	return super.GetPawnDamageEffect(HitLocation, Damage, Momentum, Victim, bLowDetail);
}
defaultproperties
{
	FlashF=0.300000
	FlashV=(X=2000.000000,Y=600.000000,Z=600.000000)
	DeathStrings(0)="%o was torn apart by %k's purple lightning."
	DeathStrings(1)="%o's unfortunate head was seared off by %k's purple lightning."
	DeathStrings(2)="%k ruthlessly charred %o with purple lightning."
	DeathStrings(3)="%k sent burning purple lightning into %o's chest."
	DeathStrings(4)="%k exerted the wrath of Prince on %o."
	BloodManagerName="BallisticProV55.BloodMan_Lightning"
	ShieldDamage=15
	bIgniteFires=True
	DamageDescription=",Electro,"
	WeaponClass=Class'BWBP_SWC_Pro.HPSCMk3LightningGun'
	DeathString="%o was torn apart by %k's purple lightning."
	FemaleSuicide="%o was struck down by the hand of satan."
	MaleSuicide="%o was struck down by the hand of satan."
	bInstantHit=True
	bCauseConvulsions=True
	bFlaming=True
	GibModifier=1.500000
	DamageOverlayMaterial=Shader'XGameShaders.PlayerShaders.WeaponUDamageShader'
	DamageOverlayTime=0.900000
	GibPerterbation=0.400000
	KDamageImpulse=20000.000000
	VehicleDamageScaling=1.300000
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=2b77ad83a560
//=============================================================================
// DTMRS138Tazer.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class DTB14R7Tazer extends DT_BWMiscDamage;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=XGameShaders.utx
static function class<Effects> GetPawnDamageEffect( vector HitLocation, float Damage, vector Momentum, Pawn Victim, bool bLowDetail )
{
	if (PlayerController(Victim.Controller) != None)
		PlayerController(Victim.Controller).ClientFlash(default.FlashF, default.FlashV);
	return super.GetPawnDamageEffect(HitLocation, Damage, Momentum, Victim, bLowDetail);
}
defaultproperties
{
	FlashF=-0.250000
	FlashV=(X=800.000000,Y=800.000000,Z=2000.000000)
	DeathStrings(0)="%o was electrified by %k's B14R7."
	DeathStrings(1)="%k zapped %o good with %kh Blart."
	bCanBeBlocked=True
	ShieldDamage=15
	DamageDescription=",Blunt,Electro"
	ImpactManager=Class'BallisticProV55.IM_MRS138TazerHit'
	WeaponClass=Class'BWBP_SWC_Pro.B14R7Pistol'
	DeathString="%o was electrified by %k's B14R7."
	FemaleSuicide="%o zapped herself."
	MaleSuicide="%o zapped himself."
	bArmorStops=False
	bInstantHit=True
	bCauseConvulsions=True
	bNeverSevers=True
	PawnDamageSounds(0)=SoundGroup'BW_Core_WeaponSound.MRS38.RSS-ElectroFlesh'
	DamageOverlayMaterial=Shader'XGameShaders.PlayerShaders.LightningHit'
	DamageOverlayTime=0.900000
	GibPerterbation=0.250000
	VehicleDamageScaling=0.250000
	VehicleMomentumScaling=0.050000
}

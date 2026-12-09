// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=1c0aeeb1b9df
//=============================================================================
// DTA999Blades.
//
// Damagetype for A999 Blades
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA999Block extends DT_BWBlade;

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
	DeathStrings(0)="%o was electrified by hitting %k's A999 blades."
	DeathStrings(1)="%k gave %o a shocking surprise."
	DeathStrings(2)="%k turned %o into burnt meat."
	DeathStrings(3)="%o was shocked by %k's A999 blades."
	DeathStrings(4)="%k made %o pay for their hubris with some electrified Skrith Blades."
	bCanBeBlocked=False
	ShieldDamage=10
	DamageDescription=",Electro,"
	WeaponClass=Class'BWBP_SWC_Pro.A999SkrithBlades'
	DeathString="%k did %kh Skrith impression on %o."
	FemaleSuicide="%o stabbed herself with her A999 blades."
	MaleSuicide="%o stabbed himself with his A999 blades."
	bArmorStops=False
	bNeverSevers=True
	PawnDamageSounds(0)=SoundGroup'BW_Core_WeaponSound.MRS38.RSS-ElectroFlesh'
	DamageOverlayMaterial=Shader'XGameShaders.PlayerShaders.LightningHit'
	DamageOverlayTime=0.900000
	GibPerterbation=0.250000
	KDamageImpulse=1000.000000
	VehicleDamageScaling=0.500000
	VehicleMomentumScaling=0.050000
}

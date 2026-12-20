// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=952ea4129100
//=============================================================================
// DTXMK5DartPoison.
//
// DamageType for the XMK5 dart poisoning
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class DTAdrenShotPoison extends DT_BWBullet;
defaultproperties
{
	DeathStrings(0)="%k's adrenaline shot poisoned %o to an agonizing death."
	DeathStrings(1)="%o suffered seizures and pain from %k's adrenaline shot."
	DeathStrings(2)="%k's adrenaline shot eventually overcame %o's fragile constitution."
	DamageDescription=",Poison,GearSafe,NonSniper,"
	WeaponClass=Class'BWBP_SWC_Pro.AdrenShot'
	DeathString="%k's shot dart poisoned %o to an agonizing death."
	FemaleSuicide="%o pricked her brain with an adrenaline shot and was subsequently poisoned to death."
	MaleSuicide="%o pricked his brain with an adrenaline shot and was subsequently poisoned to death."
	bArmorStops=False
	bFastInstantHit=True
	bDirectDamage=True
	GibPerterbation=0.100000
	KDamageImpulse=3000.000000
	VehicleDamageScaling=0.650000
}

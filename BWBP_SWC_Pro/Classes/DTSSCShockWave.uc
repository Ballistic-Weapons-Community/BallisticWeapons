// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=d08eb04e4862
//=============================================================================
// DTA909Blades.
//
// Damagetype for A909 Blades
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTSSCShockWave extends DT_BWMiscDamage;
defaultproperties
{
	DeathStrings(0)="%k's vibrations weren't so good for %o, who died instantly."
	DeathStrings(1)="%k blew %o away with a shockwave"
	DeathStrings(2)="%k turned %o into mush."
	DeathStrings(3)="%o was vibrated to death by %k's Sound Blaster."
	DeathStrings(4)="%o felt %k's sonic boom. "
	DamageDescription=",Special, NoSniper"
	WeaponClass=Class'BWBP_SWC_Pro.SSCSoundBlaster'
	DeathString="%k made %o explode with sound."
	FemaleSuicide="%o killed herself with her SSC Sound Blaster."
	MaleSuicide="%o killed himself with his SSC Sound Blaster."
	bArmorStops=False
	bSpecial=True
	KDamageImpulse=1000.000000
	VehicleDamageScaling=0.500000
}

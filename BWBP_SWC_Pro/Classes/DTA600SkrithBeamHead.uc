// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=6bb0b85f5210
//=============================================================================
// DTA42SkrithBeam.
//
// Damage type for A42 beams
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA600SkrithBeamHead extends DT_BWMiscDamage;

// HeadShot stuff from old sniper damage ------------------
static function IncrementKills(Controller Killer)
{
	local xPlayerReplicationInfo xPRI;

	if ( PlayerController(Killer) == None )
		return;

	PlayerController(Killer).ReceiveLocalizedMessage( Class'XGame.SpecialKillMessage', 0, Killer.PlayerReplicationInfo, None, None );
	xPRI = xPlayerReplicationInfo(Killer.PlayerReplicationInfo);
	if ( xPRI != None )
	{
		xPRI.headcount++;
		if ( (xPRI.headcount == 15) && (UnrealPlayer(Killer) != None) )
			UnrealPlayer(Killer).ClientDelayedAnnouncementNamed('HeadHunter',15);
	}
}
// --------------------------------------------------------
defaultproperties
{
	DeathStrings(0)="%o's brains fried thanks to %k."
	BloodManagerName="BallisticProV55.BloodMan_A73Burn"
	DamageDescription=",Plasma,Laser,"
	WeaponClass=Class'BWBP_SWC_Pro.A600SkrithSniperRifle'
	DeathString="%k enlightened %o with A600 fire."
	FemaleSuicide="%o's A600 fused her brain with her skull."
	MaleSuicide="%o's A600 fused his brain and his skull."
	GibPerterbation=0.200000
	KDamageImpulse=1000.000000
}

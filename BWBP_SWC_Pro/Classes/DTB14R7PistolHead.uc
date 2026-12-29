// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=1c28248251c8
//=============================================================================
// DTB14R7PistolHead.
//
// Damage type for the B14R7 Pistol headshots
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class DTB14R7PistolHead extends DT_BWBullet;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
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
	bHeaddie=True
	DeathStrings(0)="%o's head was whisked away by %k's B14R7 round."
	DeathStrings(1)="%k whipped %o's head off with %kh B14R7 Pistol."
	DeathStrings(2)="%k's B14R7 was responsible for clearing away %o's cranium."
	WeaponClass=Class'BWBP_SWC_Pro.B14R7Pistol'
	DeathString="%o's head was whisked away by %k's B14R7 round."
	FemaleSuicide="%o blew her ugly face off with an B14R7."
	MaleSuicide="%o blew his ugly face off with an B14R7."
	bAlwaysSevers=True
	bSpecial=True
	PawnDamageSounds(0)=SoundGroup'BW_Core_WeaponSound.BulletImpacts.Headshot'
	VehicleDamageScaling=0.500000
}

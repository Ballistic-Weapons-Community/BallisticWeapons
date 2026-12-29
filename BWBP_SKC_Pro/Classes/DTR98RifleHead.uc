// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=4e51b5516bee
//=============================================================================
// DTR98RifleHead.
//
// Damage type for the R98 noscoped headshots
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTR98RifleHead extends DT_BWBullet;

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
	DeathStrings(0)="%k's R98 marksmanship blew %o's mind."
	DeathStrings(1)="%k popped %o's head like a melon."
	DeathStrings(2)="%k hunted %o's head to extinction with a R98."
	DeathStrings(3)="%o's head was no-scoped by skilful %k's R98."
	WeaponClass=Class'BWBP_SKC_Pro.R78NSRifle'
	DeathString="%k's R98 and expert marksmanship eliminated %o's head."
	FemaleSuicide="%o sniped off her own head."
	MaleSuicide="%o sniped off his own head."
	bAlwaysSevers=True
	bSpecial=True
	PawnDamageSounds(0)=SoundGroup'BW_Core_WeaponSound.BulletImpacts.Headshot'
	KDamageImpulse=2000.000000
}

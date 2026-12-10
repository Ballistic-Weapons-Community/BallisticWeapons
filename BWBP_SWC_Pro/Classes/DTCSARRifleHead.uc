// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=0f9ce25e0341
//=============================================================================
// DTSARRifleHead.
//
// Damage type for the CSAR74 headshots
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class DTCSARRifleHead extends DT_BWBullet;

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
	DeathStrings(0)="%o's head was hallowed by %k's CSAR74."
	DeathStrings(1)="%k trounced %o's head with %kh CSAR74 Rifle."
	DeathStrings(2)="%k's CSAR74 rounds snaked their way into %o's skull."
	DeathStrings(3)="%o got %vh head routed by %k's CSAR74."
	DeathStrings(4)="%o's head was taken out by %k's CSAR74."
	DeathStrings(5)="%k put a round through %o's head."
	EffectChance=0.500000
	WeaponClass=Class'BWBP_SWC_Pro.CSARAssaultRifle'
	DeathString="%o's head was hallowed by %k's CSAR74."
	FemaleSuicide="%o routed herself."
	MaleSuicide="%o routed himself."
	bFastInstantHit=True
	bAlwaysSevers=True
	bSpecial=True
	PawnDamageSounds(0)=SoundGroup'BW_Core_WeaponSound.BulletImpacts.Headshot'
	VehicleDamageScaling=0.600000
}

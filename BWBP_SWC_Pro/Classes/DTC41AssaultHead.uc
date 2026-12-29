// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=94366b2b543a
//=============================================================================
// DTC41AssaultHead.
//
// DamageType for C41 headshots
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTC41AssaultHead extends DT_BWBullet;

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
	DeathStrings(0)="%o's head was brutally gunned off by %k with the C41."
	DeathStrings(1)="%o ate too much of %k's C41 lead."
	DeathStrings(2)="%k annihilated %o's head with the C41."
	WeaponClass=Class'BWBP_SWC_Pro.C41AssaultRifle'
	DeathString="%o's head was brutally gunned off by %k with the C41."
	FemaleSuicide="%o saw a bullet coming up the barrel of her C41."
	MaleSuicide="%o saw a bullet coming up the barrel of his C41."
	bFastInstantHit=True
	bAlwaysSevers=True
	bSpecial=True
	PawnDamageSounds(0)=SoundGroup'BW_Core_WeaponSound.BulletImpacts.Headshot'
	GibPerterbation=0.200000
	KDamageImpulse=1000.000000
	VehicleDamageScaling=0.650000
}

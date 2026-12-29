// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=f93d744c6342
//=============================================================================
// DTM46AssaultHead.
//
// DamageType for M46 headshots
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class DTM46CAssaultHead extends DT_BWBullet;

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
	DeathStrings(0)="%o's head was ripped of by %k's Jackal rifle."
	DeathStrings(1)="%k pulled out %kh M46C and %o's head fell off in terror."
	DeathStrings(2)="%o got %vh head blown clean off by %k's M46C assault rifle."
	WeaponClass=Class'BWBP_SWC_Pro.M46CAssaultRifle'
	DeathString="%o's head was ripped of by %k's Jackal rifle."
	FemaleSuicide="%o looked down the mouth of her Jackal."
	MaleSuicide="%o looked down the mouth of his Jackal."
	bFastInstantHit=True
	bAlwaysSevers=True
	bSpecial=True
	PawnDamageSounds(0)=SoundGroup'BW_Core_WeaponSound.BulletImpacts.Headshot'
	GibPerterbation=0.200000
	KDamageImpulse=1000.000000
	VehicleDamageScaling=0.650000
}

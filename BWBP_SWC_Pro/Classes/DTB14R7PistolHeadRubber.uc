// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=6f015a49a84e
//=============================================================================
// DTB14R7PistolHead.
//
// Damage type for the B14R7 Pistol headshots
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class DTB14R7PistolHeadRubber extends DT_BWBullet;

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

static function Hurt (Actor Victim, float Damage, Pawn Instigator, vector HitLocation, vector Momentum, class<DamageType> DT)
{
	Super.Hurt(Victim, Damage, Instigator, HitLocation, Momentum, DT);

	DoDartEffect(Victim, Instigator);
}

static function DoDartEffect(Actor Victim, Pawn Instigator)
{
   // local int i;
   // local SSCViewMesser VM;
	local B14R7SlowEffect DP;

	if(Pawn(Victim) == None || Vehicle(Victim) != None || Pawn(Victim).Health <= 0)
		Return;

	if (PlayerController(Pawn(Victim).Owner) != None)
	{
		/*for (i=0;i<Pawn(Victim).Owner.Attached.length;i++)
		{
			if (SSCViewMesser(Pawn(Victim).Owner.Attached[i]) != None)
			{
				VM = SSCViewMesser(Pawn(Victim).Owner.Attached[i]);
				break;
			}
		}*/
		/*if (VM == None)
		{
			VM = Victim.Level.Spawn(class'SSCViewMesser', Pawn(Victim).Owner);
			VM.SetBase(Pawn(Victim).Owner);
		}
		VM.SetupTimer();
		VM.AddImpulse(1.0);*/
	}
	else if (AIController(Pawn(Victim).Owner) != None)
		class'BC_BotStoopidizer'.static.DoBotStun(AIController(Pawn(Victim).Owner), 2, 12);

	DP = Victim.Level.Spawn(class'B14R7SlowEffect', Pawn(Victim).Owner);

	DP.Instigator = Instigator;

    if(Victim.Role == ROLE_Authority && Instigator != None && Instigator.Controller != None)
		DP.InstigatorController = Instigator.Controller;

	DP.Initialize(Victim);
}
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

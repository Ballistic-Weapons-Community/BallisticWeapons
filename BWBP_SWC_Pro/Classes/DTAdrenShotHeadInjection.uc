// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=5fc255a25b2c
//=============================================================================
// DTA909Head.
//
// Damagetype for A909 Blades to the head
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTAdrenShotHeadInjection extends DTAdrenShot;

static function Hurt (Actor Victim, float Damage, Pawn Instigator, vector HitLocation, vector Momentum, class<DamageType> DT)
{
	Super.Hurt(Victim, Damage, Instigator, HitLocation, Momentum, DT);
	//log("DTWBOGPRubber - in hurt");
	DoDartEffect(Victim, Instigator);
}


static function DoDartEffect(Actor Victim, Pawn Instigator)
{
    local int i;
    local AdrenShotViewMesser VM;
	local AdrenShotPoisoner DP;

	if(Pawn(Victim) == None || Vehicle(Victim) != None || Pawn(Victim).Health <= 0)
		Return;

	if (PlayerController(Pawn(Victim).Owner) != None)
	{
		for (i=0;i<Pawn(Victim).Owner.Attached.length;i++)
		{
			if (AdrenShotViewMesser(Pawn(Victim).Owner.Attached[i]) != None)
			{
				VM = AdrenShotViewMesser(Pawn(Victim).Owner.Attached[i]);
				break;
			}
		}
		if (VM == None)
		{
			VM = Victim.Level.Spawn(class'AdrenShotViewMesser', Pawn(Victim).Owner);
			VM.SetBase(Pawn(Victim).Owner);
		}
		VM.SetupTimer();
		VM.AddImpulse(1.0);
	}
	else if (AIController(Pawn(Victim).Owner) != None)
		class'BC_BotStoopidizer'.static.DoBotStun(AIController(Pawn(Victim).Owner), 2, 12);

	DP = Victim.Level.Spawn(class'AdrenShotPoisoner', Pawn(Victim).Owner);

	DP.Instigator = Instigator;

    if(Victim.Role == ROLE_Authority && Instigator != None && Instigator.Controller != None)
		DP.InstigatorController = Instigator.Controller;

	DP.Initialize(Victim);
}
defaultproperties
{
	DeathStrings(0)="%k stabbed %o in the eye %kh syringe."
	DeathStrings(1)="%k stabbed a syringe into %o's head."
	DeathStrings(2)="%o lost %vh eye in a flash of %k's syringe."
	DeathStrings(3)="%k went and stabbed poor %o's face."
	DeathString="%k went and stabbed poor %o's face."
	bSpecial=True
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=2269e9d6c054
//=============================================================================
// DTA909Blades.
//
// Damagetype for A909 Blades
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA906Blades extends DT_BWBlade;
/*
static function Hurt (Actor Victim, float Damage, Pawn Instigator, vector HitLocation, vector Momentum, class<DamageType> DT)
{
	

	Super.Hurt(Victim, Damage, Instigator, HitLocation, Momentum, DT);
	//actualDamage = Level.Game.ReduceDamage(Damage, self, instigatedBy, HitLocation, Momentum, DamageType);	

	//if (ActualDamage > 5)
	//{
		DoDartEffect(Victim, Instigator);
		//log(Damage);
	//}
	//else
	//	return;
}

static function DoDartEffect(Actor Victim, Pawn Instigator)
{
    local int i;
    local A906ViewMesser VM;
	local A906Poisoner DP;

	if(Pawn(Victim) == None || Vehicle(Victim) != None || Pawn(Victim).Health <= 0)
		Return;

	if (PlayerController(Pawn(Victim).Owner) != None)
	{
		for (i=0;i<Pawn(Victim).Owner.Attached.length;i++)
		{
			if (A906ViewMesser(Pawn(Victim).Owner.Attached[i]) != None)
			{
				VM = A906ViewMesser(Pawn(Victim).Owner.Attached[i]);
				break;
			}
		}
		if (VM == None)
		{
			VM = Victim.Level.Spawn(class'A906ViewMesser', Pawn(Victim).Owner);
			VM.SetBase(Pawn(Victim).Owner);
		}
		VM.SetupTimer();
		VM.AddImpulse(1.0);
	}
	else if (AIController(Pawn(Victim).Owner) != None)
		class'BC_BotStoopidizer'.static.DoBotStun(AIController(Pawn(Victim).Owner), 2, 12);

	DP = Victim.Level.Spawn(class'A906Poisoner', Pawn(Victim).Owner);

	DP.Instigator = Instigator;

    if(Victim.Role == ROLE_Authority && Instigator != None && Instigator.Controller != None)
		DP.InstigatorController = Instigator.Controller;

	DP.Initialize(Victim);
}
*/
defaultproperties
{
	DeathStrings(0)="%k did %kh Skrith impression on %o."
	DeathStrings(1)="%k hacked %o to pieces in a wild frenzy."
	DeathStrings(2)="%k turned %o into sushi."
	DeathStrings(3)="%o was filleted by %k's A906 blades."
	DeathStrings(4)="%k savagely skinned %o with %kh Skrith Blades."
	DamageDescription=",Stab,Slash,"
	WeaponClass=Class'BWBP_SWC_Pro.A906PoisonSkrithBlades'
	DeathString="%k did %kh Skrith impression on %o."
	FemaleSuicide="%o stabbed herself with her A906 blades."
	MaleSuicide="%o stabbed himself with his A906 blades."
	bArmorStops=False
	bNeverSevers=True
	KDamageImpulse=1000.000000
	VehicleDamageScaling=0.500000
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=0cbce6abf590
//=============================================================================
// DTA909Blades.
//
// Damagetype for A909 Blades
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTSSCBowelDisruptor extends DT_BWMiscDamage;

static function Hurt (Actor Victim, float Damage, Pawn Instigator, vector HitLocation, vector Momentum, class<DamageType> DT)
{
	Super.Hurt(Victim, Damage, Instigator, HitLocation, Momentum, DT);

	DoDartEffect(Victim, Instigator);
}

static function DoDartEffect(Actor Victim, Pawn Instigator)
{
    local int i;
    local SSCViewMesser VM;
	local SSCPoisoner DP;

	if(Pawn(Victim) == None || Vehicle(Victim) != None || Pawn(Victim).Health <= 0)
		Return;

	if (PlayerController(Pawn(Victim).Owner) != None)
	{
		for (i=0;i<Pawn(Victim).Owner.Attached.length;i++)
		{
			if (SSCViewMesser(Pawn(Victim).Owner.Attached[i]) != None)
			{
				VM = SSCViewMesser(Pawn(Victim).Owner.Attached[i]);
				break;
			}
		}
		if (VM == None)
		{
			VM = Victim.Level.Spawn(class'SSCViewMesser', Pawn(Victim).Owner);
			VM.SetBase(Pawn(Victim).Owner);
		}
		VM.SetupTimer();
		VM.AddImpulse(1.0);
	}
	else if (AIController(Pawn(Victim).Owner) != None)
		class'BC_BotStoopidizer'.static.DoBotStun(AIController(Pawn(Victim).Owner), 2, 12);

	DP = Victim.Level.Spawn(class'SSCPoisoner', Pawn(Victim).Owner);

	DP.Instigator = Instigator;

    if(Victim.Role == ROLE_Authority && Instigator != None && Instigator.Controller != None)
		DP.InstigatorController = Instigator.Controller;

	DP.Initialize(Victim);
}
defaultproperties
{
	DeathStrings(0)="%k made %o explode with sound."
	DeathStrings(1)="%k blew %o away with a shockwave"
	DeathStrings(2)="%k turned %o into mush."
	DeathStrings(3)="%o was vibrated to death by %k's Sound Blaster."
	DeathStrings(4)="%o felt %k's noise. "
	DamageDescription=",Special"
	WeaponClass=Class'BWBP_SWC_Pro.SSCSoundBlaster'
	DeathString="%k made %o explode with sound."
	FemaleSuicide="%o killed herself with her SSC Sound Blaster."
	MaleSuicide="%o killed himself with his SSC Sound Blaster."
	bArmorStops=False
	bSpecial=True
	KDamageImpulse=1000.000000
	VehicleDamageScaling=0.500000
}

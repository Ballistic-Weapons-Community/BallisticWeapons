// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=8d1854026252
//=============================================================================
// DTB14R7Pistol.
//
// Damage type for the B14R7 Pistol
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class DTB14R7PistolRubber extends DT_BWBullet;

static function Hurt (Actor Victim, float Damage, Pawn Instigator, vector HitLocation, vector Momentum, class<DamageType> DT)
{
	Super.Hurt(Victim, Damage, Instigator, HitLocation, Momentum, DT);
	//log("DTPistolRubber - in hurt");
	DoDartEffect(Victim, Instigator);
}

static function DoDartEffect(Actor Victim, Pawn Instigator)
{
   	local B14R7SlowEffect DP;

	if(Pawn(Victim) == None || Vehicle(Victim) != None || Pawn(Victim).Health <= 0)
		Return;
	if (AIController(Pawn(Victim).Owner) != None)
		class'BC_BotStoopidizer'.static.DoBotStun(AIController(Pawn(Victim).Owner), 2, 12);

	DP = Victim.Level.Spawn(class'B14R7SlowEffect', Pawn(Victim).Owner);

	DP.Instigator = Instigator;

    if(Victim.Role == ROLE_Authority && Instigator != None && Instigator.Controller != None)
		DP.InstigatorController = Instigator.Controller;

	//log("DP is: "$DP);

	DP.Initialize(Victim);
}
defaultproperties
{
	DeathStrings(0)="%o was stuffed like a turkey by %k's B14R7."
	DeathStrings(1)="%k passed a few B14R7 rounds into %o's stomach."
	DeathStrings(2)="%o got %vs greased by %k's B14R7 Pistol."
	WeaponClass=Class'BWBP_SWC_Pro.B14R7Pistol'
	DeathString="%o was stuffed like a turkey by %k's B14R7."
	FemaleSuicide="%o blasted herself with an B14R7."
	MaleSuicide="%o blasted himself with an B14R7."
	VehicleDamageScaling=0.500000
}

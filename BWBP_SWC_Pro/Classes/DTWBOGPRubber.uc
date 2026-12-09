// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=ee8cfaa33051
//=============================================================================
// DTB14R7Pistol.
//
// Damage type for the B14R7 Pistol
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class DTWBOGPRubber extends DT_BWBullet;

static function Hurt (Actor Victim, float Damage, Pawn Instigator, vector HitLocation, vector Momentum, class<DamageType> DT)
{
	Super.Hurt(Victim, Damage, Instigator, HitLocation, Momentum, DT);
	//log("DTWBOGPRubber - in hurt");
	DoDartEffect(Victim, Instigator);
}

static function DoDartEffect(Actor Victim, Pawn Instigator)
{
   // local int i;
   // local SSCViewMesser VM;
	local WBOGPSlowEffect DP;

	if(Pawn(Victim) == None || Vehicle(Victim) != None || Pawn(Victim).Health <= 0)
		Return;
	//log("In dodarteffect");
	if (AIController(Pawn(Victim).Owner) != None)
		class'BC_BotStoopidizer'.static.DoBotStun(AIController(Pawn(Victim).Owner), 2, 12);

	DP = Victim.Level.Spawn(class'WBOGPSlowEffect', Pawn(Victim).Owner);

	DP.Instigator = Instigator;

    if(Victim.Role == ROLE_Authority && Instigator != None && Instigator.Controller != None)
		DP.InstigatorController = Instigator.Controller;

	//log("DP is: "$DP);

	DP.Initialize(Victim);
}
defaultproperties
{
	DeathStrings(0)="%o was stuffed like a turkey by %k's WBORT."
	DeathStrings(1)="%k shot a WBORT slug into %o's stomach."
	DeathStrings(2)="%o got %vs greased by %k's WBORT."
	WeaponClass=Class'BWBP_SWC_Pro.WBOGPPistol'
	DeathString="%o was stuffed like a turkey by %k's WBORT."
	FemaleSuicide="%o blasted herself with an WBORT."
	MaleSuicide="%o blasted himself with an WBORT."
	VehicleDamageScaling=0.500000
}

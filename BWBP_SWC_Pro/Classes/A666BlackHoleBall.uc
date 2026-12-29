// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=b5f20d246892
//=============================================================================
// RSDeathBall.
//
// A projectile caused by certain Nova/Darkstar interactions. Tries to go after
// a certain player.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class A666BlackHoleBall extends RSDeathBall;


simulated function ProcessTouch (Actor Other, vector HitLocation)
{
	if (RSDarkProjectile(Other) != None || RSDarkFastProjectile(Other) != None || RSNovaProjectile(Other) != None || RSNovaFastProjectile(Other) != None || (!bCanHitOwner && Other == Owner || Other == Instigator) )
		return;
	super.ProcessTouch(Other, HitLocation);
}




// Spawn impact effects, run BlowUp() and then die.
simulated function Explode(vector HitLocation, vector HitNormal)
{
	local int Surf;

	if (bExploded)
		return;
	if (ShakeRadius > 0 || MotionBlurRadius > 0)
		ShakeView(HitLocation);
    if (ImpactManager != None && level.NetMode != NM_DedicatedServer)
	{
		if (bCheckHitSurface)
			CheckSurface(HitLocation, HitNormal, Surf);
		if (Instigator == None)
			ImpactManager.static.StartSpawn(HitLocation, HitNormal, Surf, Level.GetLocalPlayerController()/*.Pawn*/);
		else
			ImpactManager.static.StartSpawn(HitLocation, HitNormal, Surf, Instigator);
	}
	// The server's hole gets sent to everybody. A client's own one pulled players around on that screen only
	if (Role == ROLE_Authority)
		Spawn(class'A666BlackHole',self,,HitLocation, rot(0,0,0));
	BlowUp(HitLocation);

	bExploded=true;
/*	if (Role < ROLE_Authority)
	{
		bHidden=true;
		DestroyEffects();
	}
*/
	if (bTearOnExplode && (Level.NetMode == NM_DedicatedServer || Level.NetMode == NM_ListenServer))
		bTearOff = true;
	if (Level.NetMode == NM_DedicatedServer || Level.NetMode == NM_ListenServer)
		GotoState('NetTrapped');
	else
		Destroy();
}


simulated function DoDamage(Actor Other, vector HitLocation)
{
	local class<DamageType> DT;
	local float Dmg;
	local bool bWasAlive;
//	local actor Soul;

	if ( Instigator == None || Instigator.Controller == None )
		Other.SetDelayedDamageInstigatorController( InstigatorController );

	if (xPawn(Other) != None && Pawn(Other).Health > 0)
		bWasAlive = true;
	else if (Vehicle(Other) != None && Vehicle(Other).Driver!=None && Vehicle(Other).Driver.Health > 0)
		bWasAlive = true;
	if (bUsePositionalDamage)
		class'BallisticDamageType'.static.GenericHurt (GetDamageVictim(Other, HitLocation, Normal(Velocity), Dmg, DT), Dmg, Instigator, HitLocation, MomentumTransfer * Normal(Velocity), DT);
	else
		class'BallisticDamageType'.static.GenericHurt (Other, Damage, Instigator, HitLocation, MomentumTransfer * Normal(Velocity), MyDamageType);


}
defaultproperties
{
	ImpactManager=Class'BWBP_SWC_Pro.IM_A666Projectile'
	AccelSpeed=5000.000000
	TrailClass=Class'BWBP_SWC_Pro.A666BlackHoleBallTrail'
	MyRadiusDamageType=Class'BWBP_SWC_Pro.DT_A666DeathBall'
	Speed=5000.000000
	MaxSpeed=1000.000000
	MyDamageType=Class'BWBP_SWC_Pro.DT_A666DeathBall'
}

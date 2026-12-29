// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=73ccc72b6985
//=============================================================================
// FP7GroundFire.
//
// A small patch of fire. This is an emitter, but it also does the server side
// damage stuff. These will fall to the ground and stay wherever they land.
// This is spaawned on server for damage and on clients for effects.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class RX22EGroundFire extends FP7GroundFire
	placeable;

function Timer()
{
	local int i;

	if (level.netMode == NM_DedicatedServer && BurnTime == 666)
		Destroy();

	if (PhysicsVolume.bWaterVolume)
		return;

	for (i=0;i<Touching.length;i++)
	{
		if (Touching[i] == None) return;
		if ( Instigator == None || Instigator.Controller == None )
			Touching[i].SetDelayedDamageInstigatorController( InstigatorController );
		class'BallisticDamageType'.static.GenericHurt (Touching[i], Damage, Instigator, Touching[i].Location, vect(0,0,0), DamageType);
//		Touching[i].TakeDamage(Damage, Instigator, Touching[i].Location, vect(0,0,0), DamageType);
	}
}
defaultproperties
{
	BurnTime=5.000000
	Damage=5.000000
	DamageType=Class'BWBP_SWC_Pro.DTRX22EImmolation'
}

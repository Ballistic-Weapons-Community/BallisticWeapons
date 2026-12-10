// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=0349e8e8534e
//=============================================================================
// M46SecondaryFire.
//
// A grenade that attaches itself to walls, players, and vehicles.
// Blows up when approached by players if stuck to a wall, otherwise it blows up shortly after being attached.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class M46CSecondaryFire extends M46SecondaryFire;

simulated function bool CheckGrenade()
{
	local int channel;
	local name seq;
	local float frame, rate;

	if(!bLoaded)
	{
		weapon.GetAnimParams(channel, seq, frame, rate);
		if(seq == M46CAssaultRifle(Weapon).GrenadeLoadAnim)
			return false;

		M46CAssaultRifle(Weapon).LoadGrenade();
		bIsFiring=false;
		return false;
	}
	return true;
}

simulated event ModeDoFire()
{
	if (!AllowFire())
		return;
	if (!CheckGrenade())
		return;
	
	Super.ModeDoFire();
	bLoaded = false;
}
function SpawnProjectile (Vector Start, Rotator Dir)
{
	Proj = Spawn (ProjectileClass,,, Start, Dir);
	if (Proj != None)
		Proj.Instigator = Instigator;
}

defaultproperties
{
	ProjectileClass=Class'BWBP_SWC_Pro.M46CGrenade'
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=08766c0900ec
//=============================================================================
// M46StickyMine.
//
// Detonates automatically if it gets stuck to a player or vehicle, causing a short beeping before blowing the victim to pieces!.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class M46CStickyMine extends M46StickyMine;
/*

simulated function InitProjectile()
{
	super.InitProjectile();

	PlaySound(DetonateSound,,2.0,,256,,);
	SetTimer(1.0, false);
	return;
}

simulated event Timer()
{
	if (StartDelay > 0)
		super.Timer();
	else
		Explode(Location, vector(Rotation));
}

simulated function ProcessTouch (Actor Other, vector HitLocation);
simulated singular function HitWall(vector HitNormal, actor Wall);

// Do radius damage;
function BlowUp(vector HitLocation)
{
	if (Role < ROLE_Authority)
		return;
	if(DamageRadius > 0)
	{
		if(Pawn(Base) != None)
		{
			class'BallisticDamageType'.static.GenericHurt
			(
				Base,
				Damage,
				Instigator,
				HitLocation,
				MomentumTransfer * Normal(Base.Location-Location),
				StuckDamageType
			);
			
			TargetedHurtRadius(Damage, DamageRadius, MyRadiusDamageType, MomentumTransfer, HitLocation, Base);
		}
		else
			TargetedHurtRadius(Damage, DamageRadius, MyRadiusDamageType, MomentumTransfer, HitLocation);
	}
//	HitActor = None;
	MakeNoise(1.0);
}

function bool IsStationary()
{
	return true;
}
*/
defaultproperties
{
	StuckDamageType=Class'BWBP_SWC_Pro.DTM46CGrenadeStuck'
	MyRadiusDamageType=Class'BWBP_SWC_Pro.DTM46CGrenadeRadius'
	MyDamageType=Class'BWBP_SWC_Pro.DTM46CGrenadeRadius'
}

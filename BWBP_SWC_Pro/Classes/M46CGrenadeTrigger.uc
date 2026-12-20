// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=f8ed6e2c4c58
//=============================================================================
// M46GrenadeTrigger.
//
// Trigger to spawn with M46 Proximity Mines
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class M46CGrenadeTrigger extends Triggers;

function UsedBy( Pawn user )
{
	if (Owner != None && M46CProximityMine(Owner) != None)
		M46CProximityMine(Owner).TryUse(User);
}

simulated singular function Touch(Actor Other)
{
	if (Owner != None && M46CProximityMine(Owner) != None && (Other.bProjTarget || Other.bBlockActors))
		M46CProximityMine(Owner).SteppedOn(Other);
}
defaultproperties
{
	bOnlyAffectPawns=True
	bHardAttach=True
	CollisionRadius=192.000000
	CollisionHeight=192.000000
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=968722a73ff2
//=============================================================================
// M50CamTrigger.
//
// Trigger to spawn with M50 Cameras so they can be piced up with 'use'.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class SARDCamTrigger extends Triggers;

function UsedBy( Pawn user )
{
	if (Owner != None && SARDAssaultRifle(Owner) != None)
		SARDAssaultRifle(Owner).TryUse(User);
}
defaultproperties
{
	bOnlyAffectPawns=True
	bHardAttach=True
	CollisionRadius=64.000000
	CollisionHeight=96.000000
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=e68ff9aa812d
//=============================================================================
// M46Attachment.
//
// 3rd person weapon attachment for M46 Assault Rifle
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class M46CAttachment extends M46Attachment;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Anims.ukx
//var() vector		ScopedTracerOffset;

// Return the location of the muzzle.
simulated function Vector GetTipLocation()
{
    local Coords C;
	//local vector TheVect;

	/*if (Instigator != None && Instigator.IsFirstPerson() && PlayerController(Instigator.Controller).ViewTarget == Instigator && BallisticWeapon(Instigator.Weapon).bScopeView)
	{
		C = Instigator.Weapon.GetBoneCoords('tip');
		TheVect = C.XAxis + C.YAxis;
		C.Origin += (ScopedTracerOffset >> rotator(TheVect));
	}
	else */if (Instigator != None && Instigator.IsFirstPerson() && PlayerController(Instigator.Controller).ViewTarget == Instigator)
		C = Instigator.Weapon.GetBoneCoords('tip');
	else
		C = GetBoneCoords('tip');
	if (Instigator != None && level.NetMode != NM_StandAlone && level.NetMode != NM_ListenServer && VSize(C.Origin - Instigator.Location) > 300)
		return Instigator.Location;
    return C.Origin;
}
defaultproperties
{
	Mesh=SkeletalMesh'BWBP_SkrithWar_Anims.M46C-AR3rd'
}

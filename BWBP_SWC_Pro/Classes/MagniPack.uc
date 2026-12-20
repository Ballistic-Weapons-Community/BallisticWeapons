// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=60fdcab7ce10
//=============================================================================
// M75Pack.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class MagniPack extends Actor;

#exec OBJ LOAD FILE=BW_Core_WeaponAnim.ukx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
defaultproperties
{
	DrawType=DT_Mesh
	bOnlyDrawIfAttached=True
	RemoteRole=ROLE_None
	Mesh=SkeletalMesh'BW_Core_WeaponAnim.M75Backpack_TPm'
	DrawScale=0.420000
	Skins(0)=Texture'BWBP_SkrithInv_Tex.MiniThor.MiniThorPack'
}

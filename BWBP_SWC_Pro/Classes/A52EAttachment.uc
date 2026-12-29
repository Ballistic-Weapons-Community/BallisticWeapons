// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=0b635a460448
//=============================================================================
// A52EAttachment.
//
// 3rd person weapon attachment for A52E Grenade.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A52EAttachment extends BallisticGrenadeAttachment;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Anims.ukx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
defaultproperties
{
	GrenadeSmokeClass=Class'BallisticProV55.NRP57Trail'
	Mesh=SkeletalMesh'BWBP_SkrithWar_Anims.SkrithGrenade-3rd'
	DrawScale=0.300000
	Skins(0)=Texture'BWBP_SkrithWar_Tex.Main.Dragon_Main'
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=87f4ffb47c99
//=============================================================================
// Brass_Railgun.
//
// A shell casing for the M75 Railgun
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class Brass_MiniThorLeft extends BWBrass_Default;

#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
defaultproperties
{
	StartVelocity=(Y=-25.000000)
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.Brass.EmptyPistolRound'
	DrawScale=0.250000
	Skins(0)=Texture'BWBP_SkrithInv_Tex.MiniThor.Cart_Magni'
}

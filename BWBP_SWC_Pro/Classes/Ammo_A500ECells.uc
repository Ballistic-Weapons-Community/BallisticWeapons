// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=8819cbbc4157
//=============================================================================
// Ammo_A500Cells.
//
// Ammo for the A500 Skrith Acid Gun
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class Ammo_A500ECells extends BallisticAmmo;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
defaultproperties
{
	MaxAmmo=40
	InitialAmount=20
	IconFlashMaterial=Shader'BW_Core_WeaponTex.Reptile.AmmoIcon_ReptileFlash'
	PickupClass=Class'BallisticProV55.AP_A500Cells'
	IconMaterial=Texture'BWBP_SkrithWar_Tex.Main.AmmoIcon_Dragon'
	IconCoords=(X2=64,Y2=64)
	ItemName="A500E Dragon Corrosive Agents"
}

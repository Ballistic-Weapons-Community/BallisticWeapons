// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=4ed19a4963af
//=============================================================================
// Ammo_FP7Grenades.
//
// Ammo for the FP7
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class Ammo_A52EGrenades extends BallisticAmmo;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
defaultproperties
{
	MaxAmmo=10
	InitialAmount=4
	IconFlashMaterial=Shader'BWBP_SkrithWar_Tex.Main.AmmoIcon_SkrithGrenadeFlash'
	PickupClass=Class'BWBP_SWC_Pro.A52EPickup'
	IconMaterial=Texture'BWBP_SkrithWar_Tex.Main.AmmoIcon_SkrithDragonGrenade'
	IconCoords=(X2=64,Y2=64)
	ItemName="A52E Toxic Grenade Ammo"
}

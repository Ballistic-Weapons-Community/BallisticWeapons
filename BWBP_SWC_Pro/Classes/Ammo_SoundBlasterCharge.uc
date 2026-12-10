// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=e9f392c461f3
//=============================================================================
// Ammo_A42Charge.
//
// Ammo for the A42 Skrith Pistol
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class Ammo_SoundBlasterCharge extends BallisticAmmo;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
defaultproperties
{
	MaxAmmo=250
	InitialAmount=75
	IconFlashMaterial=Shader'BWBP_SkrithWar_Tex.Main.AmmoIcon_SoundBlasterFlash'
	PickupClass=None
	IconMaterial=Texture'BWBP_SkrithWar_Tex.Main.AmmoIcon_SoundBlaster'
	IconCoords=(X1=256,Y1=64,X2=319,Y2=127)
	ItemName="Sound Blaster Battery"
}

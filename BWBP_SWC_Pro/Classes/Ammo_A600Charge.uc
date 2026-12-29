// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=df55a438dc4f
//=============================================================================
// Ammo_A42Charge.
//
// Ammo for the A42 Skrith Pistol
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class Ammo_A600Charge extends BallisticAmmo;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
defaultproperties
{
	MaxAmmo=200
	InitialAmount=100
	bTryHeadShot=True
	IconFlashMaterial=Shader'BW_Core_WeaponTex.Icons.AmmoIconsFlashing'
	PickupClass=None
	IconMaterial=Texture'BW_Core_WeaponTex.Icons.AmmoIconPage'
	IconCoords=(X1=256,Y1=64,X2=319,Y2=127)
	ItemName="Skrith Fusion Charge"
}

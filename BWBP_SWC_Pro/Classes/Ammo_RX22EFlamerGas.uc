// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=3c3a330aff92
//=============================================================================
// Ammo_FlamerGas.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class Ammo_RX22EFlamerGas extends BallisticAmmo;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
defaultproperties
{
	MaxAmmo=300
	InitialAmount=150
	IconFlashMaterial=Shader'BW_Core_WeaponTex.Icons.AmmoIcon_FlameTankFlash'
	PickupClass=Class'BWBP_SWC_Pro.AP_RX22EFlamerGas'
	IconMaterial=Texture'BWBP_SkrithWar_Tex.Main.AmmoIcon_RX22EFlameTank'
	IconCoords=(X2=63,Y2=63)
	ItemName="Flamer fuel"
}

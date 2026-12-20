// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=cf8ce570b7f7
//=============================================================================
// Ammo_M900Grenades.
//
// Ammo for the M900 Grenade launcher
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class Ammo_M920Grenades extends BallisticAmmo;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
var   C41AssaultRifle		DaC41;

function bool HandlePickupQuery(Pickup Item)
{
	if (Super.HandlePickupQuery(Item))
	{
		if (DaC41 != None)
			DaC41.GrenadePickedUp();
		return true;
	}
	return false;
}
defaultproperties
{
	MaxAmmo=8
	InitialAmount=2
	IconFlashMaterial=Shader'BW_Core_WeaponTex.Icons.AmmoIconsFlashing'
	PickupClass=Class'BallisticProV55.AP_M900Grenades'
	IconMaterial=Texture'BW_Core_WeaponTex.Icons.AmmoIconPage'
	IconCoords=(X1=128,X2=191,Y2=63)
	ItemName="M920 Grenades"
}

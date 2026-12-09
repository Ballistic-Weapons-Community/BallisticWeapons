// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=9e43fc71944c
//=============================================================================
// AP_FlamerGas.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class AP_RX22EFlamerGas extends BallisticAmmoPickup;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
defaultproperties
{
	AmmoAmount=150
	InventoryType=Class'BWBP_SWC_Pro.Ammo_RX22EFlamerGas'
	PickupMessage="You got a tank of fuel for the RX22E"
	PickupSound=Sound'BW_Core_WeaponSound.RX22A.RX22A-AmmoPickup'
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.RX22A.FlamerAmmo'
	DrawScale=0.300000
	PrePivot=(Z=4.000000)
	CollisionRadius=8.000000
	CollisionHeight=5.000000
}

// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=723d9aec11ff
//=============================================================================
// AP_GoldenBullet
//
// A single golden bullet.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class AP_GoldenBullet extends BallisticAmmoPickup;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BWBP_SKBP10_Tex.utx
defaultproperties
{
	AmmoAmount=1
	InventoryType=Class'BWBP_SKC_Pro.Ammo_GoldenBullet'
	PickupMessage="You got a Golden Bullet"
	PickupSound=Sound'BW_Core_WeaponSound.Ammo.ClipPickup'
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.D49.D49AmmoBox'
	DrawScale=0.400000
	PrePivot=(Z=75.000000)
	Skins(0)=Shader'BWBP_SKBP10_Tex.GoldEagle.GoldBullets-Shine'
	CollisionRadius=8.000000
	CollisionHeight=18.000000
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=b44453b988a9
//=============================================================================
// A73Pickup.
//=============================================================================
class A600Pickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.A73.A73AmmoSkin');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.A73.A73BladeSkin');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.A73.A73SkinA');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.A73.A73SkinB');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.Decals.A73Scorch');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.GunFire.A73MuzzleFlash');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.GunFire.A73Projectile');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.GunFire.A73Projectile2');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.A73.A73Projectile');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.A73.A73MuzzleFlash');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.A73.A73PickupHi');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.A73.A73PickupLo');
}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithWar_Static.A600PickupHi'
	InventoryType=Class'BWBP_SWC_Pro.A600SkrithSniperRifle'
	RespawnTime=20.000000
	PickupMessage="You picked up the A600 Skrith Sniper Rifle"
	PickupSound=Sound'BW_Core_WeaponSound.A73.A73Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithWar_Static.A600PickupHi'
	Physics=PHYS_None
	DrawScale=0.187500
	CollisionHeight=4.500000
}

// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=61f82fe79826
//=============================================================================
// SRSM2Pickup.
//=============================================================================
class SRSM2Pickup extends BallisticCamoPickup
	placeable;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=ONSstructureTextures.utx
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.SRS900.SRS900Main');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.SRS900.SRS900Scope');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.SRS900.SRS900Ammo');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.Brass.EmptyRifleRound');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.SRS900.SRS900Clip');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.SRS900.SRS900PickupHi');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.SRS900.SRS900PickupLo');
}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BW_Core_WeaponStatic.SRS900.SRS900PickupLo'
	PickupDrawScale=0.500000
	InventoryType=Class'BWBP_SKC_Pro.SRSM2BattleRifle'
	RespawnTime=20.000000
	PickupMessage="You picked up the SRS Mod-2 Battle Rifle"
	PickupSound=Sound'BW_Core_WeaponSound.R78.R78Putaway'
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.SRS900.SRS900PickupHi'
	Physics=PHYS_None
	DrawScale=0.500000
	Skins(1)=Texture'ONSstructureTextures.CoreGroup.Invisible'
	Skins(2)=Texture'BW_Core_WeaponTex.SRS900.SRS900Ammo'
	CollisionHeight=3.000000
}

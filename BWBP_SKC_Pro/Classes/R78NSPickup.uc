// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=a2c0b9eded2c
//=============================================================================
// R78NSPickup.
//=============================================================================
class R78NSPickup extends BallisticCamoPickup
	placeable;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=ONSstructureTextures.utx
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.R78.RifleSkin');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.R78.ScopeSkin');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.Brass.EmptyRifleRound');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.R78.RifleMuzzleFlash');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.Ammo.R78Clip');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.R78.R78PickupHi');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.R78.R78PickupLo');
}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BW_Core_WeaponStatic.R78.R78PickupLo'
	PickupDrawScale=0.500000
	InventoryType=Class'BWBP_SKC_Pro.R78NSRifle'
	RespawnTime=20.000000
	PickupMessage="You picked up the R98 Hunting Rifle"
	PickupSound=Sound'BW_Core_WeaponSound.R78.R78Putaway'
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.R78.R78PickupHi'
	Physics=PHYS_None
	DrawScale=0.470000
	Skins(1)=Texture'ONSstructureTextures.CoreGroup.Invisible'
	CollisionHeight=3.000000
}

// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=930f122318f1
//=============================================================================
// GoldenPickup. Gold DE pickup.
//=============================================================================
class GoldenPickup extends BallisticHandgunPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SKBP10_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BWBP_SKBP10_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated function UpdatePrecacheMaterials()
{
//	Level.AddPrecacheMaterial(Texture'BWBP_SKBP10_Tex.AH104.AH104AmmoSkin');
	Level.AddPrecacheMaterial(Texture'BWBP_SKBP10_Tex.GoldEagle.GoldEagle-Skin');
	Level.AddPrecacheMaterial(Shader'BWBP_SKBP10_Tex.GoldEagle.GoldEagle-Shine');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.M925.M925MuzzleFlash');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.D49.D49AmmoBox');
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SKBP10_Static.DesertEagle.DesertEagle');
}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BWBP_SKBP10_Static.DesertEagle.DesertEagle'
	PickupDrawScale=0.400000
	InventoryType=Class'BWBP_SKC_Pro.GoldenPistol'
	RespawnTime=90.000000
	PickupMessage="You picked up the Golden Gun"
	PickupSound=Sound'BW_Core_WeaponSound.M806.M806Putaway'
	StaticMesh=StaticMesh'BWBP_SKBP10_Static.DesertEagle.DesertEagle'
	Physics=PHYS_None
	DrawScale=0.400000
	Skins(0)=Shader'BWBP_SKBP10_Tex.GoldEagle.GoldEagle-Shine'
	CollisionHeight=4.000000
}

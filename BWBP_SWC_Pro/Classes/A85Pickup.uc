// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=e670b8db8aad
//=============================================================================
// A42Pickup.
//=============================================================================
class A85Pickup extends BallisticHandgunPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
//#exec OBJ LOAD FILE=..\Textures\BallisticWeapon2.utx

simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithWar_Tex.Main.SkrithShotgunSkinA');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithWar_Tex.Main.SkrithShotgunSkinB');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithWar_Tex.Main.SkrithShotgunSkinC');
	//Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.A73.A73AmmoSkin');

}
simulated function UpdatePrecacheStaticMeshes()
{


	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithWar_Static.SkrithShotgunPickupHi');
}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithWar_Static.SkrithShotgunPickupHi'
	PickupDrawScale=0.750000
	InventoryType=Class'BWBP_SWC_Pro.A85SkrithShotgun'
	RespawnTime=20.000000
	PickupMessage="You picked up the A85 Skrith Shotgun"
	PickupSound=Sound'BW_Core_WeaponSound.A42.A42-Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithWar_Static.SkrithShotgunPickupHi'
	Physics=PHYS_None
	DrawScale=0.500000
	CollisionHeight=4.000000
}

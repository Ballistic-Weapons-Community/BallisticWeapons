// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=4e814e46ab97
//=============================================================================
// A512Pickup.
//=============================================================================
class A512Pickup extends BallisticHandgunPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Shader'BWBP_SkrithWar_Tex.Main.A512Skin_SD');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithWar_Static.A512PickupHi');
}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithWar_Static.A512PickupHi'
	PickupDrawScale=0.187000
	InventoryType=Class'BWBP_SWC_Pro.A512SkrithAcidPistol'
	RespawnTime=20.000000
	PickupMessage="You picked up the A512 Skrith Acid Pistol"
	PickupSound=Sound'BW_Core_WeaponSound.A73.A73Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithWar_Static.A512PickupHi'
	Physics=PHYS_None
	DrawScale=0.300000
	PrePivot=(Y=-16.000000)
	CollisionHeight=4.500000
}

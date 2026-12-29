// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=58a6c9e62c91
//=============================================================================
// EKS43Pickup.
//=============================================================================
class NEXPickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SKBP10_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SKBP10_Static.usx
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SKBP10_Tex.NEX.NEX-Main');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.Decals.KnifeCut');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.Decals.KnifeCutWood');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SKBP10_Static.PlasEdge.PlasEdgePickup');

}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BWBP_SKBP10_Static.PlasEdge.PlasEdgePickup'
	PickupDrawScale=0.220000
	InventoryType=Class'BWBP_SKC_Pro.NEXPlasEdge'
	RespawnTime=10.000000
	PickupMessage="You picked up the NEX Plas-Edge Sword"
	StaticMesh=StaticMesh'BWBP_SKBP10_Static.PlasEdge.PlasEdgePickup'
	Physics=PHYS_None
	DrawScale=0.220000
	CollisionHeight=4.000000
}

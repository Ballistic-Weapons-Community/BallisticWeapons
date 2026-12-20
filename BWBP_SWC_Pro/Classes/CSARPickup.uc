// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=383e66745ad3
//=============================================================================
// SARPickup.
//=============================================================================
class CSARPickup extends SARPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Static.usx
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithWar_Tex.Main.CSARSkin');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithWar_Static.CSARPickupHi');
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithWar_Static.CSARPickupLo');
}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithWar_Static.CSARPickupLo'
	InventoryType=Class'BWBP_SWC_Pro.CSARAssaultRifle'
	PickupMessage="You picked up the CS-AR 74"
	StaticMesh=StaticMesh'BWBP_SkrithWar_Static.CSARPickupHi'
}

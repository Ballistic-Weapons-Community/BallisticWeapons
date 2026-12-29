// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=360bf9e2b6b9
//=============================================================================
// M50Pickup.
// Camo system by Azarael
//=============================================================================
class C41Pickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
var int 		C41CamoIndex, C41OldCamoIndex;

replication
{
	reliable if (Role == ROLE_Authority)
		C41CamoIndex;
}

simulated function PostNetReceive()
{
	if (C41CamoIndex != C41OldCamoIndex)
	{
		C41OldCamoIndex = C41CamoIndex;
		Skins[0] = class<C41AssaultRifle>(InventoryType).default.CamoMaterials[C41CamoIndex];
	}
		
	Super.PostNetReceive();
}

simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.C41.C14_Main_Tex');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.C41.C14_v2_Tex');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.C41.C14_v3_Tex');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.C41.C14_v4_Tex');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.C41.C14_v5_Tex');
	Level.AddPrecacheMaterial(Shader'BWBP_SkrithInv_Tex.C41.C14_Main_Shader');
	Level.AddPrecacheMaterial(Shader'BWBP_SkrithInv_Tex.C41.C14_v2_Shader');
	Level.AddPrecacheMaterial(Shader'BWBP_SkrithInv_Tex.C41.C14_v3_Shader');
	Level.AddPrecacheMaterial(Shader'BWBP_SkrithInv_Tex.C41.C14_V4_Shader');
	Level.AddPrecacheMaterial(Shader'BWBP_SkrithInv_Tex.C41.C14_V5_Shader');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.C41Pickup');
}
defaultproperties
{
	C41CamoIndex=-1
	C41OldCamoIndex=-1
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithInv_Static.C41.C41Pickup'
	InventoryType=Class'BWBP_SWC_Pro.C41AssaultRifle'
	RespawnTime=20.000000
	PickupMessage="You picked up the C41 Assault Rifle"
	PickupSound=Sound'BW_Core_WeaponSound.M50.M50Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.C41.C41Pickup'
	Physics=PHYS_None
	DrawScale=0.350000
	CollisionHeight=4.000000
	bNetNotify=True
}

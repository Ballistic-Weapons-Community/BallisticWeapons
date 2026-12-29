//=============================================================================
// R9Pickup.
//=============================================================================
class LS440Pickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SKC_Tex.utx
#exec OBJ LOAD FILE=BWBP_SKC_Static.usx

simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SKC_Tex.LS440.LS440-Blue');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SKC_Static.LS440.LS440PickupLo');
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SKC_Static.LaserCarbine.PlasmaMuzzleFlash');

}

defaultproperties
{
     LowPolyStaticMesh=StaticMesh'BWBP_SKC_Static.LS440.LS440PickupLo'
     InventoryType=Class'BWBP_SKC_Pro.LS440Instagib'
     RespawnTime=60.000000
     PickupMessage="You picked up the LS-440M Instagib Rifle"
     PickupSound=Sound'BWBP_SKC_Sounds.LS14.Gauss-Pickup'
     StaticMesh=StaticMesh'BWBP_SKC_Static.LS440.LS440PickupHi'
     Physics=PHYS_None
     DrawScale=0.100000
     PickupDrawScale=0.100000
     CollisionHeight=3.000000
}

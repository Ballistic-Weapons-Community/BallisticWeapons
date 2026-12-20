// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=4e6638a3527d
//=============================================================================
// M30A2Pickup.
//=============================================================================
class M30A2Pickup extends BallisticCamoPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SKBP10_Tex.utx
#exec OBJ LOAD FILE=ONSstructureTextures.utx
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SKBP10_Tex.M30A2.M30A2-SA');
	Level.AddPrecacheMaterial(Texture'BWBP_SKBP10_Tex.M30A2.M30A2-SB');
	Level.AddPrecacheMaterial(Texture'BWBP_SKBP10_Tex.M30A2.M30A2-Laser');
	Level.AddPrecacheMaterial(Texture'BWBP_SKBP10_Tex.M30A2.M30A2-Gauss');
	Level.AddPrecacheMaterial(Texture'ONSstructureTextures.CoreGroup.Invisible');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.M900.M900Grenade');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.M900.M900MuzzleFlash');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.Brass.EmptyRifleRound');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.Ammo.M50Magazine');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.M50.M50PickupHi');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.M50.M50PickupLo');
}

simulated function PostNetReceive()
{
	if (SKCamoIndex != SKOldCamoIndex)
	{
		SKOldCamoIndex = SKCamoIndex;

		if (SKCamoIndex == 1) //M30A2
		{
     			PickupMessage="You picked up the M30A2 Tactical Rifle";
			Skins[0]=class<BallisticCamoWeapon>(InventoryType).default.CamoMaterials[3];
			Skins[1]=class<BallisticCamoWeapon>(InventoryType).default.CamoMaterials[4];
		}
		else if (SKCamoIndex == 0) //M30A1
		{
     			PickupMessage="You picked up the M30A1 Tactical Rifle";
			Skins[0]=class<BallisticCamoWeapon>(InventoryType).default.CamoMaterials[1];
			Skins[1]=class<BallisticCamoWeapon>(InventoryType).default.CamoMaterials[2];
		}
		else //Currently undefined
		{
			Skins[0]=class<BallisticCamoWeapon>(InventoryType).default.CamoMaterials[1];
			Skins[1]=class<BallisticCamoWeapon>(InventoryType).default.CamoMaterials[2];
		}
	}
		
	Super.PostNetReceive();
}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BW_Core_WeaponStatic.M50.M50PickupLo'
	InventoryType=Class'BWBP_SKC_Pro.M30A2AssaultRifle'
	RespawnTime=20.000000
	PickupMessage="You picked up the M30 Tactical Rifle"
	PickupSound=Sound'BW_Core_WeaponSound.M50.M50Putaway'
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.M50.M50PickupHi'
	Physics=PHYS_None
	DrawScale=0.350000
	Skins(0)=Texture'BWBP_SKBP10_Tex.M30A2.M30A2-SA'
	Skins(1)=Texture'BWBP_SKBP10_Tex.M30A2.M30A2-SB'
	Skins(2)=Combiner'BWBP_SKBP10_Tex.M30A2.M30A2-GunScope'
	Skins(3)=Texture'BWBP_SKBP10_Tex.M30A2.M30A2-Gauss'
	Skins(4)=Texture'BWBP_SKBP10_Tex.M30A2.M30A2-Laser'
	CollisionHeight=4.000000
}

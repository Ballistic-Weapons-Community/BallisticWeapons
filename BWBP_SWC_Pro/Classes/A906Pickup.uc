// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=da6e97f3180f
//=============================================================================
// A909Pickup.
//=============================================================================
class A906Pickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.A909.WristBladeSkin');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.Decals.A73BladeCut');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.Decals.A73BladeCutWood');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.A909.A909Hi');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.A909.A909Lo');
}
defaultproperties
{
	bOnSide=False
	LowPolyStaticMesh=StaticMesh'BW_Core_WeaponStatic.A909.A909Lo'
	PickupDrawScale=0.300000
	InventoryType=Class'BWBP_SWC_Pro.A906PoisonSkrithBlades'
	RespawnTime=10.000000
	PickupMessage="You picked up the A906 Poison Skrith Wrist Blades"
	PickupSound=Sound'BW_Core_WeaponSound.A909.A909Putaway'
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.A909.A909Hi'
	bOrientOnSlope=True
	Physics=PHYS_None
	DrawScale=0.350000
	Skins(0)=Shader'BWBP_SkrithWar_Tex.Main.PoisonWristBladeShiny'
	Skins(1)=Shader'BWBP_SkrithWar_Tex.Main.PoisonWristBladeShiny'
	CollisionHeight=4.000000
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=064e6c2e0fa8
//=============================================================================
// RX22APickup.
//=============================================================================
class RX22EPickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.RX22A.RX22AShield');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.RX22A.RX22ASign');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithWar_Tex.Main.RX22ETank');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithWar_Tex.Main.RX22ESkin');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.RX22A.FlamerPickup');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.RX22A.FlamerPickupLD');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.RX22A.FlamerCanHeater');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.RX22A.FlamerTank');
}
defaultproperties
{
	bOnSide=False
	LowPolyStaticMesh=StaticMesh'BW_Core_WeaponStatic.RX22A.FlamerPickupLD'
	PickupDrawScale=0.350000
	InventoryType=Class'BWBP_SWC_Pro.RX22EFlamer'
	PickupMessage="You picked up the RX22E Flame Thrower"
	PickupSound=Sound'BW_Core_WeaponSound.RX22A.RX22A-Putaway'
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.RX22A.FlamerPickup'
	Physics=PHYS_None
	DrawScale=0.350000
	Skins(0)=Texture'BWBP_SkrithWar_Tex.Main.RX22ESkin'
	Skins(1)=FinalBlend'BW_Core_WeaponTex.RX22A.RX22AShieldFB'
	Skins(2)=Texture'BWBP_SkrithWar_Tex.Main.RX22ETank'
	Skins(3)=Texture'BW_Core_WeaponTex.RX22A.RX22ASign'
	Skins(4)=FinalBlend'BW_Core_WeaponTex.RX22A.RX22ATankFinal'
	CollisionHeight=5.000000
}

//=============================================================================
// RX22AWeaponParams.
//
// What the RX22A's game styles share whole: its camos. Each style's params class
// (RX22AWeaponParamsClassic, RX22AWeaponParamsComp, RX22AWeaponParamsRealistic, RX22AWeaponParamsTactical) extends this one.
//=============================================================================
class RX22AWeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=RX22A_Green
		Index=0
		CamoName="Green"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=RX22A_Tan
		Index=1
		CamoName="Tan"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.RX22ACamos.RX22ESkin",Index=1,AIndex=0,PIndex=0)
		Weight=10
	End Object

	Camos(0)=WeaponCamo'RX22A_Green'
	Camos(1)=WeaponCamo'RX22A_Tan'
}

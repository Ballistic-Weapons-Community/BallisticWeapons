//=============================================================================
// Z250WeaponParams.
//
// What the Z250's game styles share whole: its camos. Each style's params class
// (Z250WeaponParamsClassic, Z250WeaponParamsComp, Z250WeaponParamsRealistic, Z250WeaponParamsTactical) extends this one.
//=============================================================================
class Z250WeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=Z250_Green
		Index=0
		CamoName="Green"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=Z250_Gold
		Index=1
		CamoName="Gold"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.Z250Camos.Z250_body_SH2",Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.Z250Camos.Z250_Sight_SH2",Index=2,AIndex=1,PIndex=1)
		Weight=1
	End Object

	Camos(0)=WeaponCamo'Z250_Green'
	Camos(1)=WeaponCamo'Z250_Gold'
}

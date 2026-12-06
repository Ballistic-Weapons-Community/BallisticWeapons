//=============================================================================
// LS14WeaponParams.
//
// What the LS14's game styles share whole: its camos. Each style's params class
// (LS14WeaponParamsClassic, LS14WeaponParamsComp, LS14WeaponParamsRealistic, LS14WeaponParamsTactical) extends this one.
//=============================================================================
class LS14WeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=LS14_Black
		Index=0
		CamoName="Black"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=LS440_Black
		Index=1
		CamoName="Black"
		Weight=10
	End Object

	Begin Object Class=WeaponCamo Name=LS440_Green
		Index=2
		CamoName="OD Green"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.LS440Camos.LS440-Green",Index=1,AIndex=0,PIndex=-1)
		Weight=5
	End Object

	Camos(0)=WeaponCamo'LS14_Black'
	Camos(1)=WeaponCamo'LS440_Black'
	Camos(2)=WeaponCamo'LS440_Green'
}

//=============================================================================
// LonghornWeaponParams.
//
// What the Longhorn's game styles share whole: its camos. Each style's params class
// (LonghornWeaponParamsClassic, LonghornWeaponParamsComp, LonghornWeaponParamsRealistic, LonghornWeaponParamsTactical) extends this one.
//=============================================================================
class LonghornWeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=Long_Brass
		Index=0
		CamoName="Brass"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=Long_Black
		Index=1
		CamoName="Black"
		Weight=10
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.LonghornCamos.Longhorn-MainBlack",Index=1,AIndex=0,PIndex=0)
	End Object

	Begin Object Class=WeaponCamo Name=Long_Green
		Index=2
		CamoName="Reserve"
		Weight=10
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.LonghornCamos.Longhorn-MainMil",Index=1,AIndex=0,PIndex=0)
	End Object

	Begin Object Class=WeaponCamo Name=Long_Silver
		Index=3
		CamoName="Silver"
		Weight=5
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.LonghornCamos.Longhorn-MainSilver",Index=1,AIndex=0,PIndex=0)
	End Object

	Begin Object Class=WeaponCamo Name=Long_Meat
		Index=4
		CamoName="Meat"
		Weight=1
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.LonghornCamos.Longhorn-MainMeat",Index=1,AIndex=0,PIndex=0)
	End Object

	Camos(0)=WeaponCamo'Long_Brass'
	Camos(1)=WeaponCamo'Long_Black'
	Camos(2)=WeaponCamo'Long_Green'
	Camos(3)=WeaponCamo'Long_Silver'
	Camos(4)=WeaponCamo'Long_Meat' // :o)
}

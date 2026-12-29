//=============================================================================
// AK91WeaponParams.
//
// What the AK91's game styles share whole: its camos. Each style's params class
// (AK91WeaponParamsClassic, AK91WeaponParamsComp, AK91WeaponParamsRealistic, AK91WeaponParamsTactical) extends this one.
//=============================================================================
class AK91WeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=VK_Red
		Index=0
		CamoName="Red"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=VK_Green
		Index=1
		CamoName="Green"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.AK91Camos.AK91-TopGreen",Index=2,AIndex=1,PIndex=1)
		Weight=20
	End Object

	Begin Object Class=WeaponCamo Name=VK_Black
		Index=2
		CamoName="Black"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.AK91Camos.AK91-MiscRed",Index=1,AIndex=0,PIndex=-1)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.AK91Camos.AK91-TopBlack",Index=2,AIndex=1,PIndex=1)
		Weight=10
	End Object

	Begin Object Class=WeaponCamo Name=VK_Desert
		Index=3
		CamoName="Desert"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.AK91Camos.AK91-MiscRed",Index=1,AIndex=0,PIndex=-1)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.AK91Camos.AK91-TopDesert",Index=2,AIndex=1,PIndex=1)
		Weight=10
	End Object

	Begin Object Class=WeaponCamo Name=VK_Quantum
		Index=4
		CamoName="Quantum"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.AK91Camos.AK91-MiscRed",Index=1,AIndex=0,PIndex=-1)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.AK91Camos.AK91-MainQuantumShine",Index=2,AIndex=1,PIndex=1)
		Weight=3
	End Object

	Begin Object Class=WeaponCamo Name=VK_Gold
		Index=5
		CamoName="Gold"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.AK91Camos.AK91-MiscRed",Index=1,AIndex=0,PIndex=-1)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.AK91Camos.AK91-TopGold",Index=2,AIndex=1,PIndex=1)
		Weight=1
	End Object

	Camos(0)=WeaponCamo'VK_Red'
	Camos(1)=WeaponCamo'VK_Green'
	Camos(2)=WeaponCamo'VK_Black'
	Camos(3)=WeaponCamo'VK_Desert'
	Camos(4)=WeaponCamo'VK_Quantum'
	Camos(5)=WeaponCamo'VK_Gold'
}

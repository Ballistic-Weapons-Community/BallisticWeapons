//=============================================================================
// PumaWeaponParams.
//
// What the Puma's game styles share whole: its camos. Each style's params class
// (PumaWeaponParamsClassic, PumaWeaponParamsComp, PumaWeaponParamsRealistic, PumaWeaponParamsTactical) extends this one.
//=============================================================================
class PumaWeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=PUMA_Gray
		Index=0
		CamoName="Gray"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=PUMA_Black
		Index=1
		CamoName="Black"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.PUMACamos.PUMA2-MainDark",Index=1,AIndex=0,PIndex=1)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.PUMACamos.PUMA2-BackDark",Index=2,AIndex=1,PIndex=2)
		Weight=20
	End Object

	Begin Object Class=WeaponCamo Name=PUMA_HexGreen
		Index=2
		CamoName="Hex Green"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.PUMACamos.PUMA-MainHexGreen",Index=1,AIndex=0,PIndex=1)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.PUMACamos.PUMA-BackHexGreen",Index=2,AIndex=1,PIndex=2)
		Weight=10
	End Object

	Begin Object Class=WeaponCamo Name=PUMA_HexBlue
		Index=3
		CamoName="Hex Blue"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.PUMACamos.PUMA-MainHexBlue",Index=1,AIndex=0,PIndex=1)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.PUMACamos.PUMA-BackHexBlue",Index=2,AIndex=1,PIndex=2)
		Weight=10
	End Object

	Begin Object Class=WeaponCamo Name=PUMA_Wood
		Index=4
		CamoName="Classic"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.PUMACamos.PUMA-MainWood",Index=1,AIndex=0,PIndex=1)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.PUMACamos.PUMA-BackWood",Index=2,AIndex=1,PIndex=2)
		Weight=10
	End Object

	Begin Object Class=WeaponCamo Name=PUMA_Pants
		Index=5
		CamoName="Fabulous"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.PUMACamos.PUMA-MainKitty",Index=1,AIndex=0,PIndex=1)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.PUMACamos.PUMA-BackKitty",Index=2,AIndex=1,PIndex=2)
		Weight=3
	End Object

	Begin Object Class=WeaponCamo Name=PUMA_Gold
		Index=6
		CamoName="Gold"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.PUMACamos.PUMA-MainGold",Index=1,AIndex=0,PIndex=1)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.PUMACamos.PUMA2-BackDark",Index=2,AIndex=1,PIndex=2)
		Weight=1
	End Object

	Camos(0)=WeaponCamo'PUMA_Gray'
	Camos(1)=WeaponCamo'PUMA_Black'
	Camos(2)=WeaponCamo'PUMA_HexGreen'
	Camos(3)=WeaponCamo'PUMA_HexBlue'
	Camos(4)=WeaponCamo'PUMA_Wood'
	Camos(5)=WeaponCamo'PUMA_Pants'
	Camos(6)=WeaponCamo'PUMA_Gold'
}

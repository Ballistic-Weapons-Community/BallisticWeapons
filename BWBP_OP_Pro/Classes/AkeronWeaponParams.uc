//=============================================================================
// AkeronWeaponParams.
//
// What the Akeron's game styles share whole: its camos. Each style's params class
// (AkeronWeaponParamsClassic, AkeronWeaponParamsComp, AkeronWeaponParamsRealistic, AkeronWeaponParamsTactical) extends this one.
//=============================================================================
class AkeronWeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=AN56_Brown
		Index=0
		CamoName="Brown"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=AN56_Blue
		Index=1
		CamoName="Blue"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-FrontBlue",Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-BackBlue",Index=2,AIndex=1,PIndex=1)
		WeaponMaterialSwaps(3)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-GripBlack",Index=3,AIndex=2,PIndex=2)
		Weight=15
	End Object

	Begin Object Class=WeaponCamo Name=AN56_Red
		Index=2
		CamoName="Red"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-FrontRed",Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-BackRed",Index=2,AIndex=1,PIndex=1)
		WeaponMaterialSwaps(3)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-GripBlack",Index=3,AIndex=2,PIndex=2)
		Weight=15
	End Object

	Begin Object Class=WeaponCamo Name=AN56_White
		Index=3
		CamoName="White"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-FrontWhite",Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-BackWhite",Index=2,AIndex=1,PIndex=1)
		WeaponMaterialSwaps(3)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-GripBlack",Index=3,AIndex=2,PIndex=2)
		Weight=10
	End Object

	Begin Object Class=WeaponCamo Name=AN56_Stripes
		Index=4
		CamoName="MLN Labs"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-FrontStripes",Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-BackStripes",Index=2,AIndex=1,PIndex=1)
		WeaponMaterialSwaps(3)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-GripBlack",Index=3,AIndex=2,PIndex=2)
		Weight=7
	End Object

	Begin Object Class=WeaponCamo Name=AN56_Meat
		Index=5
		CamoName="MEAT"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-FrontMeat",Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-BackMeat",Index=2,AIndex=1,PIndex=1)
		WeaponMaterialSwaps(3)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-GripBlack",Index=3,AIndex=2,PIndex=2)
		Weight=3
	End Object

	Begin Object Class=WeaponCamo Name=AN56_Gold
		Index=6
		CamoName="Gold"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-FrontGold",Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-BackGold",Index=2,AIndex=1,PIndex=1)
		WeaponMaterialSwaps(3)=(MaterialName="BWBP_Camos_Tex.AkeronCamos.Akeron-GripBlack",Index=3,AIndex=2,PIndex=2)
		Weight=1
	End Object

	Camos(0)=WeaponCamo'AN56_Brown'
	Camos(1)=WeaponCamo'AN56_Blue'
	Camos(2)=WeaponCamo'AN56_Red'
	Camos(3)=WeaponCamo'AN56_White'
	Camos(4)=WeaponCamo'AN56_Stripes'
	Camos(5)=WeaponCamo'AN56_Meat'
	Camos(6)=WeaponCamo'AN56_Gold'
}

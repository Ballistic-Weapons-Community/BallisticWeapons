//=============================================================================
// RaygunWeaponParams.
//
// What the Raygun's game styles share whole: its camos. Each style's params class
// (RaygunWeaponParamsClassic, RaygunWeaponParamsComp, RaygunWeaponParamsRealistic, RaygunWeaponParamsTactical) extends this one.
//=============================================================================
class RaygunWeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=Raygun_Silver
		Index=0
		CamoName="Silver"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=Raygun_Blue
		Index=1
		CamoName="Blue"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.RaygunCamos.Raygun_Blue_S",Index=1,AIndex=0,PIndex=0)
		Weight=15
	End Object

	Begin Object Class=WeaponCamo Name=Raygun_Black
		Index=2
		CamoName="Black"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.RaygunCamos.Raygun_Black_S",Index=1,AIndex=0,PIndex=0)
		Weight=15
	End Object

	Begin Object Class=WeaponCamo Name=Raygun_Wood
		Index=3
		CamoName="Wood"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.RaygunCamos.Raygun_Wooden_S",Index=1,AIndex=0,PIndex=0)
		Weight=10
	End Object

	Begin Object Class=WeaponCamo Name=Raygun_Emerald
		Index=4
		CamoName="Emerald"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.RaygunCamos.Raygun_Emerald_S",Index=1,AIndex=0,PIndex=0)
		Weight=5
	End Object

	Begin Object Class=WeaponCamo Name=Raygun_Gold
		Index=5
		CamoName="Gold"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.RaygunCamos.Raygun_GnB_S",Index=1,AIndex=0,PIndex=0)
		Weight=1
	End Object

	Camos(0)=WeaponCamo'Raygun_Silver'
	Camos(1)=WeaponCamo'Raygun_Blue'
	Camos(2)=WeaponCamo'Raygun_Black'
	Camos(3)=WeaponCamo'Raygun_Wood'
	Camos(4)=WeaponCamo'Raygun_Emerald'
	Camos(5)=WeaponCamo'Raygun_Gold'
}

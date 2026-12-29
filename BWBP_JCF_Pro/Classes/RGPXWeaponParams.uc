//=============================================================================
// RGPXWeaponParams.
//
// What the RGPX's game styles share whole: its camos. Each style's params class
// (RGPXWeaponParamsArena, RGPXWeaponParamsClassic, RGPXWeaponParamsRealistic, RGPXWeaponParamsTactical) extends this one.
//=============================================================================
class RGPXWeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=RPG_Orange
		Index=0
		CamoName="Orange"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=RPG_Green
		Index=1
		CamoName="Green"
		Weight=10
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.RGPCamos.RGP_Launcher_S2",Index=1,AIndex=0,PIndex=0)
	End Object

	Begin Object Class=WeaponCamo Name=RPG_Wood
		Index=2
		CamoName="Wood"
		Weight=10
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.RGPCamos.RGX_Black_Diff",Index=1,AIndex=0,PIndex=0)
	End Object

	Camos(0)=WeaponCamo'RPG_Orange'
	Camos(1)=WeaponCamo'RPG_Green'
	Camos(2)=WeaponCamo'RPG_Wood'
}

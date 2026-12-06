//=============================================================================
// VSKWeaponParams.
//
// What the VSK's game styles share whole: its camos. Each style's params class
// (VSKWeaponParamsArena, VSKWeaponParamsClassic, VSKWeaponParamsRealistic, VSKWeaponParamsTactical) extends this one.
//=============================================================================
class VSKWeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=VSK_Gray
		Index=0
		CamoName="Gray"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=VSK_UTC
		Index=1
		CamoName="UTC"
		Weight=10
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,PIndex=-1,AIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.VSKCamos.UTCVskShine",Index=1,PIndex=0,AIndex=0)
	End Object

	Camos(0)=WeaponCamo'VSK_Gray'
    Camos(1)=WeaponCamo'VSK_UTC'
}

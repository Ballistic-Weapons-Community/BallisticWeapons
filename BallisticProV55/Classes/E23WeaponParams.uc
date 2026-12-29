//=============================================================================
// E23WeaponParams.
//
// What the E23's game styles share whole: its camos. Each style's params class
// (E23WeaponParamsClassic, E23WeaponParamsComp, E23WeaponParamsRealistic, E23WeaponParamsTactical) extends this one.
//=============================================================================
class E23WeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=VPR_Gray
		Index=0
		CamoName="Purple"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=VPR_UTC
		Index=1
		CamoName="UTC"
		Weight=10
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,PIndex=-1,AIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.ViperCamos.UTCViperShine",Index=1,PIndex=0,AIndex=0)
	End Object

	Camos(0)=WeaponCamo'VPR_Gray'
    Camos(1)=WeaponCamo'VPR_UTC'
}

//=============================================================================
// MX32WeaponParams.
//
// What the MX32's game styles share whole: its camos. Each style's params class
// (MX32WeaponParamsClassic, MX32WeaponParamsComp, MX32WeaponParamsRealistic, MX32WeaponParamsTactical) extends this one.
//=============================================================================
class MX32WeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=MX32_White
		Index=0
		CamoName="White"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=MX32_Desert
		Index=1
		CamoName="Desert"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.MX32Camos.MX32_Weapon_S2",Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.MX32Camos.MX32_Attach_S2",Index=2,AIndex=1,PIndex=1)
		Weight=15
	End Object

	Begin Object Class=WeaponCamo Name=MX32_Ruby
		Index=2
		CamoName="Ruby"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.MX32Camos.MX32_Weapon_S3",Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.MX32Camos.MX32_Attach_S3",Index=2,AIndex=1,PIndex=1)
		Weight=5
	End Object

	Begin Object Class=WeaponCamo Name=MX32_Gold
		Index=3
		CamoName="Gold"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.MX32Camos.MX32_Weapon_S1",Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.MX32Camos.MX32_Attach_S1",Index=2,AIndex=1,PIndex=1)
		Weight=1
	End Object

	Camos(0)=WeaponCamo'MX32_White'
	Camos(1)=WeaponCamo'MX32_Desert'
	Camos(2)=WeaponCamo'MX32_Ruby'
	Camos(3)=WeaponCamo'MX32_Gold'
}

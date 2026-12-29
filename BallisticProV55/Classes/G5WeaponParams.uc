//=============================================================================
// G5WeaponParams.
//
// What the G5's game styles share whole: its camos. Each style's params class
// (G5WeaponParamsClassic, G5WeaponParamsComp, G5WeaponParamsRealistic, G5WeaponParamsTactical) extends this one.
//=============================================================================
class G5WeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=G5_UTC
		Index=0
		CamoName="UTC Jungle"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=G5_Pirate
		Index=1
		CamoName="Pirate Gray"
		Weight=10
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.G5Camos.SMAA-Shine",Index=1,AIndex=1,PIndex=0)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.G5Camos.SMAA-Shine",Index=-1,AIndex=0,PIndex=-1)
		WeaponMaterialSwaps(3)=(MaterialName="BWBP_Camos_Tex.G5Camos.SMAAScope",Index=2,AIndex=5,PIndex=4)
		WeaponMaterialSwaps(4)=(MaterialName="BWBP_Camos_Tex.G5Camos.SMAARocket",Index=4,AIndex=3,PIndex=3)
	End Object

	Camos(0)=WeaponCamo'G5_UTC'
	Camos(1)=WeaponCamo'G5_Pirate'
}

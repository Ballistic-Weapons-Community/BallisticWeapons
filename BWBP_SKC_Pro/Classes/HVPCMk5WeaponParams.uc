//=============================================================================
// HVPCMk5WeaponParams.
//
// What the HVPCMk5's game styles share whole: its camos. Each style's params class
// (HVPCMk5WeaponParamsClassic, HVPCMk5WeaponParamsComp, HVPCMk5WeaponParamsRealistic, HVPCMk5WeaponParamsTactical) extends this one.
//=============================================================================
class HVPCMk5WeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=HVPC_Proto
		Index=0
		CamoName="Prototype"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_SKC_Tex.HVPC.HVPC-MainProto",Index=1,AIndex=0,PIndex=1)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_SKC_Tex.HVPC.HVPC-MiscProto",Index=2,AIndex=1,PIndex=2)
		WeaponMaterialSwaps(3)=(Material=Texture'BW_Core_WeaponTex.Misc.Invisible',Index=3,AIndex=2,PIndex=3)
		WeaponMaterialSwaps(4)=(Material=Texture'BWBP_SKC_Tex.Stim.Stim-Glass',Index=4,AIndex=3,PIndex=4)
		WeaponMaterialSwaps(5)=(Material=TexPanner'BWBP_SKC_Tex.X82.X82MeatPan',Index=5,AIndex=-1,PIndex=5)
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=HVPC_DeusEx
		Index=1
		CamoName="Green Core"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_SKC_Tex.HVPC.HVPCCamos.HVPC-Main",Index=1,AIndex=0,PIndex=1)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_SKC_Tex.HVPC.HVPCCamos.HVPC-Misc",Index=2,AIndex=1,PIndex=2)
		WeaponMaterialSwaps(3)=(Material=Shader'BWBP_SKC_Tex.Eagle.Eagle-SightDot',Index=3,AIndex=2,PIndex=3)
		WeaponMaterialSwaps(4)=(Material=Texture'BWBP_SKC_Tex.Stim.Stim-Glass',Index=4,AIndex=3,PIndex=4)
		WeaponMaterialSwaps(5)=(Material=TexPanner'BWBP_SKC_Tex.X82.X82MeatPan',Index=5,AIndex=-1,PIndex=5)
		Weight=10
	End Object

	Begin Object Class=WeaponCamo Name=HVPC_Standard
		Index=2
		CamoName="Red Core"
		Weight=10
	End Object

	Begin Object Class=WeaponCamo Name=HVPC_Black
		Index=3
		CamoName="Mil-Spec"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_SKC_Tex.HVPC.HVPC-MainBlack",Index=1,AIndex=0,PIndex=1)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_SKC_Tex.HVPC.HVPC-MiscBlack",Index=2,AIndex=1,PIndex=2)
		WeaponMaterialSwaps(3)=(Material=Shader'BWBP_SKC_Tex.Eagle.Eagle-SightDot',Index=3,AIndex=2,PIndex=3)
		WeaponMaterialSwaps(4)=(Material=Texture'BWBP_SKC_Tex.Stim.Stim-Glass',Index=4,AIndex=3,PIndex=4)
		WeaponMaterialSwaps(5)=(Material=TexPanner'BWBP_SKC_Tex.X82.X82MeatPan',Index=5,AIndex=-1,PIndex=5)
		Weight=3
	End Object

	Camos(0)=WeaponCamo'HVPC_Proto'
	Camos(1)=WeaponCamo'HVPC_DeusEx'
	Camos(2)=WeaponCamo'HVPC_Standard'
	Camos(3)=WeaponCamo'HVPC_Black'
}

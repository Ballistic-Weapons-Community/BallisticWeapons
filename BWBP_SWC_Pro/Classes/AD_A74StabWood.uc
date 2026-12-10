// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=590c69876d75
//=============================================================================
// AD_A73StabWood.
//=============================================================================
class AD_A74StabWood extends AD_ImpactDecal
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
simulated event PostBeginPlay()
{
	local Rotator R;

	R = Rotation;
	R.Roll = 8192 - R.Yaw + Rotator(Owner.Location - Location).Yaw;
	SetRotation (R);

	Super.PostBeginPlay();
}
defaultproperties
{
	bRandomRotate=False
	DrawScaleVariance=0.050000
	ProjTexture=Texture'BWBP_SkrithInv_Tex.SkrithHR.A74BladeCutWood'
	DrawScale=0.200000
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=20909c8fe576
//=============================================================================
// AD_A73Stab.
//=============================================================================
class AD_A74Stab extends AD_ImpactDecal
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
	ProjTexture=Texture'BWBP_SkrithInv_Tex.SkrithHR.A74BladeCut'
	DrawScale=0.200000
}

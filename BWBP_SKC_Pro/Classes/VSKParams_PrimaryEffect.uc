//=============================================================================
// VSKParams_PrimaryEffect.
//
// The values most VSK PrimaryEffect blocks share (2 blocks in Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class VSKParams_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=12000.000000,Max=15000.000000)
	WaterTraceRange=5000.0
	DecayRange=(Min=0.0,Max=0.0)
	Damage=60
	HeadMult=2.3
	LimbMult=0.65
	DamageType=Class'BWBP_SKC_Pro.DT_VSKTranq'
	DamageTypeHead=Class'BWBP_SKC_Pro.DT_VSKTranqHead'
	DamageTypeArm=Class'BWBP_SKC_Pro.DT_VSKTranq'
	PenetrationEnergy=1.000000
	PenetrateForce=150
	PDamageFactor=0.6
	WallPDamageFactor=0.4
	SpreadMode=FSM_Rectangle
	MuzzleFlashClass=Class'BWBP_SKC_Pro.VSKSilencedFlash'
	FlashScaleFactor=0.800000
	FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.VSK.VSK-SuperShot',Volume=1.100000,Slot=SLOT_Interact,bNoOverride=False)
	Recoil=32.000000
	Chaos=-1.0
	Inaccuracy=(X=16,Y=16)
	WarnTargetPct=0.200000
}

// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=2e87d555d512
//=============================================================================
// DT_HVCLightning.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class DT_HPSCLightning extends DT_BWMiscDamage;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
static function class<Effects> GetPawnDamageEffect( vector HitLocation, float Damage, vector Momentum, Pawn Victim, bool bLowDetail )
{
	if (PlayerController(Victim.Controller) != None)
		PlayerController(Victim.Controller).ClientFlash(default.FlashF, default.FlashV);
	return super.GetPawnDamageEffect(HitLocation, Damage, Momentum, Victim, bLowDetail);
}

static function bool OverrideCanSever(Pawn Pawn, name Bone, int Damage, vector HitLoc, vector HitRay, bool bDirectHit, out byte bCanSever)
{
	switch (Bone)
	{
		case 'pelvis'	: if (200 + Rand(150) < Damage * default.GibModifier) bCanSever=1; break;
		case 'spine'	: if (200 + Rand(150) < Damage * default.GibModifier) bCanSever=1; break;
		case 'head'		: if (50 + Rand(50) < Damage * default.GibModifier) bCanSever=1; break;
		case 'lshoulder': if (60 + Rand(60) < Damage * default.GibModifier) bCanSever=1; break;
		case 'rshoulder': if (60 + Rand(60) < Damage * default.GibModifier) bCanSever=1; break;
		case 'lfarm'	: if (30 + Rand(30) < Damage * default.GibModifier) bCanSever=1; break;
		case 'rfarm'	: if (30 + Rand(30) < Damage * default.GibModifier) bCanSever=1; break;
		case 'lhand'	: if (20 + Rand(20) < Damage * default.GibModifier) bCanSever=1; break;
		case 'righthand': if (20 + Rand(20) < Damage * default.GibModifier) bCanSever=1; break;
		case 'rhand'	: if (20 + Rand(20) < Damage * default.GibModifier) bCanSever=1; break;
		case 'lthigh'	: if (60 + Rand(60) < Damage * default.GibModifier) bCanSever=1; break;
		case 'rthigh'	: if (60 + Rand(60) < Damage * default.GibModifier) bCanSever=1; break;
		case 'lfoot'	: if (20 + Rand(20) < Damage * default.GibModifier) bCanSever=1; break;
		case 'rfoot'	: if (20 + Rand(20) < Damage * default.GibModifier) bCanSever=1; break;
	}
	return true;
}
defaultproperties
{
	FlashF=0.500000
	FlashV=(X=800.000000,Y=800.000000,Z=2000.000000)
	DeathStrings(0)="%o was enlightened by %k."
	DeathStrings(1)="%o was struck down by %k's lightning."
	DeathStrings(2)="%k electrocuted %o with %kh lightning gun."
	DeathStrings(3)="%k brutally seared %o into ash with %kh HPSC."
	DeathStrings(4)="%o screamed and burned as %k poured lightning into %vm."
	DeathStrings(5)="%k tossed %o around with scorching lightning."
	DeathStrings(6)="%k exerted the wrath of god on %o."
	BloodManagerName="BallisticProV55.BloodMan_Lightning"
	ShieldDamage=10
	bDetonatesBombs=False
	bIgniteFires=True
	DamageDescription=",Electro,"
	bMultiSever=True
	WeaponClass=Class'BWBP_SWC_Pro.HPSCMk3LightningGun'
	DeathString="%o was was enlightened by %k."
	FemaleSuicide="%o was struck down by the hand of god."
	MaleSuicide="%o was struck down by the hand of god."
	bInstantHit=True
	bCauseConvulsions=True
	GibModifier=5.000000
	DamageOverlayMaterial=Shader'BWBP_SkrithInv_Tex.PurpleLightningGun.PurpLightningHit'
	DamageOverlayTime=0.900000
	GibPerterbation=0.250000
	KDamageImpulse=20000.000000
}

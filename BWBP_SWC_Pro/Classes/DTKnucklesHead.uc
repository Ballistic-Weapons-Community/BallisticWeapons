// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=dc5afa8342f5
//=============================================================================
// DTA909Head.
//
// Damagetype for knuckles to the head
// Causes blur and a flash effect
//=============================================================================
class DTKnucklesHead extends DTKnuckles;


static function class<Effects> GetPawnDamageEffect( vector HitLocation, float Damage, vector Momentum, Pawn Victim, bool bLowDetail )
{
	if (PlayerController(Victim.Controller) != None)
		PlayerController(Victim.Controller).ClientFlash(default.FlashF, default.FlashV);
	return super.GetPawnDamageEffect(HitLocation, Damage, Momentum, Victim, bLowDetail);
}

// Apply motion blur - use a custom class to ignore settings
static function LocalHitEffects (Pawn Victim, name HitBone, vector HitLocation, vector HitRay, int Damage)
{
	local float ScaleFactor;

	if (/*default.bUseMotionBlur && */Victim.level.NetMode != NM_DedicatedServer && Victim.level.GetLocalPlayerController().ViewTarget == Victim /*Victim.IsLocallyControlled() PlayerController(Victim.Controller) != None*/ && Damage > default.MinMotionBlurDamage)
	{
		//log("Spawned blur");
		ScaleFactor = FMin(1.0, (Damage-default.MinMotionBlurDamage)/default.MotionBlurDamageRange);
		class'Knuckles_MotionBlurActor'.static.DoMotionBlur(PlayerController(Victim.Controller), default.MotionBlurFactor * ScaleFactor, default.MotionBlurTime * ScaleFactor);
	}
}
defaultproperties
{
	FlashF=0.100000
	DeathStrings(0)="%k bruised %o with %kh knuckles."
	DeathStrings(1)="%k smacked the flesh off %o's head."
	DeathStrings(2)="%o lost %vh head in a whirl of %k's fists of fury."
	DeathStrings(3)="%k went Muhammad Ali on %o's face."
	MinMotionBlurDamage=1.000000
	MotionBlurDamageRange=100.000000
	MotionBlurFactor=10.000000
	MotionBlurTime=8.000000
	bUseMotionBlur=True
	DeathString="%k went Muhammad Ali on %o's face."
	bAlwaysSevers=True
	bSpecial=True
}

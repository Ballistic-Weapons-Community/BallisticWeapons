//=============================================================================
// SoftSoot - thick black smoke. Subtractive takes light away from what is
// behind it, which is what black smoke does.
//=============================================================================
class SoftSoot extends SoftEmitter;

defaultproperties
{
     Style=STY_Subtractive
     mMaxParticles=40
     mStartParticles=12
     mRegenRange(0)=8.000000
     mRegenRange(1)=10.000000
     mLifeRange(0)=2.500000
     mLifeRange(1)=3.500000
     mSpeedRange(0)=20.000000
     mSpeedRange(1)=55.000000
     mDirDev=(X=0.600000,Y=0.600000,Z=0.600000)
     mPosDev=(X=25.000000,Y=25.000000,Z=4.000000)
     mSpinRange(0)=-15.000000
     mSpinRange(1)=15.000000
     mSizeRange(0)=45.000000
     mSizeRange(1)=60.000000
     mGrowthRate=14.000000
     mColorRange(0)=(R=120,G=120,B=120,A=255)
     mColorRange(1)=(R=160,G=160,B=160,A=255)
     mAttenKa=0.300000
}

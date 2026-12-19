//=============================================================================
// SoftEmitter - an xEmitter that is soft wherever SoftDepth can make it so,
// with or without the mutator. Extend this, or place it in a map.
//
// Style has to be Translucent, Additive or Subtractive:
//   Translucent   light smoke, steam, dust, fire, glows
//   Subtractive   black smoke
// Alpha can't be done (see SoftDepth.LookOf).
//=============================================================================
class SoftEmitter extends xEmitter;

var() bool	bShapeInAlpha;		// the texture's shape is in its alpha channel, not drawn on black
var() float	FadeDistance;		// 0 takes the one from SoftParticles.ini

simulated event PostNetBeginPlay()
{
	Super.PostNetBeginPlay();
	class'SoftDepth'.static.Wake(self);
}

defaultproperties
{
     Style=STY_Translucent
     Skins(0)=Texture'SoftPuff'
     mNumTileColumns=2
     mNumTileRows=2
     mRandTextures=True
     mRandOrient=True
     bSuspendWhenNotVisible=False
}

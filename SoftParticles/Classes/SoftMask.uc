//=============================================================================
// SoftMask - makes one Emitter soft.
//
// An Emitter won't take a material, but it can take projectors, and those
// multiply a picture into its colours. This one projects from the eye, and its
// picture says for each pixel how far the emitter is in front of what is
// behind it. Glows, fire and light or dark smoke go away where it is black.
//
// The picture only knows one distance for the whole emitter (SoftDepth.Measure
// picks it). The emitter wears it while the frame is drawn and not a moment
// longer, so nothing in the game gets to see any of this.
//=============================================================================
class SoftMask extends Projector;

var ScriptedTexture			Sheet;
var Material				Seen, Show, Draw[4];	// Draw: one for each gain, like SoftDepth.Fade
var ConstantColor			From;			// where the emitter starts, as a step of the depth picture
var int						Step;

var Emitter					Who;
var name					WasTag;
var array<ParticleEmitter>	Parts;

// (a Projector puts itself on the walls around it here)
simulated event PostBeginPlay();

// Parts of an Emitter that go by colour alone. Alpha blended ones would turn black, and ones that lie on a wall would
// go away altogether.
static function bool CanSoften(ParticleEmitter P)
{
	local SpriteEmitter S;

	S = SpriteEmitter(P);
	return S != None && !S.Disabled && S.Texture != None && S.ZTest
		&& (S.DrawStyle == PTDS_Translucent || S.DrawStyle == PTDS_Brighten || S.DrawStyle == PTDS_Darken)
		&& (S.UseDirectionAs == PTDU_None || S.UseDirectionAs == PTDU_Up || S.UseDirectionAs == PTDU_Right || S.UseDirectionAs == PTDU_Scale);
}

simulated function Wear(Emitter E, int Which)
{
	local int i;

	Who = E;
	SetLocation(E.Location - vect(16, 0, 0));
	SetDrawScale(32.0 / float(Sheet.USize));
	ProjTexture = Sheet;
	// The engine looks for projectors around an emitter by the box this works out. It has nothing to project on, so
	// nothing else comes of it.
	AttachProjector();
	DetachProjector(true);
	Matrix = SoftDepth(Owner).ToDepth;
	SetCollision(true, false, false);

	WasTag = E.Tag;
	E.Tag = ProjectTag;
	E.UseParticleProjectors = true;
	for (i = 0; i < E.Emitters.Length && i < 32; i++)
		if ((Which & (1 << i)) != 0 && !E.Emitters[i].AcceptsProjectors)
		{
			E.Emitters[i].AcceptsProjectors = true;
			Parts[Parts.Length] = E.Emitters[i];
		}
}

simulated function TakeOff()
{
	local int i;

	if (Who == None)
		return;
	SetCollision(false, false, false);
	Who.Tag = WasTag;
	for (i = 0; i < Parts.Length; i++)
		if (Parts[i] != None)
			Parts[i].AcceptsProjectors = false;
	Parts.Length = 0;
	Who = None;
}

simulated event RenderTexture(ScriptedTexture Tex)
{
	if (Draw[Step] != None)
		Tex.DrawTile(0, 0, Tex.USize, Tex.VSize, 0, 0, Tex.USize, Tex.VSize, Draw[Step], class'Canvas'.static.MakeColor(255, 255, 255, 255));
}

defaultproperties
{
     FOV=1
     MaxTraceDistance=32
     bProjectBSP=False
     bProjectTerrain=False
     bProjectStaticMesh=False
     bProjectActor=False
     bStatic=False
     bCollideActors=False
     bGameRelevant=True
}

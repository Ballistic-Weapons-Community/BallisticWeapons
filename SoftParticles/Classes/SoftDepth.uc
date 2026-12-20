//=============================================================================
// SoftDepth - soft particles in plain UnrealScript, for stock UT2004 and up.
//
// A smoke or fire sprite is flat, so where it goes into a floor or a wall you
// see a hard straight line. Here each pixel of it fades out as it gets close
// to what is behind it, and the line goes away.
//
// Script can't read the depth buffer. But it can take the view twice into a
// small picture, once in white fog and once in black, and the difference of
// the two is how far away everything is. A grey ramp laid along the view tells
// the same for the particle's own pixel. One less the other, times a gain, is
// how much of the pixel to show.
//
// An xEmitter takes any material for its skin, so those get it pixel by pixel.
// They wear a soft material while they need it and their own texture otherwise.
// An Emitter only takes a plain texture, so it gets a projector (SoftMask),
// which goes by one distance for the whole emitter.
//
// There is one of these on each player's machine, made by SoftDepth.Wake.
//=============================================================================
class SoftDepth extends Actor
	config(SoftParticles);

var() config bool	bOn;
var() config bool	bAll;			// soften every effect that can be, not only SoftEmitters
var() config bool	bDirect3D8;		// allow it on Direct3D 8, where nobody has tried it yet
var() config bool	bMap;			// the Emitters a map came with too. Lamp glows can get a lot weaker.
var() config float	FadeDistance;	// a pixel starts to fade this far in front of what is behind it, at most
var() config float	Reach;			// effects further off than this stay as they are
var() config float	Shrink;			// the depth picture is this many times smaller than the screen each way

// An effect texture and the soft material made for it
struct SoftLook
{
	var Texture			Plain;
	var bool			bCut;		// the texture's shape is in its alpha, so it is drawn from Sheet
	var ScriptedTexture	Sheet;
	var Material		SheetDraw, SheetSeen;
	var Combiner		Soft[4];	// one for each gain
};

var PlayerController		PC;
var SoftView				View;
var array<SoftLook>			Looks;
var array<xEmitter>			Near;		// what could be soft this frame,
var array<int>				NearLook;	// with its look,
var array<float>			NearFrom, NearTo;	// from how far off to how far off it reaches,
var array<float>			NearFade;	// and how long a fade suits it

const MaxMasks = 8;
var SoftMask				Masks[MaxMasks];
var name					MaskTags[MaxMasks];
var array<Emitter>			Big;		// the Emitters that get one this frame,
var array<float>			BigWorth;	// how much of the view each takes up,
var array<float>			BigAt, BigFade;	// how far off it is, how long a fade suits it,
var array<int>				BigParts;	// and which of its parts are soft, a bit for each
var array<Projector>		Fixed, Held;	// the map's own projectors, and all those kept off the emitters for a frame
var bool					bFixedFound;

var array<Object>			Made;
var ScriptedTexture			InWhite, InBlack, Depth;
var Material				WhiteSeen, BlackSeen, DepthSeen, DepthDraw, DepthShow, WhiteShow, BlackShow;
var TexMatrix				Where, Ramp;
var Matrix					ToDepth;	// what Where does, from a place in the world
var Combiner				Fade[4];	// how much of a pixel to show: the depth less the ramp, times 4, 8, 16 or 32
var int						W, H, ForX, ForY;
var float					ForShrink;

var Actor					CamActor;
var rotator					CamRot;
var int						CamFOV;
var float					FogFrom, FogTo;
var array<PhysicsVolume>	FogVolumes;
var bool					bVolumesFound;
var bool					bDeviceSought, bDevice;
var bool					bAnti;		// 3374's AntiDrv. Pictures have to be as tall as the screen there (it measures from the
										// bottom of the screen in them too), and views into one come out upside down.
var ScriptedTexture			KeyPic;		// (only there: see TakeView)
var FinalBlend				Key;
var float					SheetsDue;
var int						SoftCount;	// how many were soft in the last frame

const HideShow = 0x21400004;		// PlayerController.ShowFlags for emitters, coronas, projectors and the sky
const MaxRange = 2048.0;

// The one on this machine, made if it isn't there yet. None on a dedicated server and until there is a player.
static function SoftDepth Wake(Actor From)
{
	local SoftDepth D;
	local PlayerController P;

	if (From == None || From.Level.NetMode == NM_DedicatedServer)
		return None;
	P = From.Level.GetLocalPlayerController();
	if (P == None || P.Player == None || P.Player.InteractionMaster == None)
		return None;
	foreach From.DynamicActors(class'SoftDepth', D)
		return D;
	D = From.Spawn(class'SoftDepth', None);
	if (D != None)
	{
		D.View = SoftView(P.Player.InteractionMaster.AddInteraction("SoftParticles.SoftView", P.Player));
		if (D.View != None)
			D.View.Depth = D;
	}
	return D;
}

simulated event Destroyed()
{
	local xEmitter E;
	local int i;

	foreach DynamicActors(class'xEmitter', E)
	{
		i = WearsSoft(E);
		if (i >= 0)
			E.Skins[0] = PlainOf(i);
	}
	Done();
	for (i = 0; i < MaxMasks; i++)
		if (Masks[i] != None)
			Masks[i].Destroy();
	if (View != None)
	{
		View.Depth = None;
		if (View.Master != None)
			View.Master.RemoveInteraction(View);
	}
	View = None;
	Drop();
	Super.Destroyed();
}

// The stock OpenGL driver draws no pictures at all
simulated function bool DeviceOK()
{
	local string S;

	if (!bDeviceSought)
	{
		bDeviceSought = true;
		S = Caps(PC.ConsoleCommand("get ini:Engine.Engine.RenderDevice Class"));
		bAnti = InStr(S, "ANTIRENDERDEVICE") >= 0;
		bDevice = (bDirect3D8 && InStr(S, "D3DRENDERDEVICE") >= 0) || InStr(S, "D3D9RENDERDEVICE") >= 0
			|| InStr(S, "D3D11RENDERDEVICE") >= 0 || bAnti;
		if (!bDevice)
			Log("SoftParticles: needs Direct3D 9, 11 or AntiDrv, effects stay as they are on" @ S);
		else
		{
			// Some newer builds of the engine do this themselves. Their fog goes by the straight distance from the eye
			// and their Direct3D 11 adds haze to it. Distances come out too long in here then, and the hard edge stays.
			S = PC.ConsoleCommand("get ini:Engine.Engine.RenderDevice UseSoftParticles");
			if (S ~= "True" || S ~= "False")
			{
				bDevice = false;
				Log("SoftParticles: the game has its own (UseSoftParticles=" $ S $ "), so this stays off");
			}
		}
	}
	return bDevice;
}

simulated function Build(int ScreenX, int ScreenY)
{
	local Combiner M, G;
	local VertexColor Own;
	local int i;

	ForX = ScreenX;
	ForY = ScreenY;
	ForShrink = Shrink;
	W = Max(int(float(ScreenX) / FClamp(Shrink, 1.0, 8.0)), 16);
	H = Max(int(float(ScreenY) / FClamp(Shrink, 1.0, 8.0)), 16);
	if (bAnti)
	{
		W = ScreenX;
		H = ScreenY;
		KeyPic = class'SoftParts'.static.Sheet(Made, Level, None, 8, 8);
		Key = class'SoftParts'.static.Paint(Made, Level, KeyPic, true);
	}

	InWhite = class'SoftParts'.static.Sheet(Made, Level, self, W, H);
	InBlack = class'SoftParts'.static.Sheet(Made, Level, self, W, H);
	Depth = class'SoftParts'.static.Sheet(Made, Level, self, W, H);
	WhiteSeen = class'SoftParts'.static.Paint(Made, Level, InWhite, true);
	BlackSeen = class'SoftParts'.static.Paint(Made, Level, InBlack, true);
	DepthSeen = class'SoftParts'.static.Paint(Made, Level, Depth, true);
	DepthShow = class'SoftParts'.static.Paint(Made, Level, Depth);
	WhiteShow = class'SoftParts'.static.Paint(Made, Level, InWhite);
	BlackShow = class'SoftParts'.static.Paint(Made, Level, InBlack);
	M = class'SoftParts'.static.Mix(Made, Level, InBlack, InWhite, true);
	DepthDraw = class'SoftParts'.static.Paint(Made, Level, M);

	// how far off the world is here, less how far off the particle is
	Where = class'SoftParts'.static.Laid(Made, Level, Depth);
	Ramp = class'SoftParts'.static.Laid(Made, Level, Texture'SoftRamp');
	Own = VertexColor(Level.ObjectPool.AllocateObject(class'VertexColor'));
	Made[Made.Length] = Own;
	M = class'SoftParts'.static.Mix(Made, Level, Ramp, Where, true);
	M = class'SoftParts'.static.Mix(Made, Level, M, Texture'Engine.WhiteTexture');
	M.Modulate4X = true;
	for (i = 0; i < 4; i++)
	{
		G = M;
		if (i > 0)
		{
			G = class'SoftParts'.static.Mix(Made, Level, M, Texture'Engine.WhiteTexture');
			G.Modulate2X = (i == 1);
			G.Modulate4X = (i > 1);
		}
		if (i == 3)
		{
			G = class'SoftParts'.static.Mix(Made, Level, G, Texture'Engine.WhiteTexture');
			G.Modulate2X = true;
		}
		// This adds black, so it changes nothing. But the engine multiplies the particle's colour into the first
		// texture of a material, here the ramp, and only goes to doing it last when one of these is in there.
		Fade[i] = class'SoftParts'.static.Mix(Made, Level, Texture'Engine.BlackTexture', G);
		Fade[i].CombineOperation = CO_Add_With_Mask_Modulation;
		// (Additive goes by alpha too, which is the texture's times the particle's own)
		Fade[i].AlphaOperation = AO_Use_Mask;
		Fade[i].Mask = Own;
	}
}

simulated function Drop()
{
	local int i, j;

	// After a change of window size the engine has a list of materials to load again, and these can be on it
	for (i = Level.PrecacheMaterials.Length - 1; i >= 0; i--)
		if (Combiner(Level.PrecacheMaterials[i]) != None)
			for (j = 0; j < Made.Length; j++)
				if (Made[j] == Level.PrecacheMaterials[i])
				{
					Level.PrecacheMaterials.Remove(i, 1);
					break;
				}
	Looks.Length = 0;
	for (i = 0; i < MaxMasks; i++)
		if (Masks[i] != None)
		{
			Masks[i].Sheet = None;
			Masks[i].ProjTexture = None;
			Masks[i].Seen = None;
			Masks[i].Show = None;
			Masks[i].From = None;
			for (j = 0; j < 4; j++)
				Masks[i].Draw[j] = None;
		}
	KeyPic = None;
	Key = None;
	InWhite = None;
	InBlack = None;
	Depth = None;
	WhiteSeen = None;
	BlackSeen = None;
	DepthSeen = None;
	DepthDraw = None;
	DepthShow = None;
	WhiteShow = None;
	BlackShow = None;
	Where = None;
	Ramp = None;
	for (i = 0; i < 4; i++)
		Fade[i] = None;
	class'SoftParts'.static.FreeAll(Made, Level);
}

// Draws a picture right away. The next thing drawn needs it.
simulated function Make(Canvas C, ScriptedTexture T, Material Seen)
{
	T.Revision++;
	C.SetPos(0, 0);
	C.DrawTile(Seen, 1, 1, 0, 0, 1, 1);
	C.DrawActor(None, false, false);
}

// Which look's soft material an emitter wears, -1 for none
simulated function int WearsSoft(xEmitter E)
{
	local int i, j;

	if (E.Skins.Length == 0 || Combiner(E.Skins[0]) == None)
		return -1;
	for (i = 0; i < Looks.Length; i++)
		for (j = 0; j < 4; j++)
			if (Looks[i].Soft[j] == E.Skins[0])
				return i;
	return -1;
}

// What an emitter with that look wears when it isn't soft
simulated function Material PlainOf(int i)
{
	if (Looks[i].bCut)
		return Looks[i].Sheet;
	return Looks[i].Plain;
}

// The look for an emitter, made the first time its texture turns up. -1 if it can't be soft.
simulated function int LookOf(xEmitter E)
{
	local Texture T;
	local ScriptedTexture Sheet;
	local Combiner Cut;
	local bool bCut;
	local int i;

	// (a disc mostly lies flat on a wall, where all of it would fade)
	if (E.mParticleType != PT_Sprite && (E.mParticleType != PT_Disc || SoftEmitter(E) == None))
		return -1;
	// (the others blend by alpha, and nothing on these cards turns the depth, a colour, into alpha)
	if (E.Style != STY_Translucent && E.Style != STY_Additive && E.Style != STY_Subtractive)
		return -1;
	if (SoftEmitter(E) != None)
		bCut = SoftEmitter(E).bShapeInAlpha;
	else if (!bAll)
		return -1;
	if (bCut && ScriptedTexture(E.Skins[0]) != None)
	{
		for (i = 0; i < Looks.Length; i++)
			if (Looks[i].Sheet == E.Skins[0])
				return i;
		return -1;
	}
	T = Texture(E.Skins[0]);
	if (T == None)
		return -1;
	for (i = 0; i < Looks.Length; i++)
		if (Looks[i].Plain == T && Looks[i].bCut == bCut)
			return i;

	Looks.Length = i + 1;
	Looks[i].Plain = T;
	Looks[i].bCut = bCut;
	if (bCut)
	{
		// the texture over black, as solid as its alpha says
		if (bAnti)
			Sheet = class'SoftParts'.static.Sheet(Made, Level, self, Min(T.USize, 512), ForY);
		else
			Sheet = class'SoftParts'.static.Sheet(Made, Level, self, Min(T.USize, 512), Min(T.VSize, 512));
		Cut = class'SoftParts'.static.Mix(Made, Level, Texture'Engine.BlackTexture', T);
		Cut.CombineOperation = CO_AlphaBlend_With_Mask;
		Cut.AlphaOperation = AO_Use_Mask;
		Cut.Mask = T;
		Looks[i].Sheet = Sheet;
		Looks[i].SheetDraw = class'SoftParts'.static.Paint(Made, Level, Cut);
		Looks[i].SheetSeen = class'SoftParts'.static.Paint(Made, Level, Sheet, true);
		SheetsDue = 0.0;
	}
	return i;
}

// The soft material for a look at one of the four gains
simulated function Material SoftOf(int i, int Step)
{
	if (Looks[i].Soft[Step] == None)
	{
		Looks[i].Soft[Step] = class'SoftParts'.static.Mix(Made, Level, Fade[Step], PlainOf(i));
		Looks[i].Soft[Step].AlphaOperation = AO_Multiply;
	}
	return Looks[i].Soft[Step];
}

// How long a fade suits an emitter. A stock one gets less if its sprites are small. Many of them sit right on a wall,
// and a long fade would take them away altogether.
simulated function float FadeOf(xEmitter E)
{
	if (SoftEmitter(E) != None && SoftEmitter(E).FadeDistance > 0.0)
		return SoftEmitter(E).FadeDistance;
	if (SoftEmitter(E) != None)
		return FadeDistance;
	return FMin(0.25 * FMax(E.mSizeRange[0], E.mSizeRange[1]), FadeDistance);
}

// Which of the four gains comes closest to R
simulated function int StepOf(float R)
{
	if (R < 5.7)
		return 0;
	if (R < 11.3)
		return 1;
	if (R < 22.6)
		return 2;
	return 3;
}

// The Emitters in view that take up the most of it
simulated function FindEmitters(vector Eye, vector X, vector Y, vector Z, float SideTan, float UpTan)
{
	local Emitter E;
	local vector Mid;
	local float D, Wide, Worth;
	local int i, Pick;

	Big.Length = 0;
	BigWorth.Length = 0;
	if (!bOn || !bAll)
		return;
	foreach DynamicActors(class'Emitter', E)
	{
		// (a gun in hand is drawn with a view of its own, and so is what sits on it)
		if (E.bHidden || E.bOnlyOwnerSee || E.BoundingBox.IsValid == 0 || Weapon(E.Base) != None)
			continue;
		if (E.bNoDelete && !bMap)
			continue;
		// (somewhere behind a wall. A new one wasn't drawn yet.)
		if (E.LastRenderTime > 0.0 && Level.TimeSeconds - E.LastRenderTime > 0.5)
			continue;
		Mid = 0.5 * (E.BoundingBox.Min + E.BoundingBox.Max) - Eye;
		Wide = 0.5 * VSize(E.BoundingBox.Max - E.BoundingBox.Min);
		D = Mid dot X;
		if (D + Wide < 1.0 || D - Wide > Reach)
			continue;
		if (Abs(Mid dot Y) > (D + Wide) * SideTan + 1.5 * Wide || Abs(Mid dot Z) > (D + Wide) * UpTan + 1.5 * Wide)
			continue;
		Worth = Wide / FMax(D, 50.0);
		if (Worth < 0.04)
			continue;
		i = Big.Length;
		if (i == MaxMasks)
		{
			Pick = 0;
			for (i = 1; i < MaxMasks; i++)
				if (BigWorth[i] < BigWorth[Pick])
					Pick = i;
			if (Worth <= BigWorth[Pick])
				continue;
			i = Pick;
		}
		Big[i] = E;
		BigWorth[i] = Worth;
	}
	BigAt.Length = Big.Length;
	BigFade.Length = Big.Length;
	BigParts.Length = Big.Length;
	for (i = Big.Length - 1; i >= 0; i--)
		if (!Measure(Big[i], i, Eye, X))
			Leave(i);
	// The depth picture only has 255 steps. The biggest one gets enough of them, and the others have to be near it.
	Pick = 0;
	for (i = 1; i < Big.Length; i++)
		if (BigWorth[i] > BigWorth[Pick])
			Pick = i;
	// (Not worth two more views of the level if even that one is small. The glow of a weapon base is, from a few steps off.)
	if (Big.Length > 0 && BigWorth[Pick] < 0.12)
		Big.Length = 0;
	if (Big.Length > 0)
	{
		D = BigAt[Pick];
		Wide = 16.0 * BigFade[Pick];
		for (i = Big.Length - 1; i >= 0; i--)
			if (Abs(BigAt[i] - D) > Wide)
				Leave(i);
	}
}

simulated function Leave(int i)
{
	Big.Remove(i, 1);
	BigWorth.Remove(i, 1);
	BigAt.Remove(i, 1);
	BigFade.Remove(i, 1);
	BigParts.Remove(i, 1);
}

// How far off an emitter is and which parts of it go by that, False if none of them can be soft. The part with the
// biggest sprites decides, and the others join in if they are about as far off. One with sprites well in front of that
// (embers flying at you) stays hard, or those would be gone.
simulated function bool Measure(Emitter E, int At, vector Eye, vector X)
{
	local ParticleEmitter P;
	local array<float> First, Most, Sum, SumD, SumSq;
	local vector Spot;
	local float D, Size, AllSum, AllD, AllSq;
	local int i, j, n, Skip, Pick;

	Pick = -1;
	Most.Length = E.Emitters.Length;
	Sum.Length = Most.Length;
	for (i = 0; i < Most.Length && i < 32; i++)
	{
		P = E.Emitters[i];
		if (!class'SoftMask'.static.CanSoften(P))
			continue;
		First[i] = 1000000.0;
		SumD[i] = 0.0;
		SumSq[i] = 0.0;
		// (the list is longer than that, and what comes after is whatever was in memory)
		n = Min(P.ActiveParticles, P.Particles.Length);
		Skip = 1 + n / 24;
		for (j = 0; j < n; j += Skip)
		{
			if ((P.Particles[j].Flags & 1) == 0)
				continue;
			Spot = P.Particles[j].Location;
			if (P.CoordinateSystem == PTCS_Relative)
				Spot = E.Location + (Spot >> E.Rotation);
			D = (Spot - Eye) dot X;
			Size = Abs(P.Particles[j].Size.X);
			First[i] = FMin(First[i], D);
			Most[i] = FMax(Most[i], Size);
			Sum[i] += Size;
			SumD[i] += Size * D;
			SumSq[i] += Size * D * D;
		}
		if (Sum[i] > 0.0 && (Pick < 0 || Most[i] > Most[Pick]))
			Pick = i;
	}
	if (Pick < 0)
		return false;

	BigAt[At] = FMin(SumD[Pick] / Sum[Pick], First[Pick] + 0.6 * Most[Pick]);
	BigParts[At] = 0;
	for (i = 0; i < Most.Length && i < 32; i++)
		if (Sum[i] > 0.0 && First[i] > BigAt[At] - 0.6 * Most[i] - 1.0)
		{
			BigParts[At] = BigParts[At] | (1 << i);
			AllSum += Sum[i];
			AllD += SumD[i];
			AllSq += SumSq[i];
		}
	if (AllSum <= 0.0 || BigAt[At] < 1.0 || BigAt[At] > Reach)
		return false;
	// (The far sprites get a harder edge than the near ones. The more they are spread out, the longer the fade, which
	// evens that out some.)
	D = AllD / AllSum;
	BigFade[At] = FMin(FMin(0.25 * Most[Pick], FadeDistance) + 1.7 * Sqrt(FMax(AllSq / AllSum - D * D, 0.0)), 0.75 * Most[Pick]);
	return BigFade[At] > 0.1;
}

// One emitter's picture, and the emitter puts it on
simulated function Mask(Canvas C, int i, float Span)
{
	local SoftMask S;
	local Material M;
	local color Start;
	local int j;

	S = Masks[i];
	if (S == None)
	{
		S = Spawn(class'SoftMask', self, , Location, rot(0, 0, 0));
		if (S == None)
			return;
		S.ProjectTag = MaskTags[i];
		Masks[i] = S;
	}
	if (S.Sheet == None)
	{
		S.Sheet = class'SoftParts'.static.Sheet(Made, Level, S, W, H);
		S.Seen = class'SoftParts'.static.Paint(Made, Level, S.Sheet, true);
		S.Show = class'SoftParts'.static.Paint(Made, Level, S.Sheet);
		S.From = ConstantColor(Level.ObjectPool.AllocateObject(class'ConstantColor'));
		Made[Made.Length] = S.From;
	}
	S.Step = StepOf(Span / BigFade[i]);
	if (S.Draw[S.Step] == None)
	{
		M = class'SoftParts'.static.Mix(Made, Level, S.From, Depth, true);
		M = class'SoftParts'.static.Mix(Made, Level, M, Texture'Engine.WhiteTexture');
		Combiner(M).Modulate4X = true;
		if (S.Step > 0)
		{
			M = class'SoftParts'.static.Mix(Made, Level, M, Texture'Engine.WhiteTexture');
			Combiner(M).Modulate2X = (S.Step == 1);
			Combiner(M).Modulate4X = (S.Step > 1);
		}
		if (S.Step == 3)
		{
			M = class'SoftParts'.static.Mix(Made, Level, M, Texture'Engine.WhiteTexture');
			Combiner(M).Modulate2X = true;
		}
		S.Draw[S.Step] = class'SoftParts'.static.Paint(Made, Level, M);
	}
	j = Clamp(int(255.0 * (BigAt[i] - FogFrom) / (FogTo - FogFrom) + 0.5), 0, 255);
	Start.R = j;
	Start.G = j;
	Start.B = j;
	Start.A = 255;
	S.From.Color = Start;
	Make(C, S.Sheet, S.Seen);
	S.Wear(Big[i], BigParts[i]);
}

// Other projectors would find the emitters too now (shadows, a torch), so they wait for a frame
simulated function Hold()
{
	local Projector P;
	local int i;

	if (!bFixedFound)
	{
		bFixedFound = true;
		foreach AllActors(class'Projector', P)
			if (P.bStatic && P.bProjectParticles && P.ProjectTag == '')
				Fixed[Fixed.Length] = P;
	}
	foreach DynamicActors(class'Projector', P)
		if (P.bProjectParticles && P.ProjectTag == '')
			Held[Held.Length] = P;
	for (i = 0; i < Fixed.Length; i++)
		if (Fixed[i] != None)
			Held[Held.Length] = Fixed[i];
	for (i = 0; i < Held.Length; i++)
		Held[i].bProjectParticles = false;
}

// After each frame (SoftView)
simulated function Done()
{
	local int i;

	for (i = 0; i < MaxMasks; i++)
		if (Masks[i] != None)
			Masks[i].TakeOff();
	for (i = 0; i < Held.Length; i++)
		if (Held[i] != None)
			Held[i].bProjectParticles = true;
	Held.Length = 0;
}

// Before each frame (SoftView): who is in view, the depth behind them, and who is soft
simulated function Frame(Canvas C)
{
	local xEmitter E;
	local array<xEmitter> Shown;
	local vector Eye, X, Y, Z, Mid, Half;
	local float SideTan, UpTan, D, R, From, To, Span, Wide, Longest;
	local int i, L, Worn;

	Done();
	PC = Level.GetLocalPlayerController();
	if (PC == None || !DeviceOK())
		return;
	if (Made.Length == 0 || ForX != C.SizeX || ForY != C.SizeY || ForShrink != Shrink)
	{
		// (they go back to their own textures before the materials they wear are given away)
		foreach DynamicActors(class'xEmitter', E)
		{
			i = WearsSoft(E);
			if (i >= 0)
				E.Skins[0] = Looks[i].Plain;
			else if (SoftEmitter(E) != None && E.Skins.Length > 0 && ScriptedTexture(E.Skins[0]) != None)
				E.Skins[0] = SoftEmitter(E).Default.Skins[0];
		}
		Drop();
		Build(C.SizeX, C.SizeY);
	}

	PC.PlayerCalcView(CamActor, Eye, CamRot);
	if (CamActor == None)
		CamActor = PC;
	GetAxes(CamRot, X, Y, Z);
	CamFOV = Clamp(int(PC.FOVAngle + 0.999), 5, 170);
	SideTan = Tan(float(CamFOV) * Pi / 360.0);
	UpTan = SideTan * float(H) / float(W);

	Near.Length = 0;
	NearLook.Length = 0;
	NearFrom.Length = 0;
	NearTo.Length = 0;
	NearFade.Length = 0;
	From = Reach;
	foreach DynamicActors(class'xEmitter', E)
	{
		if (E.bHidden || E.Skins.Length == 0)
			continue;
		Shown[Shown.Length] = E;
		Worn = WearsSoft(E);
		if (Worn >= 0)
			L = Worn;
		else
			L = LookOf(E);
		if (L < 0)
			continue;
		// (its own texture, unless it is picked below)
		if (Worn >= 0 || Looks[L].bCut)
			E.Skins[0] = PlainOf(L);
		if (!bOn || E.mNumActivePcl == 0 || E.mBounds.IsValid == 0)
			continue;
		Mid = 0.5 * (E.mBounds.Min + E.mBounds.Max) - Eye;
		Half = 0.5 * (E.mBounds.Max - E.mBounds.Min);
		Wide = VSize(Half);
		D = Mid dot X;
		// The engine makes the box round the middles of the sprites and then adds the size of the biggest one all
		// round. A sprite faces the eye, so its size doesn't count for how far off it is.
		if (E.mParticleType == PT_Sprite)
		{
			R = E.mSizeRange[1] + FMax(E.mGrowthRate * E.mLifeRange[1], 0.0) - 2.0;
			Half.X = FMax(Half.X - R, 0.0);
			Half.Y = FMax(Half.Y - R, 0.0);
			Half.Z = FMax(Half.Z - R, 0.0);
		}
		R = Half.X * Abs(X.X) + Half.Y * Abs(X.Y) + Half.Z * Abs(X.Z);
		if (D + R < 1.0 || D - R > Reach || 2.0 * R > 0.9 * MaxRange)
			continue;
		if (Abs(Mid dot Y) > (D + Wide) * SideTan + 1.5 * Wide || Abs(Mid dot Z) > (D + Wide) * UpTan + 1.5 * Wide)
			continue;
		i = Near.Length;
		Near[i] = E;
		NearLook[i] = L;
		NearFrom[i] = FMax(D - R, 0.0);
		NearTo[i] = D + R;
		NearFade[i] = FadeOf(E);
		From = FMin(From, NearFrom[i]);
	}

	FindEmitters(Eye, X, Y, Z, SideTan, UpTan);
	for (i = 0; i < Big.Length; i++)
		From = FMin(From, BigAt[i]);

	if (SheetsDue <= Level.TimeSeconds)
	{
		// (made again now and then, as they are lost when the window changes)
		SheetsDue = Level.TimeSeconds + 1.0;
		for (i = 0; i < Looks.Length; i++)
			if (Looks[i].bCut)
				Make(C, Looks[i].Sheet, Looks[i].SheetSeen);
	}

	// The depth picture has 255 steps. They are spent on the stretch the effects are in, nearest first.
	SoftCount = 0;
	To = 0.0;
	for (i = 0; i < Near.Length; i++)
	{
		if (NearTo[i] > From + MaxRange)
			continue;
		SoftCount++;
		To = FMax(To, NearTo[i]);
		Longest = FMax(Longest, NearFade[i]);
	}
	for (i = 0; i < Big.Length; i++)
	{
		if (BigAt[i] > From + MaxRange)
			continue;
		SoftCount++;
		To = FMax(To, BigAt[i]);
		Longest = FMax(Longest, BigFade[i]);
	}
	if (SoftCount == 0)
		return;
	// (the stretch is the longest fade times one of the gains, so that one comes out exact)
	Span = To - From + Longest;
	R = 4.0 * Longest;
	while (R < Span && R < 32.0 * Longest)
		R *= 2.0;
	Span = FMax(Span, R);
	FogFrom = From;
	FogTo = From + Span;
	Lay(Eye, X, Y, Z, SideTan, UpTan);

	// (an actor takes its zone from where it is, and the zone's fog is what is borrowed)
	SetLocation(Eye);
	for (i = 0; i < Shown.Length; i++)
		Shown[i].bHidden = true;
	Make(C, InWhite, WhiteSeen);
	Make(C, InBlack, BlackSeen);
	for (i = 0; i < Shown.Length; i++)
		Shown[i].bHidden = false;
	Make(C, Depth, DepthSeen);
	CamActor = None;

	for (i = 0; i < Near.Length; i++)
	{
		if (NearTo[i] > From + MaxRange)
			continue;
		// the gain that gets closest to the fade it wants. One that would need far more stays hard.
		R = Span / FMax(NearFade[i], 0.1);
		if (R > 80.0)
			continue;
		Near[i].Skins[0] = SoftOf(NearLook[i], StepOf(R));
	}
	for (i = 0; i < Big.Length; i++)
		if (BigAt[i] <= From + MaxRange && Span / BigFade[i] <= 80.0)
			Mask(C, i, Span);
	if (Big.Length > 0)
		Hold();
}

// The matrices that take a place to its spot in the depth picture, and to its step on the ramp. Materials go by how far
// right, up and ahead of the eye it is. (3374's Direct3D 11 driver gets it wrong by world coordinates.) Projectors go
// by the world.
simulated function Lay(vector Eye, vector X, vector Y, vector Z, float SideTan, float UpTan)
{
	local vector U, V;
	local Matrix M;
	local Plane NoPlane;
	local float K;

	M.XPlane.X = 0.5 / SideTan;
	M.YPlane.Y = -0.5 / UpTan;
	M.ZPlane.X = 0.5 + 0.5 / float(W);
	M.ZPlane.Y = 0.5 + 0.5 / float(H);
	M.ZPlane.Z = 1.0;
	M.WPlane.W = 1.0;
	Where.Matrix = M;

	U = Y * (0.5 / SideTan) + X * (0.5 + 0.5 / float(W));
	V = Z * (-0.5 / UpTan) + X * (0.5 + 0.5 / float(H));
	M.XPlane.X = U.X;
	M.XPlane.Y = V.X;
	M.XPlane.Z = X.X;
	M.YPlane.X = U.Y;
	M.YPlane.Y = V.Y;
	M.YPlane.Z = X.Y;
	M.ZPlane.X = U.Z;
	M.ZPlane.Y = V.Z;
	M.ZPlane.Z = X.Z;
	M.WPlane.X = -(Eye dot U);
	M.WPlane.Y = -(Eye dot V);
	M.WPlane.Z = -(Eye dot X);
	ToDepth = M;

	// (from the middle of the ramp's first texel to the middle of its last)
	K = 255.0 / 256.0 / (FogTo - FogFrom);
	M.XPlane = NoPlane;
	M.YPlane = NoPlane;
	M.ZPlane = NoPlane;
	M.WPlane = NoPlane;
	M.ZPlane.X = K;
	M.WPlane.X = 0.5 / 256.0 - FogFrom * K;
	M.WPlane.Y = 0.5;
	M.WPlane.Z = 1.0;
	M.WPlane.W = 1.0;
	Ramp.Matrix = M;
}

simulated event RenderTexture(ScriptedTexture Tex)
{
	local color C;
	local int i;

	C.A = 255;
	if (Tex == InBlack)
	{
		TakeView(Tex, C);
		return;
	}
	C.R = 255;
	C.G = 255;
	C.B = 255;
	if (Tex == InWhite)
		TakeView(Tex, C);
	else if (Tex == Depth && bAnti)
		Tex.DrawTile(0, 0, W, H, 0, H, W, -H, DepthDraw, C);
	else if (Tex == Depth)
		Tex.DrawTile(0, 0, W, H, 0, 0, W, H, DepthDraw, C);
	else
	{
		for (i = 0; i < Looks.Length; i++)
			if (Looks[i].Sheet == Tex)
				Tex.DrawTile(0, 0, Tex.USize, Tex.VSize, 0, 0, Looks[i].Plain.USize, Looks[i].Plain.VSize, Looks[i].SheetDraw, C);
	}
}

// The view in fog of one colour, from FogFrom (none) to FogTo (solid). The fog is the one of the zone the eye is in,
// and everything is put back after. The engine skips everything past the fog's end, which keeps this cheap.
simulated function TakeView(ScriptedTexture Tex, color Fog)
{
	local ZoneInfo Zo;
	local PhysicsVolume P;
	local array<byte> VolumeWas;
	local bool bWasFog, bWasClear;
	local float WasStart, WasEnd, WasBlend, WasSince, WasReach;
	local color WasColor;
	local int WasMap, WasZone, WasShown, i;

	Zo = Region.Zone;
	if (Zo == None || PC == None || CamActor == None)
		return;
	if (!bVolumesFound)
	{
		bVolumesFound = true;
		foreach AllActors(class'PhysicsVolume', P)
			if (P.bDistanceFog)
				FogVolumes[FogVolumes.Length] = P;
	}
	for (i = 0; i < FogVolumes.Length; i++)
	{
		VolumeWas[i] = 0;
		if (FogVolumes[i] != None && FogVolumes[i].bDistanceFog)
		{
			VolumeWas[i] = 1;
			FogVolumes[i].bDistanceFog = false;
		}
	}

	WasZone = PC.LastZone;
	WasSince = PC.TimeSinceLastFogChange;
	WasReach = PC.CurrentDistanceFogEnd;
	PC.CurrentDistanceFogEnd = 0.0;
	bWasFog = Zo.bDistanceFog;
	bWasClear = Zo.bClearToFogColor;
	WasStart = Zo.DistanceFogStart;
	WasEnd = Zo.DistanceFogEnd;
	WasBlend = Zo.DistanceFogBlendTime;
	WasColor = Zo.DistanceFogColor;
	Zo.bDistanceFog = true;
	Zo.bClearToFogColor = true;
	Zo.DistanceFogStart = FogFrom;
	Zo.DistanceFogEnd = FogTo;
	Zo.DistanceFogBlendTime = 0.0;
	Zo.DistanceFogColor = Fog;
	// (No sky, it only has to count as far away. On 3374's Direct3D 11 nothing shows up in front of one.)
	WasShown = PC.ShowFlags & HideShow;
	PC.ShowFlags = PC.ShowFlags & ~HideShow;
	WasMap = PC.RendMap;
	PC.RendMap = 6;		// plain textures, no lighting

	if (bAnti)
	{
		// Nothing checks what is in front in a picture there, until another picture was drawn in the middle of it
		KeyPic.Revision++;
		Tex.DrawTile(0, 0, 1, 1, 0, 0, 1, 1, Key, Fog);
	}
	Tex.DrawPortal(0, 0, W, H, CamActor, Location, CamRot, CamFOV, true);

	PC.RendMap = WasMap;
	PC.ShowFlags = PC.ShowFlags | WasShown;
	Zo.bDistanceFog = bWasFog;
	Zo.bClearToFogColor = bWasClear;
	Zo.DistanceFogStart = WasStart;
	Zo.DistanceFogEnd = WasEnd;
	Zo.DistanceFogBlendTime = WasBlend;
	Zo.DistanceFogColor = WasColor;
	PC.LastZone = WasZone;
	PC.TimeSinceLastFogChange = WasSince;
	PC.CurrentDistanceFogEnd = WasReach;
	for (i = 0; i < FogVolumes.Length; i++)
		if (VolumeWas[i] == 1)
			FogVolumes[i].bDistanceFog = true;
}

defaultproperties
{
     MaskTags(0)=SoftMask0
     MaskTags(1)=SoftMask1
     MaskTags(2)=SoftMask2
     MaskTags(3)=SoftMask3
     MaskTags(4)=SoftMask4
     MaskTags(5)=SoftMask5
     MaskTags(6)=SoftMask6
     MaskTags(7)=SoftMask7
     bOn=True
     bAll=True
     FadeDistance=48.000000
     Reach=3000.000000
     Shrink=2.000000
     DrawType=DT_None
     bHidden=True
     RemoteRole=ROLE_None
     bGameRelevant=True
     bCollideActors=False
     bCollideWorld=False
     bBlockActors=False
     bBlockPlayers=False
}

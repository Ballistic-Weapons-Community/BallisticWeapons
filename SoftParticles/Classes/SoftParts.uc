//=============================================================================
// SoftParts - the textures of the package, and the few materials that soft
// particles are put together from. All of them come from the level's object
// pool and go back there (FreeAll).
//=============================================================================
class SoftParts extends Object;

#exec TEXTURE IMPORT NAME=SoftRamp FILE=Textures\SoftRamp.tga MIPS=OFF UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP
#exec TEXTURE IMPORT NAME=SoftPuff FILE=Textures\SoftPuff.tga MIPS=ON
#exec TEXTURE IMPORT NAME=SoftBall FILE=Textures\SoftBall.tga MIPS=ON UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP

// A picture that Client draws (its RenderTexture is called)
static function ScriptedTexture Sheet(out array<Object> Made, LevelInfo L, Actor Client, int W, int H)
{
	local ScriptedTexture T;

	T = ScriptedTexture(L.ObjectPool.AllocateObject(class'ScriptedTexture'));
	T.SetSize(W, H);
	T.Client = Client;
	T.UClampMode = TC_Clamp;
	T.VClampMode = TC_Clamp;
	Made[Made.Length] = T;
	return T;
}

// A times B, or B less A when bLess. B has to be a plain picture or the engine won't draw it.
static function Combiner Mix(out array<Object> Made, LevelInfo L, Material A, Material B, optional bool bLess)
{
	local Combiner M;

	M = Combiner(L.ObjectPool.AllocateObject(class'Combiner'));
	M.Material1 = A;
	M.Material2 = B;
	M.Mask = None;
	M.InvertMask = false;
	M.Modulate2X = false;
	M.Modulate4X = false;
	M.CombineOperation = CO_Multiply;
	if (bLess)
		M.CombineOperation = CO_Subtract;
	M.AlphaOperation = AO_Use_Alpha_From_Material2;
	Made[Made.Length] = M;
	return M;
}

// M drawn flat over whatever is there. With bUnseen it changes nothing on screen, but the engine still has to make
// the picture that M is.
static function FinalBlend Paint(out array<Object> Made, LevelInfo L, Material M, optional bool bUnseen)
{
	local FinalBlend B;

	B = FinalBlend(L.ObjectPool.AllocateObject(class'FinalBlend'));
	B.Material = M;
	B.FrameBufferBlending = FB_Overwrite;
	if (bUnseen)
		B.FrameBufferBlending = FB_Invisible;
	B.ZWrite = false;
	B.ZTest = false;
	B.AlphaTest = false;
	B.TwoSided = true;
	Made[Made.Length] = B;
	return B;
}

// A picture laid on things by where they are from the eye. The caller fills in the matrix, X and Y over Z.
static function TexMatrix Laid(out array<Object> Made, LevelInfo L, Material M)
{
	local TexMatrix T;

	T = TexMatrix(L.ObjectPool.AllocateObject(class'TexMatrix'));
	T.Material = M;
	T.TexCoordSource = TCS_CameraCoords;
	T.TexCoordCount = TCN_3DCoords;
	T.TexCoordProjected = true;
	Made[Made.Length] = T;
	return T;
}

// Puts everything back in the pool the way it came out, for the next one who takes it
static function FreeAll(out array<Object> Made, LevelInfo L)
{
	local Matrix Unit;
	local int i;

	Unit.XPlane.X = 1.0;
	Unit.YPlane.Y = 1.0;
	Unit.ZPlane.Z = 1.0;
	Unit.WPlane.W = 1.0;
	for (i = 0; i < Made.Length; i++)
	{
		if (Combiner(Made[i]) != None)
		{
			Combiner(Made[i]).Material1 = None;
			Combiner(Made[i]).Material2 = None;
			Combiner(Made[i]).Mask = None;
			Combiner(Made[i]).Modulate2X = false;
			Combiner(Made[i]).Modulate4X = false;
			Combiner(Made[i]).CombineOperation = CO_Multiply;
			Combiner(Made[i]).AlphaOperation = AO_Use_Mask;
		}
		else if (FinalBlend(Made[i]) != None)
		{
			FinalBlend(Made[i]).Material = None;
			FinalBlend(Made[i]).FrameBufferBlending = FB_Overwrite;
			FinalBlend(Made[i]).ZTest = true;
			FinalBlend(Made[i]).ZWrite = true;
			FinalBlend(Made[i]).TwoSided = false;
		}
		else if (TexMatrix(Made[i]) != None)
		{
			TexMatrix(Made[i]).Material = None;
			TexMatrix(Made[i]).TexCoordProjected = false;
			TexMatrix(Made[i]).TexCoordSource = TCS_NoChange;
			TexMatrix(Made[i]).TexCoordCount = TCN_2DCoords;
			TexMatrix(Made[i]).Matrix = Unit;
		}
		else if (ScriptedTexture(Made[i]) != None)
		{
			ScriptedTexture(Made[i]).Client = None;
			ScriptedTexture(Made[i]).UClampMode = TC_Wrap;
			ScriptedTexture(Made[i]).VClampMode = TC_Wrap;
		}
		L.ObjectPool.FreeObject(Made[i]);
	}
	Made.Length = 0;
}

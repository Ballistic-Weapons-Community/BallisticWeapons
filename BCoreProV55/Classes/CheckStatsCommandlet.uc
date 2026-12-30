//=============================================================================
// CheckStatsCommandlet.
//
// Puts the stats of one-file guns through all four game modes and names every
// mode line that has a typo or a value the engine didn't take.
//
//	UCC BCoreProV55.CheckStatsCommandlet BallisticProV55.M50Stats [more classes]
//
// Tools/CompileCheck.ps1 runs it on every BallisticGunStats class it finds.
//=============================================================================
class CheckStatsCommandlet extends Commandlet;

event int Main(string Parms)
{
	local array<string> Names;
	local class<BallisticGunStats> Stats;
	local int i, Mode, NumGuns;

	class'StatBlock'.default.bChecking = true;
	Split(Parms, " ", Names);

	for (i = 0; i < Names.Length; i++)
	{
		if (Names[i] == "" || Left(Names[i], 1) == "-" || InStr(Names[i], "=") != -1)
			continue;

		Stats = class<BallisticGunStats>(DynamicLoadObject(Names[i], class'Class'));
		if (Stats == None)
		{
			class'StatBlock'.default.NumBad++;
			Log("BAD STAT:" @ Names[i] @ "didn't load");
			continue;
		}

		NumGuns++;
		for (Mode = 3; Mode >= 0; Mode--)
		{
			Stats.static.UseMode(Mode);
			if (Stats.default.Layouts.Length == 0)
			{
				class'StatBlock'.default.NumBad++;
				Log("BAD STAT:" @ Names[i] @ "has no layout in" @ class'BallisticGameStyles'.static.Get(EGameStyle(Mode)).default.StyleName);
			}
		}
	}

	Log("CHECKED STATS:" @ NumGuns @ "guns," @ class'StatBlock'.default.NumBad @ "bad");
	return Min(class'StatBlock'.default.NumBad, 1);
}

// Reads a stat back after a line set it. The engine takes any text and turns what it can't read into 0 or None
static final function CheckValue(StatBlock Block, string Item, string Stat, string Value)
{
	if (!Same(Value, Block.GetPropertyText(Stat)))
		Block.Bad(Item, "came out as" @ Block.GetPropertyText(Stat));
}

static final function bool Same(string Wanted, string Got)
{
	local array<string> W, G;
	local int i, j;
	local string Member;

	if (Left(Wanted, 1) == "(")
	{
		Cut(Wanted, W);
		Cut(Got, G);

		for (i = 0; i < W.Length; i++)
		{
			// a list: compare one by one. The empty first point of a curve is all zeros
			if (Left(W[i], 1) == "(" || W[i] == "" || !HasMember(W[i]))
			{
				if (W.Length != G.Length || (W[i] != "" && !Same(W[i], G[i])))
					return false;
				continue;
			}

			Member = Left(W[i], InStr(W[i], "=") + 1);
			for (j = 0; j < G.Length; j++)
				if (Left(G[j], Len(Member)) ~= Member)
					break;
			if (j == G.Length || !Same(Mid(W[i], Len(Member)), Mid(G[j], Len(Member))))
				return false;
		}
		return true;
	}

	if (IsNumber(Got) && IsNumber(Wanted))
		return Abs(float(Wanted) - float(Got)) <= 0.00001 * FMax(1.0, Abs(float(Wanted)));

	if (Got ~= "True" || Got ~= "False")
		return Wanted ~= Got || Wanted == string(int(Got ~= "True"));

	return Wanted ~= Got;
}

static final function bool HasMember(string S)
{
	local int i;

	i = InStr(S, "=");
	return i > 0 && InStr(Left(S, i), "'") == -1;
}

static final function bool IsNumber(string S)
{
	local int i;

	if (Left(S, 1) == "-")
		S = Mid(S, 1);
	if (Right(S, 1) ~= "f")
		S = Left(S, Len(S) - 1);
	if (S == "" || S == ".")
		return false;

	for (i = 0; i < Len(S); i++)
		if (InStr("0123456789.", Mid(S, i, 1)) == -1)
			return false;
	return true;
}

// Cuts "(A=1,B=(X=1,Y=2))" into A=1 and B=(X=1,Y=2)
static final function Cut(string S, out array<string> Parts)
{
	local array<string> Pieces;
	local string Item;
	local bool bOpen;
	local int i;

	Split(Mid(S, 1, Len(S) - 2), ",", Pieces);

	for (i = 0; i < Pieces.Length; i++)
	{
		if (bOpen)
			Item $= "," $ Pieces[i];
		else
			Item = Pieces[i];

		bOpen = class'StatBlock'.static.Count(Item, "(") != class'StatBlock'.static.Count(Item, ")")
			|| class'StatBlock'.static.Count(Item, Chr(34)) % 2 != 0;
		if (!bOpen)
			Parts[Parts.Length] = Item;
	}
}

defaultproperties
{
	LogToStdout=True
	ShowErrorCount=False
}

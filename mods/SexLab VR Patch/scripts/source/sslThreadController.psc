scriptname sslThreadController extends sslThreadModel
{ Animation Thread Controller: Runs manipulation logic of thread based on information from model. Access only through functions; NEVER create a property directly to this. }

; TODO: SetFirstAnimation() - allow custom defined starter anims instead of random
; TODO: ctrl+shift+u - 180 degree rotation

import PapyrusUtil

; Animation
float SkillTime

; SFX
float BaseDelay
float SFXDelay
float SFXTimer

; Processing
bool TimedStage
float StageTimer
int StageCount

; Adjustment hotkeys
sslActorAlias AdjustAlias
sslActorAlias PlayerAlias

int AdjustPos
bool Adjusted
bool hkReady
bool SLSOpaused

int AdjustingOffsets
bool WasAutoAdvance
bool bGesturesActive

float MoveX
float MoveY
float MoveZ

float OldX
float OldY
float OldZ

float[] MoveBy
float[] MoveOff
float[] MoveCent

; ------------------------------------------------------- ;
; --- Thread Starter                                  --- ;
; ------------------------------------------------------- ;


bool Prepared
state Prepare
	function FireAction()
		Prepared = false
		SLSOpaused = false
		AdjustingOffsets = 0

		MoveX = 0.0
		MoveY = 0.0
		MoveZ = 0.0
		MoveBy = New Float[6]
		MoveOff = New Float[4]
		MoveCent = New Float[6]
		HookAnimationPrepare()

		; Ensure center is set
		if !CenterRef
			CenterOnObject(Positions[0], false)
		endIf
		if CenterAlias.GetReference() != CenterRef
			CenterAlias.TryToClear()
			CenterAlias.ForceRefTo(CenterRef)
		endIf
		; Set important vars needed for actor prep
		UpdateAdjustKey()
		if StartingAnimation && Animations.Find(StartingAnimation) != -1
			SetAnimation(Animations.Find(StartingAnimation))
		else
			SetAnimation()
			StartingAnimation = none
		endIf
		Log(AdjustKey, "Adjustment Profile")
		; Begin actor prep
		SyncEvent(kPrepareActor, 30.0)
	endFunction

	function PrepareDone()
		RegisterForSingleUpdate(0.1)
	endFunction

	function StartupDone()
		RegisterForSingleUpdate(0.1)
	endFunction

	event OnUpdate()
		if !Prepared
			Prepared = true
			; Reset loc, incase actor type center has moved during prep
			;/ if CenterRef && CenterRef.Is3DLoaded() && SexLabUtil.IsActor(CenterRef) && Positions.Find(CenterRef as Actor) != -1
				CenterLocation[0] = CenterRef.GetPositionX()
				CenterLocation[1] = CenterRef.GetPositionY()
				; CenterLocation[2] = CenterRef.GetPositionZ()
				CenterLocation[3] = CenterRef.GetAngleX()
				CenterLocation[4] = CenterRef.GetAngleY()
				CenterLocation[5] = CenterRef.GetAngleZ()
			endIf /;
			; Set starting adjusted actor
			AdjustPos   = (ActorCount > 1) as int
			AdjustAlias = PositionAlias(AdjustPos)
			if HasPlayer
				PlayerAlias = ActorAlias(PlayerRef)
			else
				PlayerAlias = none
			endIf
			; Get localized config options
			BaseDelay = Config.SFXDelay
			; Send starter events
			SendThreadEvent("AnimationStart")
			if LeadIn
				SendThreadEvent("LeadInStart")
			endIf
			; Start time trackers
			RealTime[0] = Utility.GetCurrentRealTime()
			SkillTime = RealTime[0]
			StartedAt = RealTime[0]
			; Start actor loops
			SyncEvent(kStartup, 10.0)
		else
			; Start animating
			Action("Advancing")
		endIf
	endEvent

	function PlayStageAnimations()
	endFunction
	function ResetPositions()
	endFunction
	function RecordSkills()
	endFunction
	function SetBonuses()
	endFunction
endState

; ------------------------------------------------------- ;
; --- Animation Loop                                  --- ;
; ------------------------------------------------------- ;

state Advancing
	function FireAction()
		; Log("Stage: "+Stage, "Advancing")
		if Stage < 1
			Stage = 1
		elseIf Stage > StageCount
			if LeadIn
				EndLeadIn()
			else
				EndAnimation()
			endIf
			return
		endIf
		SyncEvent(kSyncActor, 10.0)
	endFunction
	function SyncDone()
		RegisterForSingleUpdate(0.1)
	endFunction
	event OnUpdate()
		HookStageStart()
		Action("Animating")
		SendThreadEvent("StageStart")
	endEvent
endState

state Animating

	function FireAction()
		UnregisterForUpdate()
		; Prepare loop
		RealTime[0] = Utility.GetCurrentRealTime()
		SoundFX  = Animation.GetSoundFX(Stage)
		SFXDelay = ClampFloat(BaseDelay - ((Stage * 0.3) * ((Stage != 1) as int)), 0.5, 30.0)
		ResolveTimers()
		PlayStageAnimations()
		; Send events
		if !LeadIn && Stage >= StageCount && !DisableOrgasms\
		&& (!Config.HasSLSO || !Config.SeparateOrgasms || JsonUtil.GetIntValue("/SLSO/Config", "sl_default_always_orgasm") == 1 || (!HasPlayer && JsonUtil.GetIntValue("/SLSO/Config", "sl_npcscene_always_orgasm") == 1))
			SendThreadEvent("OrgasmStart")
			TriggerOrgasm()
		endIf
		; Begin loop
		RegisterForSingleUpdate(0.5)
	endFunction

	event OnUpdate()
		; Debug.Trace("(thread update)")
		; Update timer share
		if AdjustingOffsets > 0
			AdjustOffsets(AdjustingOffsets)
			return
		endIf
		RealTime[0] = Utility.GetCurrentRealTime()
		; Pause further updates if in menu
		if HasPlayer && Utility.IsInMenuMode()
			float SaveTime = RealTime[0]
			while Utility.IsInMenuMode()
				Utility.WaitMenuMode(1.5)
			endWhile
			RealTime[0] = Utility.GetCurrentRealTime()
			StageTimer = StageTimer + RealTime[0] - SaveTime
		endIf
		; Advance stage on timer
		if (AutoAdvance || TimedStage) && StageTimer < RealTime[0]
			GoToStage((Stage + 1))
			return
		endIf
		; Play SFX
		if SoundFX && SFXTimer < RealTime[0]
			SoundFX.Play(CenterRef)
			SFXTimer = RealTime[0] + SFXDelay
		endIf
		; Loop
		RegisterForSingleUpdate(0.5)
	endEvent

	function EndAction()
		HookStageEnd()
		if !LeadIn && Stage > StageCount && !DisableOrgasms\
		&& (!Config.HasSLSO || !Config.SeparateOrgasms || JsonUtil.GetIntValue("/SLSO/Config", "sl_default_always_orgasm") == 1 || (!HasPlayer && JsonUtil.GetIntValue("/SLSO/Config", "sl_npcscene_always_orgasm") == 1))
			SendThreadEvent("OrgasmEnd")
		else
			SendThreadEvent("StageEnd")
		endIf
	endFunction

	function GoToStage(int ToStage)
		if ToStage != Stage
			UnregisterForUpdate()
			Stage = ToStage
			Action("Advancing")
		endIf
	endFunction

	; ------------------------------------------------------- ;
	; --- Hotkey functions                                --- ;
	; ------------------------------------------------------- ;

	function AdvanceStage(bool backwards = false)
		if !backwards
			GoToStage((Stage + 1))
		elseIf backwards && Stage > 1
			GoToStage((Stage - 1))
		endIf
	endFunction

	function ChangeAnimation(bool backwards = false, bool ordered = false, int gostage = 0)
		if Animations.Length < 2
			return ; Nothing to change
		endIf
		UnregisterForUpdate()
		
		int current = Animations.Find(Animation)
		int r = current
		if !Config.AdjustStagePressed() || ordered
			; Forward/Backward
			r = sslUtility.IndexTravel(current, Animations.Length, backwards)
			while r != current && !Animations[r].Enabled
				r = sslUtility.IndexTravel(r, Animations.Length, backwards)
			endWhile
		else
			; Random
			r = Utility.RandomInt(0, (Animations.Length - 1))
			; Try to get something other than the current animation
			if r == current || !Animations[r].Enabled
				int tries = 10
				while r == current && tries > 0
					tries -= 1
					r = Utility.RandomInt(0, (Animations.Length - 1))
					if !Animations[r].Enabled
						r = current
					endIf
				endWhile
			endIf
			int n = Animations.Length
			; if we found new one, skip the next part
			if r!= current
				n = -1
			endIf
			; if we failed with 10 random tries, loop through all animations on the list and pick random enabled
			int total = 0
			while n > 0
				n -= 1
				if n != current && Animations[n].Enabled
					total += 1
					if Utility.RandomInt(1, total) == 1
						r = n
					endIf
				endIf
			endWhile
		endIf
		if r != current
			SetAnimation(r)
			if gostage > 0
				Stage = gostage
			endIf
			SendThreadEvent("AnimationChange")
		endIf
		RegisterForSingleUpdate(0.2)
	endFunction

	function ChangePositions(bool backwards = false)
		if ActorCount < 2 || HasCreature
			return ; Solo/Creature Animation, nobody to swap with
		endIf
		UnregisterforUpdate()
		; GoToState("")
		; Find position to swap to
		int NewPos = sslUtility.IndexTravel(AdjustPos, ActorCount, backwards)
		Actor AdjustActor = Positions[AdjustPos]
		Actor MovedActor  = Positions[NewPos]
		if MovedActor == AdjustActor
			RegisterForSingleUpdate(0.2)
			return
		endIf
		; Shuffle actor positions
		Positions[AdjustPos] = MovedActor
		Positions[NewPos] = AdjustActor
		; New adjustment profile
		; UpdateActorKey()
		UpdateAdjustKey()
		; Sync new positions
		AdjustPos = NewPos
		; GoToState("Animating")
		ResetPositions()
		SendThreadEvent("PositionChange")
		RegisterForSingleUpdate(1.0)
	endFunction

	function AdjustForward(bool backwards = false, bool AdjustStage = false, float Amount = 0.50)
		UnregisterforUpdate()
		Amount = SignFloat(backwards, 0.50)
		Adjusted = true
		PlayHotkeyFX(0, backwards)
		Animation.AdjustForward(AdjustKey, AdjustPos, Stage, Amount, AdjustStage)
		int k = Config.AdjustForward
		while Input.IsKeyPressed(k)
			PlayHotkeyFX(0, backwards)
			Animation.AdjustForward(AdjustKey, AdjustPos, Stage, Amount, Config.AdjustStagePressed())
			AdjustAlias.RefreshLoc()
		endWhile
		RegisterForSingleUpdate(0.1)
	endFunction

	function AdjustSideways(bool backwards = false, bool AdjustStage = false, float Amount = 0.50)
		UnregisterforUpdate()
		Amount = SignFloat(backwards, 0.50)
		Adjusted = true
		PlayHotkeyFX(0, backwards)
		Animation.AdjustSideways(AdjustKey, AdjustPos, Stage, Amount, AdjustStage)
		AdjustAlias.RefreshLoc()
		int k = Config.AdjustSideways
		while Input.IsKeyPressed(k)
			PlayHotkeyFX(0, backwards)
			Animation.AdjustSideways(AdjustKey, AdjustPos, Stage, Amount, Config.AdjustStagePressed())
			AdjustAlias.RefreshLoc()
		endWhile
		RegisterForSingleUpdate(0.1)
	endFunction

	function AdjustUpward(bool backwards = false, bool AdjustStage = false, float Amount = 0.50)
		Amount = SignFloat(backwards, Amount)
		UnregisterforUpdate()
		Adjusted = true
		PlayHotkeyFX(2, backwards)
		Animation.AdjustUpward(AdjustKey, AdjustPos, Stage, Amount, AdjustStage)
		AdjustAlias.RefreshLoc()
		int k = Config.AdjustUpward
		while Input.IsKeyPressed(k)
			PlayHotkeyFX(2, backwards)
			Animation.AdjustUpward(AdjustKey, AdjustPos, Stage, Amount, Config.AdjustStagePressed())
			AdjustAlias.RefreshLoc()
		endWhile
		RegisterForSingleUpdate(0.1)
	endFunction

	function Adjust3D(bool AdjustStage = false, float AmountX, float AmountY, float AmountZ)
		UnregisterforUpdate()
		Animation.AdjustForward(AdjustKey, AdjustPos, Stage, AmountX, AdjustStage)
		Animation.AdjustSideways(AdjustKey, AdjustPos, Stage, AmountY, AdjustStage)
		Animation.AdjustUpward(AdjustKey, AdjustPos, Stage, AmountZ, AdjustStage)
		AdjustAlias.RefreshLoc()
		RegisterForSingleUpdate(1.0)
	endFunction

	function RotateScene(bool backwards = false)
		UnregisterForUpdate()
		float Amount = SignFloat(backwards, 15.0)
		PlayHotkeyFX(1, !backwards)
		CenterLocation[5] = CenterLocation[5] + Amount
		if CenterLocation[5] >= 360.0
			CenterLocation[5] = CenterLocation[5] - 360.0
		elseIf CenterLocation[5] < 0.0
			CenterLocation[5] = CenterLocation[5] + 360.0
		endIf
		ActorAlias[0].RefreshLoc()
		ActorAlias[1].RefreshLoc()
		ActorAlias[2].RefreshLoc()
		ActorAlias[3].RefreshLoc()
		ActorAlias[4].RefreshLoc()
		int k = Config.RotateScene
		while Input.IsKeyPressed(k)
			PlayHotkeyFX(1, !backwards)
			CenterLocation[5] = CenterLocation[5] + Amount
			if CenterLocation[5] >= 360.0
				CenterLocation[5] = CenterLocation[5] - 360.0
			elseIf CenterLocation[5] < 0.0
				CenterLocation[5] = CenterLocation[5] + 360.0
			endIf
			ActorAlias[0].RefreshLoc()
			ActorAlias[1].RefreshLoc()
			ActorAlias[2].RefreshLoc()
			ActorAlias[3].RefreshLoc()
			ActorAlias[4].RefreshLoc()
		endWhile
		RegisterForSingleUpdate(0.2)
	endFunction

	function AdjustSchlong(bool backwards = false)
		int Amount  = SignInt(backwards, 1)
		int Schlong = Animation.GetSchlong(AdjustKey, AdjustPos, Stage) + Amount
		if Math.Abs(Schlong) <= 9
			Adjusted = true
			Animation.AdjustSchlong(AdjustKey, AdjustPos, Stage, Amount)
			AdjustAlias.GetPositionInfo()
			Debug.SendAnimationEvent(Positions[AdjustPos], "SOSBend"+Schlong)
			PlayHotkeyFX(2, !backwards)
		endIf
	endFunction

	function AdjustChange(bool backwards = false)
		UnregisterForUpdate()
		if ActorCount > 1
			AdjustPos = sslUtility.IndexTravel(Positions.Find(AdjustAlias.ActorRef), ActorCount, backwards)
			AdjustAlias = ActorAlias(Positions[AdjustPos])
			Actor AdjustActor = AdjustAlias.ActorRef
			Config.SelectedSpell.Cast(AdjustActor, AdjustActor)
			PlayHotkeyFX(0, !backwards)
			string msg = "Adjusting Position For: "+AdjustActor.GetLeveledActorBase().GetName()
			Debug.Notification(msg)
			SexLabUtil.PrintConsole(msg)
		endIf
		RegisterForSingleUpdate(0.2)
	endFunction

	function RestoreOffsets()
		UnregisterForUpdate()
		Animation.RestoreOffsets(AdjustKey)
		RealignActors()
		RegisterForSingleUpdate(0.2)
	endFunction

	function CenterOnObject(ObjectReference CenterOn, bool resync = true)
		parent.CenterOnObject(CenterOn, resync)
		if resync
			RealignActors()
			SendThreadEvent("ActorsRelocated")
		endIf
	endFunction

	function CenterOnCoords(float LocX = 0.0, float LocY = 0.0, float LocZ = 0.0, float RotX = 0.0, float RotY = 0.0, float RotZ = 0.0, bool resync = true)
		parent.CenterOnCoords(LocX, LocY, LocZ, RotX, RotY, RotZ, resync)
		if resync
			RealignActors()
			SendThreadEvent("ActorsRelocated")
		endIf
	endFunction

	function MoveScene()
		; Stop animation loop
		UnregisterForUpdate()
	; Enable Controls
		sslActorAlias Slot = ActorAlias(PlayerRef)
		Slot.UnlockActor()
		Slot.StopAnimating(true)
		PlayerRef.StopTranslation()
	; Debug.SendAnimationEvent(PlayerRef, "IdleForceDefaultState")
	; Lock hotkeys and wait 7 seconds
		Debug.Notification("Player movement unlocked - repositioning scene in 7 seconds...")
		Utility.Wait(10.0)
		; Disable Controls
		Slot.LockActor()
	; Give player time to settle incase airborne
		Utility.Wait(1.0)
	; Recenter on coords to avoid stager + resync animations
		if !CenterOnBed(true, 300.0)
			CenterOnObject(PlayerRef, true)
		endIf
		; Return to animation loop
		ResetPositions()
	endFunction

	event OnKeyDown(int KeyCode)
		; StateCheck()
;TODO - add jump hook here? Also controller support.
		if hkReady && !Utility.IsInMenuMode() ; || UI.IsMenuOpen("Console") || UI.IsMenuOpen("Loading Menu")
			hkReady = false
			int i = Hotkeys.Find(KeyCode)
			; Advance Stage
			if i == kAdvanceAnimation
				AdvanceStage(Config.BackwardsPressed())

			; Change Animation
			elseIf i == kChangeAnimation
				ChangeAnimation(Config.BackwardsPressed())

			; Forward / Backward adjustments
			elseIf i == kAdjustForward
				AdjustForward(Config.BackwardsPressed(), Config.AdjustStagePressed())

			; Up / Down adjustments
			elseIf i == kAdjustUpward
				AdjustUpward(Config.BackwardsPressed(), Config.AdjustStagePressed())

			; Left / Right adjustments
			elseIf i == kAdjustSideways
				AdjustSideways(Config.BackwardsPressed(), Config.AdjustStagePressed())

			; Rotate Scene
			elseIf i == kRotateScene
				RotateScene(Config.BackwardsPressed())

			; Adjust schlong bend
			elseIf i == kAdjustSchlong
				AdjustSchlong(Config.BackwardsPressed())

			; Change Adjusted Actor
			elseIf i == kAdjustChange
				AdjustChange(Config.BackwardsPressed())

			; RePosition Actors
			elseIf i == kRealignActors
				ResetPositions()

			; Change Positions
			elseIf i == kChangePositions
				ChangePositions(Config.BackwardsPressed())

			; Restore animation offsets
			elseIf i == kRestoreOffsets
				RestoreOffsets()

			; Move Scene
			elseIf i == kMoveScene
				MoveScene()

			; EndAnimation
			elseIf i == kEndAnimation
				if Config.BackwardsPressed()
					; End all threads
					Config.ThreadSlots.StopAll()
				else
					; End only current thread
					EndAnimation(true)
				endIf

			endIf
			hkReady = true
		endIf
	endEvent

	function MoveActors()
		Utility.Wait(0.1)
		ActorAlias[0].RefreshLoc()
		ActorAlias[1].RefreshLoc()
		ActorAlias[2].RefreshLoc()
		ActorAlias[3].RefreshLoc()
		ActorAlias[4].RefreshLoc()
		Utility.Wait(0.1)
	endFunction

	function RealignActors()
		UnregisterForUpdate()
		ActorAlias[0].SyncAll(true)
		ActorAlias[1].SyncAll(true)
		ActorAlias[2].SyncAll(true)
		ActorAlias[3].SyncAll(true)
		ActorAlias[4].SyncAll(true)
		Utility.Wait(0.1)
		RegisterForSingleUpdate(0.5)
	endFunction

	function TriggerOrgasm()
		UnregisterForUpdate()
		if SoundFX && CenterRef && CenterRef.Is3DLoaded()
			SoundFX.Play(CenterRef)
		endIf
		QuickEvent("Orgasm")
		RegisterForSingleUpdate(0.5)
	endFunction

	function ResetPositions()
		UnregisterForUpdate()
		GoToState("Refresh")
		SyncEvent(kRefreshActor, 10.0)
	endFunction
endState

state Refresh
	function RefreshDone()
		RegisterForSingleUpdate(0.5)
	endFunction
	function ResetPositions()
		RegisterForSingleUpdate(0.5)
	endFunction
	event OnUpdate()
		GoToState("Animating")
		FireAction()
	endEvent
endState

; ------------------------------------------------------- ;
; --- Context Sensitive Info                          --- ;
; ------------------------------------------------------- ;

function SetAnimation(int aid = -1)
	; Randomize if -1
	if aid < 0 || aid >= Animations.Length
		aid = Utility.RandomInt(0, (Animations.Length - 1))
	endIf
	; Set active animation
	Animation = Animations[aid]
	; Inform player of animation being played now
	if HasPlayer
		string msg = "Playing Animation: " + Animation.Name
		SexLabUtil.PrintConsole(msg)
		if DebugMode
			Debug.Notification(msg)
		endIf
	endIf
	; Update animation info
	RecordSkills()
	string[] Tags = Animation.GetRawTags()
	; IsType = [1] IsVaginal, [2] IsAnal, [3] IsOral, [4] IsLoving, [5] IsDirty
	IsType[1]  = Females > 0 && (Tags.Find("Vaginal") != -1 || Tags.Find("Pussy") != -1)
	IsType[2]  = Tags.Find("Anal")   != -1 || (Females == 0 && Tags.Find("Vaginal") != -1)
	IsType[3]  = Tags.Find("Oral")   != -1
	IsType[4]  = Tags.Find("Loving") != -1
	IsType[5]  = Tags.Find("Dirty")  != -1
	StageCount = Animation.StageCount
	SoundFX    = Animation.GetSoundFX(Stage)
	SetBonuses()
	; Check for out of range stage
	if Stage >= StageCount
		GoToStage((StageCount - 1))
	else
		TimedStage = Animation.HasTimer(Stage)
		if Stage == 1
			ResetPositions()
		else
			ActorAlias[0].SyncAll(true)
			ActorAlias[1].SyncAll(true)
			ActorAlias[2].SyncAll(true)
			ActorAlias[3].SyncAll(true)
			ActorAlias[4].SyncAll(true)
			Utility.WaitMenuMode(0.2)
			PlayStageAnimations()
		endIf
	endIf
endFunction

float function GetTimer()
	; Custom acyclic stage timer
	if TimedStage
		return Animation.GetTimer(Stage)
	endIf
	; Default stage timers
	int last = ( Timers.Length - 1 )
	if Stage < last
		return Timers[(Stage - 1)]
	elseIf Stage >= StageCount
		return Timers[last]
	endIf
	return Timers[(last - 1)]
endFunction

function ResolveTimers()
	parent.ResolveTimers()
	TimedStage = Animation.HasTimer(Stage)
	if TimedStage
		Log("Stage has timer: "+Animation.GetTimer(Stage))
	endIf
endFunction

float function GetAnimationRunTime()
	return Animation.GetTimersRunTime(Timers)
endFunction

function UpdateTimer(float AddSeconds = 0.0)
	TimedStage = true
	StageTimer += AddSeconds
endFunction

function EndLeadIn()
	if LeadIn
		UnregisterForUpdate()
		; Swap to non lead in animations
		Stage  = 1
		LeadIn = false
		SetAnimation()
		; Add runtime to foreplay skill xp
		SkillXP[0] = SkillXP[0] + (TotalTime / 10.0)
		; Restrip with new strip options
		QuickEvent("Strip")
		; Start primary animations at stage 1
		SendThreadEvent("LeadInEnd")
		Action("Advancing")
	endIf
endFunction

function EndAnimation(bool Quickly = false)
	UnregisterForUpdate()
	Stage   = StageCount
	FastEnd = Quickly
	Utility.WaitMenuMode(0.5)
	GoToState("Ending")
endFunction

state Ending
	event OnBeginState()
		UnregisterForUpdate()
		DisableHotkeys()
		HookAnimationEnding()
		SendThreadEvent("AnimationEnding")
		RecordSkills()
		Config.DisableThreadControl(self)
		SyncEvent(kResetActor, 30.0)
	endEvent
	event OnUpdate()
		ResetDone()
	endEvent
	function ResetDone()
		UnregisterforUpdate()
		HookAnimationEnd()
		SendThreadEvent("AnimationEnd")
		if Adjusted
			Log("Auto saving adjustments...")
			sslSystemConfig.SaveAdjustmentProfile()
		endIf
		GoToState("Frozen")
	endFunction
	; Don't allow to be called twice
	function EndAnimation(bool Quickly = false)
	endFunction
endState

state Frozen
	; Hold before full reset so hook events can finish
	event OnBeginState()
		RegisterForSingleUpdate(10.0)
	endEvent
	event OnEndState()
		Log("Returning to thread pool...")
	endEvent
	event OnUpdate()
		Initialize()
	endEvent
	function EndAnimation(bool Quickly = false)
	endFunction
endState

; ------------------------------------------------------- ;
; --- System Use Only                                 --- ;
; ------------------------------------------------------- ;

function SetPaused(bool paused)
	SLSOpaused = paused
endFunction

bool function IsPaused()
	return SLSOpaused
endFunction

function SetAutoAdvance(bool enabled = true, bool restart = false)
	AutoAdvance = enabled
	if AutoAdvance
		StageTimer = 0.0
		if restart
			RealTime[0] = Utility.GetCurrentRealTime()
			StageTimer = RealTime[0] + GetTimer()
		endIf
		UnregisterForUpdate()
		RegisterForSingleUpdate(0.5)
	endIf
endFunction

function RecordSkills()
	float TimeNow = RealTime[0]
	float xp = ((TimeNow - SkillTime) / 8.0)
	
	if xp >= 0.5
		if IsType[1]
			SkillXP[1] = SkillXP[1] + xp
		endIf
		if IsType[2]
			SkillXP[2] = SkillXP[2] + xp
		endIf
		if IsType[3]
			SkillXP[3] = SkillXP[3] + xp
		endIf
		if IsType[4]
			SkillXP[4] = SkillXP[4] + xp
		endIf
		if IsType[5]
			SkillXP[5] = SkillXP[5] + xp
		endIf
	endIf
	SkillTime = TimeNow
endfunction

function SetBonuses()
	SkillBonus[0] = SkillXP[0]
	if IsType[1]
		SkillBonus[1] = SkillXP[1]
	endIf
	if IsType[2]
		SkillBonus[2] = SkillXP[2]
	endIf
	if IsType[3]
		SkillBonus[3] = SkillXP[3]
	endIf
	if IsType[4]
		SkillBonus[4] = SkillXP[4]
	endIf
	if IsType[5]
		SkillBonus[5] = SkillXP[5]
	endIf
endFunction

function EnableHotkeys(bool forced = false)
	if HasPlayer || forced
		RegisterGestures(true)
		; Prepare bound keys
		Hotkeys = new int[13]
		Hotkeys[kAdvanceAnimation] = Config.AdvanceAnimation
		Hotkeys[kChangeAnimation]  = Config.ChangeAnimation
		Hotkeys[kChangePositions]  = Config.ChangePositions
		Hotkeys[kAdjustChange]     = Config.AdjustChange
		Hotkeys[kAdjustForward]    = Config.AdjustForward
		Hotkeys[kAdjustSideways]   = Config.AdjustSideways
		Hotkeys[kAdjustUpward]     = Config.AdjustUpward
		Hotkeys[kRealignActors]    = Config.RealignActors
		Hotkeys[kRestoreOffsets]   = Config.RestoreOffsets
		Hotkeys[kMoveScene]        = Config.MoveScene
		Hotkeys[kRotateScene]      = Config.RotateScene
		Hotkeys[kEndAnimation]     = Config.EndAnimation
		Hotkeys[kAdjustSchlong]    = Config.AdjustSchlong
		int i
		while i < Hotkeys.Length
			RegisterForKey(Hotkeys[i])
			i += 1
		endwhile
		; Prepare soundfx
		HotkeyUp   = Config.HotkeyUp
		HotkeyDown = Config.HotkeyDown
		; Ready
		hkReady = true
	endIf
endFunction

function DisableHotkeys()
	RegisterGestures(false)
	UnregisterForAllKeys()
	hkReady = false
endFunction

function Initialize()
	Config.DisableThreadControl(self)
	DisableHotkeys()
	SFXTimer    = 0.0
	SkillTime   = 0.0
	TimedStage  = false
	Adjusted    = false
	AdjustPos   = 0
	AdjustAlias = ActorAlias[0]
	bGesturesActive = false
	parent.Initialize()
endFunction

int function GetAdjustPos()
	return AdjustPos
endFunction

function PlayStageAnimations()
	if Stage <= StageCount
		if HasPlayer
			RegisterGestures(true)
		endIf
		Animation.GetAnimEvents(AnimEvents, Stage)
		QuickEvent("Animate")
		StageTimer = RealTime[0] + GetTimer()
	endIf
endFunction

; ------------------------------------------------------- ;
; --- Thread Events - SYSTEM USE ONLY                 --- ;
; ------------------------------------------------------- ;

function HapticPulse(bool onLeftHand=false, int frames=10, int microsec=800)
	float s = Config.VrUseGestures
	if s < 2.0
		return
	endIf
	frames = frames - 1 + s as int * 2
	microsec = (microsec * (0.75 + s * 0.125)) as int 
	VRIK.VrikHapticPulse(onLeftHand=onLeftHand, frames=frames, microsec=microsec)
endFunction

function RegisterGesture(int gesture, String name)
	VRIK.VrikSetProfileAction(gesture, "SLVR"+name)
	RegisterForModEvent("SLVR"+name, "VRHandleGesture")
endFunction

function RegisterGestures(bool register = true)
	if Config.VrUseGestures < 1.0
		return
	endIf
	if register
		VRIK.VrikSetGesture("enableGestureHaptics", 0)
		VRIK.VrikBeginGestureProfile()
		RegisterGesture(1,  "endAdjust") ; left tap
		RegisterGesture(2,  "adjustSchlong") ; left up
		RegisterGesture(4,  "adjustPosition") ; left left
		RegisterGesture(5,  "adjustPositionAll") ; left right
		RegisterGesture(10, "adjustReset") ; left left-right
		RegisterGesture(14, "resetOffsets") ; right tap

		RegisterGesture(19,  "1st3rdToggle") ; right back
		RegisterGesture(20,  "autoadvance") ; right forward
		RegisterGesture(25,  "rotateScene") ;  ; right back-forward
		RegisterGesture(26,  "disableAnimation") ; right forward-back
		if !(IsVictim(PlayerRef) && Config.DisablePlayer)
			RegisterGesture(15,  "endAnimation") ; right up
			RegisterGesture(16,  "switchPositions") ; right down
			RegisterGesture(17,  "previousStage") ; right left
			RegisterGesture(18,  "nextStage") ; right right
			RegisterGesture(22,  "moveScene") ; right down-up
			RegisterGesture(23,  "previousAnimation") ; right left-right
			RegisterGesture(24,  "nextAnimation") ; right right-left
		endIf
		if HasPlayer
			RegisterGesture(21,  "collision") ; right up-down
			if Config.HasSLSO
				VRIK.VrikSetProfileAction(27,  "SLSOownDown") ; left2 tap
				VRIK.VrikSetProfileAction(40,  "SLSOownUp") ; right2 tap
				VRIK.VrikSetProfileAction(41,  "SLSOpartnerUp") ; right2 up
				VRIK.VrikSetProfileAction(42,  "SLSOpartnerDown") ; right2 down
				VRIK.VrikSetProfileAction(43,  "SLSOprevious") ; right2 left
				VRIK.VrikSetProfileAction(44,  "SLSOnext") ; right2 right
				VRIK.VrikSetProfileAction(45,  "SLSOpause") ; right2 back
				VRIK.VrikSetProfileAction(46,  "SLSOcont") ; right2 forward
			endIf
		endIf
	else
		; Gesture Controls
		VRIK.VrikEndGestureProfile()
		UnregisterForModEvent("SLVRendAdjust")
		UnregisterForModEvent("SLVRresetOffsets")
		UnregisterForModEvent("SLVRadjustSchlong")
		UnregisterForModEvent("SLVRadjustPosition")
		UnregisterForModEvent("SLVRadjustPositionAll")
		UnregisterForModEvent("SLVRadjustReset")

		UnregisterForModEvent("SLVR1st3rdToggle")
		UnregisterForModEvent("SLVRautoadvance")
		UnregisterForModEvent("SLVRcollision")
		UnregisterForModEvent("SLVRrotateScene")
		UnregisterForModEvent("SLVRdisableAnimation")

		UnregisterForModEvent("SLVRendAnimation")
		UnregisterForModEvent("SLVRswitchPositions")
		UnregisterForModEvent("SLVRpreviousStage")
		UnregisterForModEvent("SLVRnextStage")
		UnregisterForModEvent("SLVRmoveScene")
		UnregisterForModEvent("SLVRpreviousAnimation")
		UnregisterForModEvent("SLVRnextAnimation")
	endIf
endFunction

bool function AdjustingOffsets()
	return AdjustingOffsets != 0
endFunction

function AdjustOffsets(int mode)
	; Left up - schlong for one stage
	; Left left - actor one stage
	; Left right - actor all stages
	; Left tap - end adjust
	; Right tap - reset offsets for this animation
	; Left trigger - adjust
	; Right trigger - change actor
	;
	if mode < 0
		MoveX = VRIK.VrikGetHandX(true)
		MoveY = VRIK.VrikGetHandY(true)
		MoveZ = VRIK.VrikGetHandZ(true)
		OldX = MoveX
		OldY = MoveY
		OldZ = MoveZ
		AdjustingOffsets = -mode
		RegisterForSingleUpdate(0.3)
		return
	endIf
	if VRIK.VrikIsTriggerPressed(false)
		HapticPulse(true, 2, 3000)
		AdjustChange()
		RegisterForSingleUpdate(0.3)
		return
	endIf
	if !VRIK.VrikIsTriggerPressed(true)
		OldX = VRIK.VrikGetHandX(true)
		OldY = VRIK.VrikGetHandY(true)
		OldZ = VRIK.VrikGetHandZ(true)
		RegisterForSingleUpdate(0.2)
		return
	endIf
	if mode == 1
		MoveZ = VRIK.VrikGetHandZ(true)
		float s = Math.Abs(OldZ - MoveZ)
		if s > 3
			HapticPulse(true, 2, 3000)
			AdjustSchlong(OldZ > MoveZ)
			if s > 9
				RegisterForSingleUpdate(0.3)
				return
			endIf
			if s > 6
				RegisterForSingleUpdate(0.5)
				return
			endIf
			RegisterForSingleUpdate(0.7)
			return			
		EndIf
		RegisterForSingleUpdate(0.3)
		return
	endIf
	float cX = VRIK.VrikGetHandX(true)
	float cY = VRIK.VrikGetHandY(true)
	float cZ = VRIK.VrikGetHandZ(true)

	MoveX = cX - OldX
	MoveY = cY - OldY
	MoveZ = cZ - OldZ
	
	OldX = cX
	OldY = cY
	OldZ = cZ

	MoveCent[5] = 360.0 - CenterLocation[5]
	
	MoveOff[1] = MoveX
	MoveOff[0] = MoveY

	sslActorAlias.OffsetCoords(MoveBy, MoveCent, MoveOff)
	
	MoveX = MoveBy[1]
	MoveY = MoveBy[0]

	Adjust3D((mode == 2), MoveX / 2, MoveY / 2, MoveZ / 2)
	HapticPulse(true, 2, 800)

	RegisterForSingleUpdate(0.01)
endFunction

bool gesture
function VRHandleGesture(String Name, String Foobar, float Presses, Form Sender)
	if gesture
		HapticPulse(true, 5, 800)
		Utility.wait(0.2)
		HapticPulse(false, 5, 800)
		Utility.wait(0.2)
		HapticPulse(false, 5, 800)
		Utility.wait(0.2)
		HapticPulse(true, 5, 800)
		gesture=false ; just hold back once in case we got stuck - should be enough
		return
	endIf
	gesture = true
	if Name == "SLVRopenMenu"
	;
	elseIf Name == "SLVRcollision"
		if PlayerAlias && PlayerAlias.is3rdPerson()
			HapticPulse(true, 3, 2000)
			HapticPulse(false, 3, 2000)
			Config.NoCollision = !Config.NoCollision
			utility.SetIniBool("bDisablePlayerCollision:Havok",Config.NoCollision)
		endIf
	elseIf Name == "SLVRadjustReset"
			HapticPulse(false, 2, 2800)
			HapticPulse(true, 2, 2800)
			Utility.wait(0.2)
			HapticPulse(false, 2, 2800)
			HapticPulse(true, 2, 2800)
			Utility.wait(0.2)
			HapticPulse(false, 2, 2800)
			HapticPulse(true, 2, 2800)
			RestoreOffsets()
	elseIf Name == "SLVRendAdjust"
		if AdjustingOffsets
			UnregisterForUpdate()
			HapticPulse(true, 2, 2800)
			Utility.wait(0.2)
			HapticPulse(false, 2, 2800)
			Utility.wait(0.2)
			HapticPulse(true, 2, 2800)
			AdjustingOffsets = 0
			if WasAutoAdvance
				SetAutoAdvance(true, true)
			endIf
			RegisterForSingleUpdate(0.2)
		endIf
	elseIf Name == "SLVRresetOffsets"
		if AdjustingOffsets
			HapticPulse(false, 2, 2800)
			Utility.wait(0.2)
			HapticPulse(false, 2, 2800)
			Utility.wait(0.2)
			HapticPulse(true, 2, 2800)
			RestoreOffsets()
		endIf
	elseIf Name == "SLVRadjustSchlong"
		if AdjustingOffsets != 0
			return
		endIf
		UnregisterForUpdate()
		if autoadvance
			WasAutoAdvance = true
			SetAutoAdvance(false, false)
		else
			WasAutoAdvance = false
		endIf
		HapticPulse(true, 2, 2800)
		Utility.wait(0.2)
		HapticPulse(true, 2, 2800)
		AdjustOffsets(-1)
	elseIf Name == "SLVRadjustPosition"
		if AdjustingOffsets != 0
			return
		endIf
		UnregisterForUpdate()
		if autoadvance
			WasAutoAdvance = true
			SetAutoAdvance(false, false)
		else
			WasAutoAdvance = false
		endIf
		HapticPulse(true, 2, 2800)
		AdjustOffsets(-2)
	elseIf Name == "SLVRadjustPositionAll"
		if AdjustingOffsets != 0
			return
		endIf
		UnregisterForUpdate()
		if autoadvance
			WasAutoAdvance = true
			SetAutoAdvance(false, false)
		else
			WasAutoAdvance = false
		endIf
		HapticPulse(true, 2, 2800)
		HapticPulse(false, 2, 2800)
		AdjustOffsets(-3)
	elseIf Name == "SLVRendAnimation"
		HapticPulse(true, 5, 800)
		HapticPulse(false, 5, 800)
		Utility.wait(0.5)
		HapticPulse(true, 15, 1200)
		HapticPulse(false, 15, 1200)
		Utility.wait(0.5)
		EndAnimation(true)
	elseIf Name == "SLVRswitchPositions"
		HapticPulse(false, 5, 1200)
		Utility.wait(0.4)
		HapticPulse(true, 5, 1200)
		Utility.wait(0.4)
		HapticPulse(true, 5, 1200)
		Utility.wait(0.4)
		HapticPulse(false, 5, 1200)
		ChangePositions()
	elseIf Name == "SLVRpreviousStage"
		HapticPulse(false, 3, 800)
		Utility.wait(0.3)
		HapticPulse(true, 3, 800)
		AdvanceStage(true)
	elseIf Name == "SLVRnextStage"
		HapticPulse(true, 3, 800)
		Utility.wait(0.3)
		HapticPulse(false, 3, 800)
		AdvanceStage()
	elseIf Name == "SLVRrotateScene"
		HapticPulse(true, 3, 800)
		Utility.wait(0.3)
		HapticPulse(false, 3, 800)
		Utility.wait(0.3)
		HapticPulse(false, 3, 800)
		Utility.wait(0.3)
		HapticPulse(true, 3, 800)
		RotateScene()
	elseIf Name == "SLVRautoadvance"
		if autoadvance
			SetAutoAdvance(false)
			HapticPulse(false, 5, 800)
			Utility.wait(0.3)
			HapticPulse(true, 5, 800)
			Utility.wait(0.6)
			HapticPulse(false, 5, 800)
			Utility.wait(0.3)
			HapticPulse(true, 5, 800)
		else
			SetAutoAdvance(true, (IsVictim(PlayerRef) && Config.DisablePlayer))
			HapticPulse(true, 5, 800)
			Utility.wait(0.3)
			HapticPulse(false, 5, 800)
			Utility.wait(0.6)
			HapticPulse(true, 5, 800)
			Utility.wait(0.3)
			HapticPulse(false, 5, 800)
		endIF
	elseIf Name == "SLVRmoveScene"
		HapticPulse(true, 10, 800)
		HapticPulse(false, 10, 800)
		MoveScene()
	elseIf Name == "SLVRpreviousAnimation"
		HapticPulse(false, 3, 800)
		Utility.wait(0.3)
		HapticPulse(false, 3, 800)
		Utility.wait(0.3)
		HapticPulse(true, 3, 800)
		Utility.wait(0.3)
		HapticPulse(true, 3, 800)
		ChangeAnimation(backwards=true, ordered=true, gostage=1)
	elseIf Name == "SLVRnextAnimation"
		HapticPulse(true, 3, 800)
		Utility.wait(0.3)
		HapticPulse(true, 3, 800)
		Utility.wait(0.3)
		HapticPulse(false, 3, 800)
		Utility.wait(0.3)
		HapticPulse(false, 3, 800)
		ChangeAnimation(backwards=false, ordered=true, gostage=1)
	elseIf Name == "SLVR1st3rdToggle"
		HapticPulse(true, 6, 800)
		if PlayerAlias
			PlayerAlias.Switch3rdPerson()
		else
			Config.DisableThreadControl(self)
		endIf
	elseIf Name == "SLVRdisableAnimation"
		bool enabled = Animation.Enabled
		if enabled
			HapticPulse(true, 5, 1500)
			HapticPulse(false, 5, 1500)
			Utility.wait(0.8)
			HapticPulse(true, 5, 1500)
			HapticPulse(false, 5, 1500)
			Utility.wait(0.8)
			HapticPulse(true, 5, 1500)
			HapticPulse(false, 5, 1500)
			Animation.Enabled = false
		else
			HapticPulse(true, 10, 1500)
			HapticPulse(false, 10, 1500)
			Utility.wait(0.7)
			HapticPulse(true, 5, 800)
			HapticPulse(false, 5, 800)
			Animation.Enabled = true
		endIf
	endIf
	gesture = false
endFunction

; ------------------------------------------------------- ;
; --- State Restricted                                --- ;
; ------------------------------------------------------- ;

auto state Unlocked
	function EndAnimation(bool Quickly = false)
	endFunction
endState

; State Animating
function AdvanceStage(bool backwards = false)
endFunction
function ChangeAnimation(bool backwards = false, bool ordered = false, int gostage = 0)
endFunction
function ChangePositions(bool backwards = false)
endFunction
function AdjustForward(bool backwards = false, bool AdjustStage = false, float Amount = 0.50)
endFunction
function AdjustSideways(bool backwards = false, bool AdjustStage = false, float Amount = 0.50)
endFunction
function AdjustUpward(bool backwards = false, bool AdjustStage = false, float Amount = 0.50)
endFunction
function Adjust3D(bool AdjustStage = false, float AmountX, float AmountY, float AmountZ)
endFunction
function RotateScene(bool backwards = false)
endFunction
function AdjustSchlong(bool backwards = false)
endFunction
function AdjustChange(bool backwards = false)
endFunction
function RestoreOffsets()
endFunction
function MoveScene()
endFunction
function RealignActors()
endFunction
function MoveActors()
endFunction
function GoToStage(int ToStage)
endFunction
function ResetPositions()
endFunction
function TriggerOrgasm()
endFunction

int[] Hotkeys
int property kAdvanceAnimation = 0  autoreadonly hidden
int property kChangeAnimation  = 1  autoreadonly hidden
int property kChangePositions  = 2  autoreadonly hidden
int property kAdjustChange     = 3  autoreadonly hidden
int property kAdjustForward    = 4  autoreadonly hidden
int property kAdjustSideways   = 5  autoreadonly hidden
int property kAdjustUpward     = 6  autoreadonly hidden
int property kRealignActors    = 7  autoreadonly hidden
int property kRestoreOffsets   = 8  autoreadonly hidden
int property kMoveScene        = 9  autoreadonly hidden
int property kRotateScene      = 10 autoreadonly hidden
int property kEndAnimation     = 11 autoreadonly hidden
int property kAdjustSchlong    = 12 autoreadonly hidden

Sound[] HotkeyDown
Sound[] HotkeyUp
function PlayHotkeyFX(int i, bool backwards)
	if backwards
		HotkeyDown[i].Play(Positions[AdjustPos])
	else
		HotkeyUp[i].Play(Positions[AdjustPos])
	endIf
endFunction

event OnKeyDown(int keyCode)
	; StateCheck()
endEvent

;/ function StateCheck()
	Log("THREAD STATE: "+GetState())
	if ActorCount == 1
		ActorAlias[0].Log("State: "+ActorAlias[0].GetState())
	elseIf ActorCount == 2
		ActorAlias[0].Log("State: "+ActorAlias[0].GetState())
		ActorAlias[1].Log("State: "+ActorAlias[1].GetState())
	elseIf ActorCount == 3
		ActorAlias[0].Log("State: "+ActorAlias[0].GetState())
		ActorAlias[1].Log("State: "+ActorAlias[1].GetState())
		ActorAlias[2].Log("State: "+ActorAlias[2].GetState())
	elseIf ActorCount == 4
		ActorAlias[0].Log("State: "+ActorAlias[0].GetState())
		ActorAlias[1].Log("State: "+ActorAlias[1].GetState())
		ActorAlias[2].Log("State: "+ActorAlias[2].GetState())
		ActorAlias[3].Log("State: "+ActorAlias[3].GetState())
	elseIf ActorCount == 5
		ActorAlias[0].Log("State: "+ActorAlias[0].GetState())
		ActorAlias[1].Log("State: "+ActorAlias[1].GetState())
		ActorAlias[2].Log("State: "+ActorAlias[2].GetState())
		ActorAlias[3].Log("State: "+ActorAlias[3].GetState())
		ActorAlias[4].Log("State: "+ActorAlias[4].GetState())
	endIf
endFunction /;
'From Cuis7.9 [latest update: #8409] on 30 November 2026 at 2:14:09 pm'!
'Description I supply simple text entry fields.'!
!provides: 'UI-Entry' '1.65.0'!
!requires: 'UI-Click-Select' '1.3.0' '*.*.*'!
!requires: 'Cuis-Base' '7.5.7734' '*.*.*'!
!requires: 'UI-Core' '1.0.0' '*.*.*'!
SystemOrganization addCategory: #'UI-Entry'!


!classDefinition: #LimitedHeightTextMorph category: #'UI-Entry'!
TextModelMorph subclass: #LimitedHeightTextMorph
	instanceVariableNames: 'maxHeight'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'UI-Entry'!
!classDefinition: 'LimitedHeightTextMorph class' category: #'UI-Entry'!
LimitedHeightTextMorph class
	instanceVariableNames: ''!

!classDefinition: #MinimalStringMorph category: #'UI-Entry'!
BorderedBoxMorph subclass: #MinimalStringMorph
	instanceVariableNames: 'font emphasis contents'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'UI-Entry'!
!classDefinition: 'MinimalStringMorph class' category: #'UI-Entry'!
MinimalStringMorph class
	instanceVariableNames: ''!

!classDefinition: #TextEntryMorph category: #'UI-Entry'!
BorderedBoxMorph subclass: #TextEntryMorph
	instanceVariableNames: 'font emphasis contents editor showTextCursor pauseBlinking textCursorRect keyboardFocusWatcher crAction acceptCancelReceiver backgroundColor'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'UI-Entry'!
!classDefinition: 'TextEntryMorph class' category: #'UI-Entry'!
TextEntryMorph class
	instanceVariableNames: ''!

!classDefinition: #SimpleNumberEntryMorph category: #'UI-Entry'!
TextEntryMorph subclass: #SimpleNumberEntryMorph
	instanceVariableNames: 'entryChars numCharsToHold theValue validator toString valueAccessor valueUpdator'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'UI-Entry'!
!classDefinition: 'SimpleNumberEntryMorph class' category: #'UI-Entry'!
SimpleNumberEntryMorph class
	instanceVariableNames: ''!


!LimitedHeightTextMorph commentStamp: '<historical>'!
A TextMorph that will expand and contract vertically to adjust for the contents, but limited to a specific max height. If contents are larger, a scrollbar will be used.

LimitedHeightTextMorph new
	maxHeight: 48;
	model: (TextModel new contents: 'This is some text to test the morph.');
	openInWorld!

!MinimalStringMorph commentStamp: '<historical>'!
A greatly reduced StringMorph. May be of some use.!

!TextEntryMorph commentStamp: '<historical>'!
A plain text editor for Morphic. Handles only one line. Does not handle fonts/styles, alignment, Smalltalk utilities and any other advanced stuff in TextModelMorph. Just a simple text editor.

Can optionally include a crAction: a zero argument closure, to be evaluated on Cr keystroke.!

!SimpleNumberEntryMorph commentStamp: '<historical>'!
I am a simple numeric entry form.  I display and accept numeric values.

See class side for examples.

iVars
  getsCrEsc - nil or object which implements methods #cancel (ESC) and #accept (CR)
  entryChars - legal input characters, e.g. '1234567890ABCDEFabcdef'
  numCharsToHold - nil or number of chanrs for fixed size of field
  value - current value, defaulting to 0 (zero)
  label - string to display, e.g. '', '16r', 'per cent'
  validator - a closure which takes a string and returns a new valid value or nil
	e.g. [ :str | [ ('16r', str) asNumber ] on: Error do: [ ^nil ]].
  toString - a closure which takes a value and returns a string to display
	e.g. [ :n | n printStringHex ]

The validator is applied on return and if nil, the old value is redisplayed and the field flashed,
else the new value is remembered and displayed.!

!LimitedHeightTextMorph methodsFor: 'accessing' stamp: 'jmv 14/Nov/2011, 11:32:00 pm (UTC)'!
maxHeight: aNumber
	maxHeight _ aNumber! !

!LimitedHeightTextMorph methodsFor: 'initialization' stamp: 'jmv 22/Aug/2012, 4:59:00 am (UTC)'!
initialize
	super initialize.
	extent _  200 @ 120! !

!LimitedHeightTextMorph methodsFor: 'geometry' stamp: 'jmv 12/Dec/2011, 9:20:00 pm (UTC)'!
innerHeight: aNumber
	"Adjust height and scrollbar to the new contents height."
	self morphHeight: (aNumber + 10 min: maxHeight)! !

!LimitedHeightTextMorph methodsFor: 'geometry' stamp: 'jmv 20/Jul/2014, 5:12:00 pm (UTC)'!
privateExtent: aPoint

	^ (super privateExtent: aPoint)
		ifTrue: [
			maxHeight _ extent y ]; yourself! !

!LimitedHeightTextMorph class methodsFor: 'instance creation' stamp: 'jmv 14/Nov/2011, 11:32:00 pm (UTC)'!
initializedInstance
	^self new
		maxHeight: 48;
		model: (TextModel new contents: 'This is some text to test the morph.')! !

!MinimalStringMorph methodsFor: 'accessing' stamp: 'jmv 6/Jun/2014, 5:58:00 pm (UTC)'!
contents: newContents 
	contents _ (newContents is: #Text)
		ifTrue: [
			emphasis := newContents emphasisAt: 1.
			 newContents string]
		ifFalse: [
			contents = newContents ifTrue: [^self].	"no substantive change"
			newContents].
	self fitContents.
	self redrawNeeded! !

!MinimalStringMorph methodsFor: 'accessing' stamp: 'jmv 2/Jan/2015, 4:16:00 am (UTC)'!
fitContents
	"Measures contents later at #minimumExtent"
	self morphExtent: 0@0! !

!MinimalStringMorph methodsFor: 'accessing' stamp: 'jmv 11/Jun/2020, 11:49:55 pm (UTC)'!
fontToUse
	| fontToUse |
	fontToUse := font ifNil: [FontFamily defaultFamilyAndPointSize].
	^(emphasis isNil or: [emphasis = 0]) 
		ifTrue: [fontToUse]
		ifFalse: [fontToUse emphasized: emphasis]! !

!MinimalStringMorph methodsFor: 'accessing' stamp: 'jmv 25/Apr/2019, 5:09:59 pm (UTC)'!
measureContents
	| f |
	f _ self fontToUse.
	^(((f widthOfString: contents) max: 3)  @ f lineSpacing).! !

!MinimalStringMorph methodsFor: 'initialization' stamp: 'cbr 4/Dec/2010, 6:29:00 am (UTC)'!
defaultColor
	"answer the default color/fill style for the receiver"
	^ Theme current text! !

!MinimalStringMorph methodsFor: 'initialization' stamp: 'jmv 11/Sep/2010, 5:55:00 am (UTC)'!
initWithContents: aString font: aFont emphasis: emphasisCode 
	self initialize.
	
	font _ aFont.
	emphasis _ emphasisCode.
	self contents: aString! !

!MinimalStringMorph methodsFor: 'initialization' stamp: 'jmv 11/Sep/2010, 5:55:00 am (UTC)'!
initialize
	super initialize.
	font _ nil.
	emphasis _ 0! !

!MinimalStringMorph methodsFor: 'drawing' stamp: 'jmv 11/Jul/2014, 5:41:00 am (UTC)'!
drawOn: aCanvas

	aCanvas drawString: contents at: 0@0 font: self fontToUse color: color! !

!MinimalStringMorph class methodsFor: 'instance creation' stamp: 'jmv 4/Apr/2011, 5:34:00 am (UTC)'!
contents: aString
	" 'StringMorph contents: str' is faster than 'StringMorph new contents: str' 
	(MinimalStringMorph contents: 'Some string') openInWorld
	"
	^ self contents: aString font: nil! !

!MinimalStringMorph class methodsFor: 'instance creation' stamp: 'jmv 4/Nov/2008, 7:56:00 pm (UTC)'!
contents: aString font: aFont
	^ self basicNew initWithContents: aString font: aFont emphasis: 0! !

!MinimalStringMorph class methodsFor: 'instance creation' stamp: 'jmv 4/Nov/2008, 7:56:00 pm (UTC)'!
contents: aString font: aFont emphasis: emphasisCode
	^ self basicNew initWithContents: aString font: aFont emphasis: emphasisCode! !

!MinimalStringMorph class methodsFor: 'instance creation' stamp: 'jmv 4/Apr/2011, 5:34:00 am (UTC)'!
new
	^self contents: 'some string'! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'KenD 20/Mar/2022, 2:31:00 pm (UTC)'!
acceptCancelReceiver
	"Answer nil or object implementing #accept and #cancel"
	
	^ acceptCancelReceiver! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'KenD 20/Mar/2022, 2:31:00 pm (UTC)'!
acceptCancelReceiver: whoToNotify
	"Answer set to nil or object implementing #accept and #cancel"
	
	acceptCancelReceiver := whoToNotify! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'KenD 10/Jul/2024, 5:05:00 pm (UTC)'!
backgroundColor
	
	^backgroundColor ! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'hlsf 15/Apr/2023, 2:50:00 pm (UTC)'!
backgroundColor: aColor
	backgroundColor = aColor ifFalse: [
		backgroundColor := aColor.
		self redrawNeeded]! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'jmv 11/Jun/2020, 7:50:00 pm (UTC)'!
baseFont

	font ifNil: [ font _ FontFamily defaultFamilyAndPointSize ].
	^font! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'jmv 16/Mar/2011, 1:34:00 pm (UTC)'!
contents
	^contents! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'KenD 26/Jan/2026, 12:08:18 pm (UTC)'!
contents: newContents 
	newContents 
		ifNil: [ emphasis := AbstractFont normalCode.
			   contents := UnicodeString new] "empty string"
		ifNotNil: [
			(newContents is: #Text)
			ifTrue: [
				emphasis := newContents emphasisAt: 1.
				 contents := newContents string asUnicodeString]
			ifFalse: [
				contents = newContents ifTrue: [^self].	"no substantive change"
				contents := newContents asUnicodeString ].
		].
	editor := nil.
	self fitContents.
	self redrawNeeded! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'jmv 5/Jan/2013, 5:23:00 pm (UTC)'!
crAction
	"Answer the optional Cr action"
	^crAction! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'jmv 5/Jan/2013, 5:24:00 pm (UTC)'!
crAction: aBlock
	
	crAction := aBlock! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'jmv 6/Sep/2017, 1:02:00 pm (UTC)'!
disableEditing
	self setProperty: #disablesEditing toValue: true.
	self stopBlinking! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'jmv 5/Dec/2011, 1:25:00 am (UTC)'!
editor
	"Return my current editor, or install a new one."
	editor ifNil: [ self installEditor ].
	^editor! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'KenD 1/Apr/2022, 3:53:00 pm (UTC)'!
emphasis
	
	^ emphasis! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'KenD 17/Jul/2024, 5:41:00 pm (UTC)'!
emphasis: emphasisCode
	
	emphasis := emphasisCode.
	self morphExtent: (self morphExtent max: self minimumExtent). "big enough to fit"
	self redrawNeeded.! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'jmv 30/Nov/2026, 5:09:51 pm (UTC)'!
enableEditing
	
	self removeProperty: #disablesEditing! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'jmv 2/Jan/2015, 12:16:00 am (UTC)'!
fitContents
	"Measures contents later at #minimumExtent"
	self morphExtent: 0@0! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'KenD 2/Apr/2022, 11:26:00 am (UTC)'!
font

	^ font! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'KenD 16/Jul/2024, 5:13:00 pm (UTC)'!
font: aFont

	font := aFont.
	self morphExtent: (self morphExtent max: self minimumExtent). "big enough to fit"
	self redrawNeeded.! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'jmv 5/Nov/2008, 4:18:00 pm (UTC)'!
fontToUse

	^ (emphasis isNil or: [emphasis = 0]) 
		ifTrue: [ self baseFont ]
		ifFalse: [ self baseFont emphasized: emphasis ]! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'jmv 17/Mar/2011, 10:58:00 am (UTC)'!
keyboardFocusWatcher: aMorph
	"We are usually used as a part of a bigger morph.
	Usually, that morph would be interested in us changing keyboard focus.
	An alternative implementation would be to define a new type of event, but:
		- I (jmv) prefer explicit message sends to registering in events.
		- There are too many evens already defined. It would be good to reduce that."
	keyboardFocusWatcher _ aMorph! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'hlsf 18/Mar/2022, 2:21:00 am (UTC)'!
setValue: newContents
"For compatibility"
	^ self contents: newContents ! !

!TextEntryMorph methodsFor: 'accessing' stamp: 'hlsf 18/Mar/2022, 2:19:00 am (UTC)'!
value
"For compatibility"
	^ self contents! !

!TextEntryMorph methodsFor: 'blink cursor' stamp: 'jmv 18/Jul/2014, 5:53:00 pm (UTC)'!
onBlinkCursor
	"Blink the cursor"
	showTextCursor _ showTextCursor not | pauseBlinking.
	pauseBlinking _ false.
	textCursorRect ifNotNil: [ :r | self invalidateLocalRect: r]! !

!TextEntryMorph methodsFor: 'blink cursor' stamp: 'jmv 6/Mar/2015, 11:59:00 am (UTC)'!
pauseBlinking
	"Show a solid cursor (non blinking) for a short while"
	pauseBlinking _ true.
	self showsBlinkingCursor ifTrue: [
		"Show cursor right now if needed"
		showTextCursor ifFalse: [
			showTextCursor _ true.
			textCursorRect ifNotNil: [ :r | self invalidateLocalRect: r ]]]! !

!TextEntryMorph methodsFor: 'blink cursor' stamp: 'jmv 30/Nov/2026, 5:12:52 pm (UTC)'!
showsBlinkingCursor

	^self visible and: [ self isDisabled not ]! !

!TextEntryMorph methodsFor: 'blink cursor' stamp: 'jmv 3/Feb/2014, 1:20:00 am (UTC)'!
startBlinking
	"And show the cursor"
	pauseBlinking _ true.
	"Start blinking in a short while"
	showTextCursor _ true.
	self startStepping: #onBlinkCursor stepTime: 500! !

!TextEntryMorph methodsFor: 'blink cursor' stamp: 'jmv 18/Jul/2014, 5:53:00 pm (UTC)'!
stopBlinking
	"And do not show cursor anymore."
	self stopStepping: #onBlinkCursor.
	"Hide cursor right now if needed"
	showTextCursor ifTrue: [
		showTextCursor _ false.
		textCursorRect ifNotNil: [ :r | self invalidateLocalRect: r ]]! !

!TextEntryMorph methodsFor: 'drawing' stamp: 'hlsf 1/Dec/2023, 2:14:00 pm (UTC)'!
characterIndexAtPoint: aPoint

	| line block f |
	f := self fontToUse.
	
	line := TextLine 
		start: 1
		stop: contents size
		internalSpaces: 0
		paddingWidth: 0.
	line
		rectangle: (0@0 extent: extent);
		lineHeight: f lineSpacing baseline: f ascent.
		
	block := (CharacterBlockScanner new text: (contents asText font: f))
		defaultFont: f;
		characterBlockAtPoint: aPoint 		in: line forCursorPosition: true.

	^ block stringIndex! !

!TextEntryMorph methodsFor: 'drawing' stamp: 'jmv 17/Oct/2013, 1:37:00 am (UTC)'!
displayTextCursorAtX: x top: top bottom: bottom emphasis: anEmphasis on: aCanvas
	| textCursorColor x1 isBold isItalic x0 h w halfW r d |
	isBold _ anEmphasis allMask: 1.
	isItalic _ anEmphasis allMask: 2.
	textCursorColor _ Theme current textCursor.
	h _ bottom - top.
	w _ isBold
		ifTrue: [ h // 25 + 2 ]
		ifFalse: [ h // 30 + 1 ].
	halfW _ w // 2.
	isItalic
		ifTrue: [	
			"Keep tweaking if needed!!"
			d _ isBold ifTrue: [ 3 ] ifFalse: [ h // 24].
			x0 _ x- (h*5//24) + d.
			x1 _ x + d ]
		ifFalse: [
			x0 _ x.
			x1 _ x].
	x0 < halfW ifTrue: [
		x1 _ x1 - x0 + halfW.
		x0 _ halfW ].
	r _ extent x-halfW-1.
	r < x1 ifTrue: [
		x0 _ x0 + r - x1.
		x1 _ r ].
	textCursorRect _ x0-halfW-1@ top corner: x1+halfW+1+1 @ bottom.
	aCanvas
		line: x0+halfW@bottom to: x1+halfW@(top+w)
		width: w color: textCursorColor! !

!TextEntryMorph methodsFor: 'drawing' stamp: 'KenD 2/Sep/2024, 10:33:00 pm (UTC)'!
drawOn: aCanvas

	aCanvas
		fillRectangle: self localBounds
		color: backgroundColor
		borderWidth: borderWidth
		borderStyleSymbol: #simple
		baseColorForBorder: borderColor.
		
	self hasSelection ifTrue: [ self drawSelectionOn: aCanvas ].
	
	self hasTextCursor ifTrue: [ self drawTextCursorOn: aCanvas ].
	
	aCanvas
		drawString: contents
		at: self textOffset
		font: self fontToUse
		color: color.
! !

!TextEntryMorph methodsFor: 'drawing' stamp: 'KenD 16/Jul/2024, 3:45:00 pm (UTC)'!
drawSelectionOn: aCanvas
	| rightX leftX bottom |

	bottom := self measureContents y + self textOffset y.
	leftX := self fontToUse widthOfString: contents from: 1 to: editor startIndex-1.
	leftX := (leftX + self textOffset x) min: extent x.
	rightX := self fontToUse widthOfString: contents from: 1 to: editor stopIndex-1.
	rightX := (rightX + self textOffset x) min: extent x.

	aCanvas
		fillRectangle: ((leftX+1 @ self textOffset y) corner: (rightX + 2) @ bottom)
		color: (Theme current textHighlightFocused: self hasKeyboardFocus)! !

!TextEntryMorph methodsFor: 'drawing' stamp: 'KenD 16/Jul/2024, 4:00:00 pm (UTC)'!
drawTextCursorOn: aCanvas
	|  bottom x |

	showTextCursor ifTrue: [
		bottom := self measureContents y + self textOffset y.
		x := self fontToUse widthOfString: contents from: 1 to: editor startIndex-1.
		self displayTextCursorAtX: (x + self textOffset x)  
			top: self borderWidth
			bottom: bottom 
			emphasis: emphasis 
			on: aCanvas ]! !

!TextEntryMorph methodsFor: 'drawing' stamp: 'KenD 16/Jul/2024, 3:01:00 pm (UTC)'!
textOffsetdrawTextCursorOn: aCanvas
	|  bottom x |

	showTextCursor ifTrue: [
		bottom := self textBox y.
		x := self fontToUse widthOfString: contents from: 1 to: editor startIndex-1.
		self displayTextCursorAtX: (x + self textOffset x)  top: (self textOffset y) bottom: bottom emphasis: emphasis on: aCanvas ]! !

!TextEntryMorph methodsFor: 'editing' stamp: 'jmv 17/Oct/2013, 12:03:00 am (UTC)'!
handleInteraction: interactionBlock
	"Perform the changes in interactionBlock, noting any change in selection
	and possibly a change in the size of the composition"

	"Also couple the editor to Morphic keyboard events"

	| oldEditor oldContents |
	oldEditor _ editor.
	oldContents _ contents.
	interactionBlock value.
	oldContents == contents 
		ifTrue: [ "this will not work if the composition changed"
			editor _ oldEditor	"since it may have been changed while in block"].
	self redrawNeeded! !

!TextEntryMorph methodsFor: 'event handling testing' stamp: 'jmv 30/Nov/2026, 5:10:53 pm (UTC)'!
disablesEditing
	"Deprecated. Prefer #isDisabled"

	^self isDisabled! !

!TextEntryMorph methodsFor: 'event handling testing' stamp: 'jmv 16/Jul/2026, 2:50:32 pm (UTC)'!
handlesKeyboardFocus
	"Return true if the receiver wishes to handle keyboard focus.
	Note: We may have keyboard shortcuts for menu options even if read-only."

	^true! !

!TextEntryMorph methodsFor: 'event handling testing' stamp: 'jmv 20/Aug/2012, 9:52:00 pm (UTC)'!
handlesMouseDown: aMouseButtonEvent
	^ true! !

!TextEntryMorph methodsFor: 'event handling testing' stamp: 'jmv 20/Aug/2012, 9:52:00 pm (UTC)'!
handlesMouseOver: evt
	"implements #mouseEnter: and/or #mouseLeave:"
	^true! !

!TextEntryMorph methodsFor: 'event handling testing' stamp: 'jmv 30/Nov/2026, 5:10:37 pm (UTC)'!
isDisabled

	^self hasProperty: #disablesEditing! !

!TextEntryMorph methodsFor: 'events' stamp: 'jmv 21/Aug/2012, 11:43:00 am (UTC)'!
clickAndHalf: aMouseButtonEvent localPosition: localEventPosition
	self handleInteraction: [ self editor clickAndHalf ]! !

!TextEntryMorph methodsFor: 'events' stamp: 'jmv 1/Aug/2024, 7:03:00 pm (UTC)'!
keyStroke: aKeyboardEvent
	"Handle a keystroke event."
	super keyStroke: aKeyboardEvent.
	aKeyboardEvent wasHandled ifTrue: [ 
		self updateFromContents.
		self morphExtent: (self morphExtent max: self minimumExtent). "big enough to fit"
		self redrawNeeded.
		^self ].
	
	"Check for acceptCancelReceiver"
	(self acceptCancelReceiver) "Check for CR->accept or Esc->cancel"
		ifNotNil: [ :whoToInform |
			(aKeyboardEvent isEsc) 
				ifTrue: [ whoToInform cancel. ^self].
			(aKeyboardEvent isReturnKey)
				ifTrue: [ whoToInform accept. ^self].
		].
	
	"Return - check for special action
	Note: Code below assumes that this was some
	input field reacting on Return."
	aKeyboardEvent isReturnKey ifTrue: [
		crAction ifNotNil: [
			"Break the keyboard focus so that the receiver can be safely deleted."
			"Is this needed at all? (jmv)"
			"aKeyboardEvent hand newKeyboardFocus: nil."
			^crAction value ]].

	self pauseBlinking.
	self handleInteraction: [ self editor processKeystrokeEvent: aKeyboardEvent ].
	self updateFromContents.
	self morphExtent: (self morphExtent max: self minimumExtent). "big enough to fit"
	self redrawNeeded.! !

!TextEntryMorph methodsFor: 'events' stamp: 'hlsf 5/Apr/2025, 11:06:00 am (UTC)'!
mouseButton1Down: aMouseButtonEvent localPosition: localEventPosition
	"Make this TextMorph be the keyboard input focus, if it isn't already,
		and repond to the text selection gesture."

	aMouseButtonEvent hand newKeyboardFocus: self.

	self handleInteraction: [
		self editor mouseDown: aMouseButtonEvent index: (self characterIndexAtPoint: localEventPosition) ].

	aMouseButtonEvent hand
		waitForClicksOrDragOrSimulatedMouseButton2: self
		event: aMouseButtonEvent
		clkSel: nil
		clkNHalf: #clickAndHalf:localPosition:
		dblClkSel: nil
		dblClkNHalfSel: nil
		tripleClkSel: nil! !

!TextEntryMorph methodsFor: 'events' stamp: 'jmv 15/Jan/2013, 2:16:00 am (UTC)'!
mouseButton1Up: aMouseButtonEvent localPosition: localEventPosition

	super mouseButton1Up: aMouseButtonEvent localPosition: localEventPosition.
	self pauseBlinking
! !

!TextEntryMorph methodsFor: 'events' stamp: 'hlsf 3/Jul/2022, 4:07:00 pm (UTC)'!
mouseEnter: event
	super mouseEnter: event.
	(Preferences at: #focusFollowsMouse)
		ifTrue: [ event hand newKeyboardFocus: self ]! !

!TextEntryMorph methodsFor: 'events' stamp: 'jmv 21/Aug/2012, 4:20:00 pm (UTC)'!
mouseMove: aMouseMoveEvent localPosition: localEventPosition

	aMouseMoveEvent mouseButton1Pressed ifFalse: [ ^ self ].
	self handleInteraction: [
		self editor mouseMove: aMouseMoveEvent index: (self characterIndexAtPoint: localEventPosition) ]! !

!TextEntryMorph methodsFor: 'events-processing' stamp: 'jmv 29/Dec/2011, 1:45:00 am (UTC)'!
focusKeyboardFor: aKeyboardEvent
	"If aKeyboardEvent tab or shift-tab use it to navigate keyboard focus.
	ctrl key ignored."
	aKeyboardEvent keyValue = 9
		ifTrue: [
			aKeyboardEvent shiftPressed
				ifFalse: [ aKeyboardEvent hand keyboardFocusNext ]
				ifTrue: [ aKeyboardEvent hand keyboardFocusPrevious ].
			^ true ].
	^super focusKeyboardFor: aKeyboardEvent! !

!TextEntryMorph methodsFor: 'events-processing' stamp: 'KenD 29/Oct/2015, 11:43:00 pm (UTC)'!
fontPreferenceChanged

	font := nil.
	self baseFont.! !

!TextEntryMorph methodsFor: 'events-processing' stamp: 'jmv 6/Mar/2015, 11:59:00 am (UTC)'!
keyboardFocusChange: aBoolean 
	aBoolean
		ifTrue: [
			"A hand is wanting to send us characters..."
			editor ifNil: [ self editor ].	"Forces install"
			self selectAll.
			self showsBlinkingCursor ifTrue: [
				self startBlinking ]]
		ifFalse: [
			self stopBlinking.
			keyboardFocusWatcher ifNotNil: [
				keyboardFocusWatcher lostFocus: self ]].
	self redrawNeeded! !

!TextEntryMorph methodsFor: 'geometry' stamp: 'KenD 16/Jul/2024, 3:14:00 pm (UTC)'!
measureContents
	"Answer text extent"
	
	| myFont  |
	myFont := self fontToUse.
	^((myFont widthOfString: contents) max: 3)  @ myFont lineSpacing.! !

!TextEntryMorph methodsFor: 'geometry' stamp: 'KenD 16/Jul/2024, 3:39:00 pm (UTC)'!
minimumExtent

	^ self textBox! !

!TextEntryMorph methodsFor: 'geometry' stamp: 'KenD 17/Jul/2024, 5:27:00 pm (UTC)'!
textBox
	"Answer amount of interior space including text"
	^ self measureContents + (2 * self textOffset)! !

!TextEntryMorph methodsFor: 'geometry' stamp: 'KenD 16/Jul/2024, 3:43:00 pm (UTC)'!
textOffset
	"Answer offset to upper-left of text drawing origin"
	| off |
	off := (2 * self borderWidth) + self fontToUse ascent + self fontToUse descent / 4.  "NB: lineGap is frequently zero"
	^ off @ off! !

!TextEntryMorph methodsFor: 'initialization' stamp: 'KenD 2/Apr/2022, 11:24:00 am (UTC)'!
defaultBackgroundColor

	^ Theme current textPane ! !

!TextEntryMorph methodsFor: 'initialization' stamp: 'hlsf 19/Mar/2022, 1:08:00 pm (UTC)'!
defaultBorderWidth
	^ Theme current buttonBorderWidth! !

!TextEntryMorph methodsFor: 'initialization' stamp: 'cbr 4/Dec/2010, 2:29:00 am (UTC)'!
defaultColor
	"answer the default color/fill style for the receiver"
	^ Theme current text! !

!TextEntryMorph methodsFor: 'initialization' stamp: 'jmv 5/Nov/2008, 3:15:00 pm (UTC)'!
initWithContents: aString font: aFont emphasis: emphasisCode 
	self initialize.
	
	font _ aFont.
	emphasis _ emphasisCode.
	self contents: aString! !

!TextEntryMorph methodsFor: 'initialization' stamp: 'jmv 16/Apr/2023, 8:06:00 pm (UTC)'!
initialize
	super initialize.
	contents := UnicodeString new.
	font := nil.
	emphasis := 0.
	showTextCursor := false. "Should never be nil"
	backgroundColor := self defaultBackgroundColor.! !

!TextEntryMorph methodsFor: 'testing' stamp: 'jmv 5/Nov/2008, 3:41:00 pm (UTC)'!
hasSelection

	^editor notNil and: [editor hasSelection]! !

!TextEntryMorph methodsFor: 'testing' stamp: 'jmv 17/Oct/2013, 1:18:00 am (UTC)'!
hasTextCursor

	^ self hasKeyboardFocus and: [editor notNil and: [editor hasSelection not]]! !

!TextEntryMorph methodsFor: 'typing/selecting keys' stamp: 'jmv 16/Mar/2011, 1:45:00 pm (UTC)'!
selectAll
	self editor selectAll.
	self redrawNeeded! !

!TextEntryMorph methodsFor: 'unaccepted edits' stamp: 'jmv 14/Mar/2011, 12:21:00 pm (UTC)'!
hasUnacceptedEdits: aBoolean
	"Set the hasUnacceptedEdits flag to the given value. "
	
	self flag: #jmv.
	"Not used in this morph, as it doesn't do accept / cancel"
	self redrawNeeded! !

!TextEntryMorph methodsFor: 'unaccepted edits' stamp: 'jmv 24/Nov/2026, 2:07:44 pm (UTC)'!
userHasEdited! !

!TextEntryMorph methodsFor: 'private' stamp: 'KenD 1/Dec/2025, 2:08:00 pm (UTC)'!
aboutToEdit
	"NOP in this morph."! !

!TextEntryMorph methodsFor: 'private' stamp: 'jmv 5/Dec/2011, 1:25:00 am (UTC)'!
installEditor
	"Install an editor for my contents.  This constitutes 'hasFocus'.
	If priorEditor is not nil, then initialize the new editor from its state.
	We may want to rework this so it actually uses the prior editor."

	editor _ SimpleEditor new morph: self.
	editor changeString: contents.
	self redrawNeeded.
	^editor! !

!TextEntryMorph methodsFor: 'private' stamp: 'jmv 16/Apr/2023, 8:08:00 pm (UTC)'!
updateFromContents

	contents := self editor string.
	self redrawNeeded! !

!TextEntryMorph methodsFor: 'menu - shortcuts - ehhhh' stamp: 'jmv 28/Apr/2026, 9:56:51 pm (UTC)'!
menuNshortcutsSpecsDo: aBlock
	"Iterate over our own menu and shortcut specs.
	Subclasses may implement specific ways of providing menu items and
	keyboard shortcuts for themselves.
	See implementors."

	"First take default editor menu and shortcut specs"
	self editor defaultMenuSpec do: aBlock.

	self window ifNotNil: [ :myWindow |

		"Then include additions, overrides and deletions registered for #Editor, #TextEditor, #SmalltalkEditor, etc.
		Hierarchy order allows more specific classes to override choices made by superclasses."
		(self editor class withAllSuperclassesDownFrom: Editor) do: [ :editorClass |
			myWindow allRegisteredMenuAndShortcutsSpecProviders: editorClass name do: aBlock widget: self ]].! !

!TextEntryMorph class methodsFor: 'new-morph participation' stamp: 'KenD 20/Mar/2022, 9:50:00 pm (UTC)'!
categoryInNewMorphMenu

	^ 'User Interface'! !

!TextEntryMorph class methodsFor: 'instance creation' stamp: 'jmv 16/Mar/2011, 1:25:00 pm (UTC)'!
contents: aString
	" 'StringMorph contents: str' is faster than 'StringMorph new contents: str' 
	(TextEntryMorph contents: 'Some string') openInWorld
	"
	^ self contents: aString font: nil! !

!TextEntryMorph class methodsFor: 'instance creation' stamp: 'jmv 4/Nov/2008, 3:47:00 pm (UTC)'!
contents: aString font: aFont
	^ self basicNew initWithContents: aString font: aFont emphasis: 0! !

!TextEntryMorph class methodsFor: 'instance creation' stamp: 'jmv 4/Nov/2008, 3:47:00 pm (UTC)'!
contents: aString font: aFont emphasis: emphasisCode
	^ self basicNew initWithContents: aString font: aFont emphasis: emphasisCode! !

!TextEntryMorph class methodsFor: 'instance creation' stamp: 'KenD 1/Jan/2022, 11:14:00 am (UTC)'!
new
	^self contents: 'edit one line'! !

!TextEntryMorph class methodsFor: 'examples' stamp: 'KenD 10/Jul/2024, 4:44:00 pm (UTC)'!
example1
"
	TextEntryMorph example1 openInWorld 
"
	^ TextEntryMorph new
		borderWidth: 4;
		borderColor: Color blue;
		yourself! !

!TextEntryMorph class methodsFor: 'examples' stamp: 'KenD 10/Jul/2024, 4:47:00 pm (UTC)'!
example2
" 
	TextEntryMorph example2 openInWorld 
"
| editor |
	editor := TextEntryMorph 
		contents: 'Cuis-Smalltalk rocks' 
		font: FontFamily defaultFamilyAndPointSize 
		emphasis: AbstractFont boldCode.
	editor
		morphWidth: 400;
		color: Color blue;
		borderWidth: 6;
		borderColor: Color red.
	^ editor! !

!SimpleNumberEntryMorph methodsFor: 'accessing' stamp: 'KenD 21/Nov/2013, 6:07:00 pm (UTC)'!
entryChars

	^ entryChars! !

!SimpleNumberEntryMorph methodsFor: 'accessing' stamp: 'hlsf 3/Jul/2022, 4:07:00 pm (UTC)'!
fontToUse

	^ Preferences at: #standardListFont ! !

!SimpleNumberEntryMorph methodsFor: 'accessing' stamp: 'KenD 21/Nov/2013, 6:06:00 pm (UTC)'!
numCharsToHold

	^ numCharsToHold! !

!SimpleNumberEntryMorph methodsFor: 'accessing' stamp: 'KenD 2/Dec/2013, 7:53:00 pm (UTC)'!
setValue: newValue

	(theValue == newValue) ifTrue: [ ^self ].
	theValue := newValue.
	self contents: (self toString value: self value).
	self morphExtent: self measureContents + 4.
	self valueUpdator ifNotNil: [ :update | update value: newValue]! !

!SimpleNumberEntryMorph methodsFor: 'accessing' stamp: 'KenD 21/Nov/2013, 6:08:00 pm (UTC)'!
toString

	^ toString! !

!SimpleNumberEntryMorph methodsFor: 'accessing' stamp: 'KenD 21/Nov/2013, 6:08:00 pm (UTC)'!
validator

	^ validator! !

!SimpleNumberEntryMorph methodsFor: 'accessing' stamp: 'KenD 21/Nov/2013, 7:22:00 pm (UTC)'!
value

	^ theValue ! !

!SimpleNumberEntryMorph methodsFor: 'accessing' stamp: 'KenD 22/Nov/2013, 10:15:00 pm (UTC)'!
valueAccessor
	
	^ valueAccessor! !

!SimpleNumberEntryMorph methodsFor: 'accessing' stamp: 'KenD 22/Nov/2013, 10:16:00 pm (UTC)'!
valueAccessor: aOneArgBlock
	
	valueAccessor := aOneArgBlock! !

!SimpleNumberEntryMorph methodsFor: 'accessing' stamp: 'KenD 22/Nov/2013, 10:16:00 pm (UTC)'!
valueUpdator
	
	^ valueUpdator! !

!SimpleNumberEntryMorph methodsFor: 'accessing' stamp: 'KenD 22/Nov/2013, 10:16:00 pm (UTC)'!
valueUpdator: aOneArgBlock
	
	valueUpdator := aOneArgBlock! !

!SimpleNumberEntryMorph methodsFor: 'geometry' stamp: 'jmv 25/Apr/2019, 1:08:00 pm (UTC)'!
measureContents
	| myFont |

	(self numCharsToHold) ifNil: [ ^ super measureContents ].
	
	myFont := self fontToUse.
	"Use a wide character as sample for the character width"
	^ 4 + ((myFont widthOfString: 'A') * (self numCharsToHold max: 3)  @ myFont lineSpacing).! !

!SimpleNumberEntryMorph methodsFor: 'events' stamp: 'KenD 20/Mar/2022, 6:56:00 pm (UTC)'!
keyStroke: aKeyboardEvent
	"Check for legal char if in ASCII range, else let super so it"
	
	((aKeyboardEvent isEsc)
	  or: [aKeyboardEvent isReturnKey]
	    or: [aKeyboardEvent isBackspace])
		ifTrue: [ ^super keyStroke: aKeyboardEvent ].

	(aKeyboardEvent isKeystroke
	    and: [ self entryChars includes: aKeyboardEvent keyCharacter ]
		and: [self contents size < self numCharsToHold])
			ifFalse: [  self flash. ^self ]. "reject"
		
	"else OK to add"
	super keyStroke: aKeyboardEvent! !

!SimpleNumberEntryMorph methodsFor: 'events' stamp: 'KenD 19/Dec/2013, 8:14:00 pm (UTC)'!
keyboardFocusChange: aBoolean 

	super keyboardFocusChange: aBoolean.
	aBoolean ifFalse: [ self crAction ifNotNil: [ :thunk | thunk value ]].! !

!SimpleNumberEntryMorph methodsFor: 'events' stamp: 'KenD 1/Sep/2016, 6:26:00 pm (UTC)'!
mouseLeave: event
	super mouseLeave: event.
	self crAction ifNotNil: [ :thunk | thunk value ]! !

!SimpleNumberEntryMorph methodsFor: 'events' stamp: 'KenD 25/Dec/2025, 4:40:55 pm (UTC)'!
refreshValueFrom: model
	"Refresh my value from model"
	
	self valueAccessor ifNotNil: [ :accessor | | newString |
				theValue := accessor value: model.
				newString := (self toString value: self value).
				self contents: ((newString size <= numCharsToHold)
					ifTrue: [ newString]
					ifFalse: [ newString copyFrom: 1 to: numCharsToHold ]).
				self morphExtent: self measureContents + 4.
				self redrawNeeded
	]! !

!SimpleNumberEntryMorph methodsFor: 'initialization' stamp: 'KenD 20/Mar/2022, 11:39:00 am (UTC)'!
legalChars: legalEntryChars numCharsToHold: nilOrInteger value: initialValue validator: aClosureToValidate toString: aClosureForString

	". the character Backspace is always allowd to permit deletion "
	entryChars := legalEntryChars. 
	numCharsToHold := nilOrInteger.
	theValue := initialValue.
	validator := aClosureToValidate.
	toString := aClosureForString.
	self 
		contents: (self toString value: initialValue);
		acceptCancelReceiver: nil;
		color: Color black;
		crAction: [ | newString newVal |
			newString := self editor string.
			(newString size = 0)
				ifTrue: [ newVal := nil ] "Empty String"
				ifFalse: [ newVal := self validator value: newString ].
			newVal ifNil: [ 	self flash.  "rejected"
						self contents: (self toString value: self value).
				 ]
				 ifNotNil: [ self setValue: newVal ]. "accepted"
	].
	self numCharsToHold 
		ifNotNil: [ | desiredExtent |
			desiredExtent := self measureContents + 4.
			self layoutSpec: (LayoutSpec 
				fixedWidth: desiredExtent x 
				fixedHeight: desiredExtent y
				offAxisEdgeWeight: #center)
	].
! !

!SimpleNumberEntryMorph class methodsFor: 'examples' stamp: 'jmv 3/Feb/2026, 5:01:32 pm (UTC)'!
circleDegrees
" SimpleNumberEntryMorph circleDegrees openInWorld "
"Answer 0..360.0 or nil"
	^ self new
			legalChars: '12345.67890'
		     	numCharsToHold: 5 
			value: 0 
			validator: [ :str | | degrees |
				degrees := [ str asNumber ] on: Error do: [ -1 ].
				(degrees between: 0 and: 360) 
					ifTrue: [ degrees ]
					ifFalse: [ nil ]
			]
			toString: [ :n | n printStringFractionDigits: 5 ]! !

!SimpleNumberEntryMorph class methodsFor: 'examples' stamp: 'KenD 2/Dec/2013, 7:23:00 pm (UTC)'!
circleDegreesExact
	"Answer 0..360 or nil"

	^ self new
			legalChars: '1234567890' "No $. "
		     numCharsToHold: 3 
			value: 0 
			validator: [ :str | | degrees |
				degrees := [ str asNumber ] on: Error do: [ -1 ].
				(degrees between: 0 and: 360) 
					ifTrue: [ degrees ]
					ifFalse: [ nil ]
			]
			toString: [ :n | n printString ]! !

!SimpleNumberEntryMorph class methodsFor: 'examples' stamp: 'hlsf 17/Dec/2021, 2:07:00 pm (UTC)'!
circleDegreesInteger
" SimpleNumberEntryMorph circleInteger openInWorld "
"Answer 0..360 or nil"

	^ self new
			legalChars: '1234567890' "No $. "
		     numCharsToHold: 3 
			value: 0 
			validator: [ :str | | degrees |
				degrees := [ str asNumber ] on: Error do: [ -1 ].
				(degrees between: 0 and: 360) 
					ifTrue: [ degrees ]
					ifFalse: [ nil ]
			]
			toString: [ :n | n printString ]! !

!SimpleNumberEntryMorph class methodsFor: 'examples' stamp: 'hlsf 17/Dec/2021, 2:07:00 pm (UTC)'!
circleDegreesRounded
" SimpleNumberEntryMorph circleDegreesRounded openInWorld "
"Answer 0..360.0 or nil"
	^ self new
			legalChars: '12345.67890' "Includes $. "
		     numCharsToHold: 3 
			value: 0 
			validator: [ :str | | degrees |
				degrees := [ str asNumber ] on: Error do: [ -1 ].
				(degrees between: 0 and: 360) 
					ifTrue: [ degrees rounded ] 
					ifFalse: [ nil ]
			]
			toString: [ :n | n printString ]! !

!SimpleNumberEntryMorph class methodsFor: 'examples' stamp: 'hlsf 17/Dec/2021, 2:09:00 pm (UTC)'!
hexRGBEntry
" SimpleNumberEntryMorph hexRGBEntry openInWorld "
"Answer 0.FFFFFF or nil"

	^ self new
			legalChars: '1234567890ABCDEFabcdef'
		     numCharsToHold: 6 
			value: 0 
			validator: [ :str | 
				(str size <= 6)
				ifTrue: [[ ('16r', str asUppercase) asNumber ] on: Error do: [ nil ]]
				ifFalse: [ nil ]]
			toString: [ :n |
				n printStringBase: 16 length: 6 padded: true ]! !

!SimpleNumberEntryMorph class methodsFor: 'examples' stamp: 'NM 21/Jan/2022, 7:01:00 pm (UTC)'!
ipV4Octect
" Can be an integer number beweeen 0 and 255.
---- Example --- 
SimpleNumberEntryMorph ipV4Octect openInHand 

 "
	^ self new
		legalChars: '0123456789'
		numCharsToHold: 3 
		value: 0 
			validator: [ :str | | degrees |
				degrees := [ str asNumber ] on: Error do: [ -1 ].
				(degrees between: 0 and: 255) 
					ifTrue: [ degrees ]
					ifFalse: [ nil ]
			]
			toString: [ :n | n printString ]! !

!SimpleNumberEntryMorph class methodsFor: 'examples' stamp: 'hlsf 17/Dec/2021, 2:09:00 pm (UTC)'!
percent
" SimpleNumberEntryMorph percent openInWorld "
"Answer 0..100.0 or nil"
	^ self new
			legalChars: '12345.67890'
		     numCharsToHold: 3 
			value: 0 
			validator: [ :str | | val | 
				val := [ str asNumber ] on: Error do: [ -1 ].
				(val between: 0 and: 100) ifFalse: [ nil ] ifTrue: [ val ]
			] 
			toString: [ :n | n printString ]! !

!SimpleNumberEntryMorph class methodsFor: 'examples' stamp: 'KenD 23/Nov/2013, 11:01:00 pm (UTC)'!
percentExact
	"Answer 0..100 or nil"

	^ self new
			legalChars: '1234567890'  "No $. "
		     numCharsToHold: 3 
			value: 0 
			validator: [ :str | | val | 
				val := [ str asNumber ] on: Error do: [ -1 ].
				(val between: 0 and: 100) ifFalse: [ nil ] ifTrue: [ val ]
			] 
			toString: [ :n | n printString ]! !

!SimpleNumberEntryMorph class methodsFor: 'examples' stamp: 'hlsf 17/Dec/2021, 2:10:00 pm (UTC)'!
percentInteger
" SimpleNumberEntryMorph percentInteger openInWorld "
"Answer 0..100 or nil"

	^ self new
			legalChars: '1234567890'  "No $. "
		     numCharsToHold: 3 
			value: 0 
			validator: [ :str | | val | 
				val := [ str asNumber ] on: Error do: [ -1 ].
				(val between: 0 and: 100) ifFalse: [ nil ] ifTrue: [ val ]
			] 
			toString: [ :n | n printString ]! !

!SimpleNumberEntryMorph class methodsFor: 'examples' stamp: 'KenD 19/Mar/2022, 6:51:00 pm (UTC)'!
rgbOneOf
" SimpleNumberEntryMorph rgbOneOf openInWorld "
"Answer 0..255 or nil"

	^ self new
			legalChars: '1234567890'
		     	numCharsToHold: 3 
			value: 0 
			validator: [ :str | | val |
				 val := [str asNumber ] on: Error do: [ -1 ].
				(val between: 0 and: 255) 
					ifTrue: [ val ]
					ifFalse: [ nil ]
			]
			toString: [ :n | n printString ]! !

!SimpleNumberEntryMorph class methodsFor: 'new-morph participation' stamp: 'KenD 6/Dec/2013, 10:07:00 pm (UTC)'!
includeInNewMorphMenu
	"Return true for all classes that can be instantiated from the menu"
	
	^ false! !

!SimpleNumberEntryMorph class methodsFor: 'instance creation' stamp: 'KenD 30/Jan/2022, 6:46:00 pm (UTC)'!
floatDefault: aReal  maxNumChars: numChars
	"Any real number"
	
	(aReal isKindOf: Number) 
		ifFalse: [ self error: 'Expected an real number : ' , aReal printString ].

	^ self new
		legalChars: '-12345.67890'  
		numCharsToHold: numChars
		value: aReal 
		validator: [ :str |  [ str asNumber ] on: Error do: [ aReal ] ] 
		toString:  [ :n | n printStringFractionDigits: 4 ]! !

!SimpleNumberEntryMorph class methodsFor: 'instance creation' stamp: 'hlsf 17/Mar/2022, 8:07:00 pm (UTC)'!
floatRangeFrom: min to: max maxNumChars: numChars
	"min..max"

	^ self new ::
		legalChars: '-12345.67890'  
		numCharsToHold: numChars
		value: min
		validator: [ :str | | val | 
			val := [ str asNumber ] on: Error do: [ -1 ].
			(val between: min and: max) ifFalse: [ nil ] ifTrue: [ val] 		] 
		toString: [ :n | n printStringFractionDigits: 4 ]! !

!SimpleNumberEntryMorph class methodsFor: 'instance creation' stamp: 'KenD 23/Nov/2013, 11:01:00 pm (UTC)'!
hexEntryOfSize: numChars
	"Answer 0.FF* or nil"
	"E.g. size = 6 for  'FFFFFF' "

	^ self new
			legalChars: '1234567890ABCDEFabcdef'
		     numCharsToHold: numChars 
			value: 0 
			validator: [ :str | 
				(str size <= numChars)
				ifTrue: [[ ('16r', str asUppercase) asNumber ] on: Error do: [ nil ]]
				ifFalse: [ nil ]]
			toString: [ :n | n printStringHex ]! !

!SimpleNumberEntryMorph class methodsFor: 'instance creation' stamp: 'KenD 30/Jan/2022, 6:39:00 pm (UTC)'!
integerDefault: anInteger  maxNumChars: numChars
	"Any Integer"
	
	(anInteger isKindOf: Integer) 
		ifFalse: [ self error: 'Expected an Integer : ' , anInteger printString ].

	^ self new
			legalChars: '-1234567890'  
		     numCharsToHold: numChars
			value: anInteger 
			validator: [ :str |  [ str asNumber ] on: Error do: [ -1 ] ] 
			toString:  [ :n | n printString ]! !

!SimpleNumberEntryMorph class methodsFor: 'instance creation' stamp: 'KenD 1/Jun/2020, 5:52:00 pm (UTC)'!
integerRangeFrom: min to: max maxNumChars: numChars
	"min..max"

	^ self new
			legalChars: '1234567890'  
		     numCharsToHold: numChars
			value: min
			validator: [ :str | | val | 
				val := [ str asNumber ] on: Error do: [ -1 ].
				(val between: min and: max) ifFalse: [ nil ] ifTrue: [ val truncated ]
			] 
			toString: [ :n | n truncated printString ]! !

!SimpleNumberEntryMorph class methodsFor: 'instance creation' stamp: 'KenD 21/Nov/2013, 5:35:00 pm (UTC)'!
legalChars: entryChars numCharsToHold: nilOrInteger value: initialValue validator: aClosureToValidate toString: aClosureForString

	self new legalChars: entryChars numCharsToHold: nilOrInteger value: initialValue validator: aClosureToValidate toString: aClosureForString! !

!SimpleNumberEntryMorph class methodsFor: 'instance creation' stamp: 'KenD 15/Dec/2013, 10:57:00 pm (UTC)'!
percentForFixedFactor: factorMax
	"Entry and display as 0..100; internal value as 0.0..factorMax
	where factorMax is an integer."
"
	SimpleNumberEntryMorph percentForFixedFactor: 255.
	100% -> 255
"
	| ratio |
	ratio := 100 / factorMax.
	^ self new
			legalChars: '1234567890'  "No $. "
		     numCharsToHold: 3 
			value: 0 
			validator: [ :str | | val | 
				val := [ str asNumber ] on: Error do: [ -1 ].
				(val between: 0 and: 100) ifFalse: [ nil ] ifTrue: [ (val / ratio) rounded ]
			] 
			toString: [ :n | (n * ratio) rounded printString ]! !

!SimpleNumberEntryMorph class methodsFor: 'instance creation' stamp: 'KenD 15/Dec/2013, 10:58:00 pm (UTC)'!
percentForRealFactor: factorMax
	"Entry and display as 0..100; internal value as 0.0..factorMax
	where factorMax is a float."
"
	SimpleNumberEntryMorph percentForRealFactor: 1.0
	40% -> 0.4
"
	| ratio |
	ratio := 100 / factorMax.
	^ self new
			legalChars: '1234567890'  "No $. "
		     numCharsToHold: 3 
			value: 0 
			validator: [ :str | | val | 
				val := [ str asNumber ] on: Error do: [ -1 ].
				(val between: 0 and: 100) ifFalse: [ nil ] ifTrue: [ val / ratio ]
			] 
			toString: [ :n | (n * ratio) rounded printString ]! !

!SimpleNumberEntryMorph class methodsFor: 'instance creation' stamp: 'KenD 11/Jan/2022, 5:25:00 pm (UTC)'!
positiveFloatDefault: aReal  maxNumChars: numChars
	"Any real number"
	
	(aReal isKindOf: Number) 
		ifFalse: [ self error: 'Expected a positive real number : ' , aReal printString ].

	^ self new
		legalChars: '12345.67890'  
		numCharsToHold: numChars
		value: aReal 
		validator: [ :str |  [ str asNumber ] on: Error do: [ aReal ] ] 
		toString:  [ :n | n printStringFractionDigits: 4 ]! !

!SimpleNumberEntryMorph class methodsFor: 'instance creation' stamp: 'KenD 16/Dec/2013, 8:08:00 pm (UTC)'!
realFactor: factorMax
	"0.0..factorMax
	where factorMax is a float."

	^ self new
			legalChars: '12345.67890'  
		     numCharsToHold: 3 
			value: 0 
			validator: [ :str | | val | 
				val := [ str asNumber ] on: Error do: [ -1 ].
				(val between: 0 and: 1.0) ifFalse: [ nil ] ifTrue: [ val ]
			] 
			toString: [ :n | n asFloat printString ]! !

!SimpleNumberEntryMorph class methodsFor: 'instance creation' stamp: 'KenD 16/Dec/2013, 8:09:00 pm (UTC)'!
realFactor: factorMax maxNumChars: numChars
	"0.0..factorMax
	where factorMax is a float."

	^ self new
			legalChars: '12345.67890'  
		     numCharsToHold: numChars
			value: 0 
			validator: [ :str | | val | 
				val := [ str asNumber ] on: Error do: [ -1 ].
				(val between: 0 and: 1.0) ifFalse: [ nil ] ifTrue: [ val ]
			] 
			toString: [ :n | n asFloat printString ]! !

!SimpleNumberEntryMorph class methodsFor: 'instance creation' stamp: 'KenD 20/Mar/2022, 6:59:00 pm (UTC)'!
singleCharSelection: aChar
	"Really a character editor"

	^ self new
			legalChars: '1234567890',
						'abcdefghijklmnopqrstuvwxyz',
						'ABCDEFGHIJKLMNOPQRSTUVWXYZ' 
		     	numCharsToHold: 1 
			value: aChar 
			validator: [ :str | str  ]
			toString: [ :c | c asString ]! !

!String methodsFor: '*ui-entry' stamp: 'KenD 13/Dec/2021, 6:31:00 pm (UTC)'!
asTextEmphasis

	^ TextEmphasis fromChoiceString: self! !

!String methodsFor: '*ui-entry' stamp: 'KenD 13/Dec/2021, 6:31:00 pm (UTC)'!
asTextEmphasisCode

	^ TextEmphasis codeForChoice: self! !

!TextAlignment class methodsFor: '*ui-entry' stamp: 'KenD 13/Dec/2021, 6:38:00 pm (UTC)'!
choices

	^ #(leftFlush rightFlush centered justified)! !

!TextAlignment class methodsFor: '*ui-entry' stamp: 'KenD 13/Dec/2021, 6:38:00 pm (UTC)'!
codeForChoice: aStringOrSymbol
	"On error, answer 0 as the default value, else index - 1"
"	
	self codeForChoice: #centered.
"
	^ (self choices indexOf: aStringOrSymbol asSymbol ifAbsent: [ 1 ]) - 1! !

!TextAlignment class methodsFor: '*ui-entry' stamp: 'KenD 13/Dec/2021, 6:38:00 pm (UTC)'!
fromChoiceString: aStringOrSymbol

	^self new alignment: (self codeForChoice: aStringOrSymbol)! !

!TextAlignment class methodsFor: '*ui-entry' stamp: 'KenD 13/Dec/2021, 6:41:00 pm (UTC)'!
fromUser
"
   self fromUser inspect.
"

	^ self fromUser: 0! !

!TextAlignment class methodsFor: '*ui-entry' stamp: 'KenD 13/Dec/2021, 6:39:00 pm (UTC)'!
fromUser: defaultChoiceCode
	"Put up a menu and answer an instance of me"
"
	(TextAlignment fromUser: 3) inspect.
"
		
	| aMenu |

	aMenu _ MenuMorph new defaultTarget: self.
	
	aMenu addTitle: 'Text Alignment'.
	self choices do: [ :choice | 
		aMenu add: choice asString 
				target: self
			     action: #privateSetResult:inMorph:
				argumentList: { choice. aMenu. }
	].
	aMenu invokeModal.
	^ self perform: (aMenu valueOfProperty: #resultValue
									 ifAbsent: [ self stringForCode: defaultChoiceCode ])! !

!TextAlignment class methodsFor: '*ui-entry' stamp: 'KenD 13/Dec/2021, 6:39:00 pm (UTC)'!
privateSetResult: aResult inMorph: aMenuMorph
	"Used by self>>fromUser: to let a MenuMorph transmit the result"

	aMenuMorph setProperty: #resultValue toValue: aResult ! !

!TextAlignment class methodsFor: '*ui-entry' stamp: 'KenD 13/Dec/2021, 6:39:00 pm (UTC)'!
stringForCode: alignmentCode
"
	self stringForCode: 3.
"
	^ self choices at: alignmentCode + 1 ifAbsent: [ self leftFlush ]! !

!TextEmphasis methodsFor: '*ui-entry' stamp: 'KenD 13/Dec/2021, 6:29:00 pm (UTC)'!
asUIString
	"Return a string for UI text display"
	
	^ self class stringForCode: self emphasisCode! !

!TextEmphasis class methodsFor: '*ui-entry' stamp: 'KenD 9/Dec/2022, 2:01:00 pm (UTC)'!
choices

	^ #(normal bold italic underline struckThrough superscript subscript) "withST80Glyphs"! !

!TextEmphasis class methodsFor: '*ui-entry' stamp: 'KenD 13/Dec/2021, 6:28:00 pm (UTC)'!
codeForChoice: aStringOrSymbol
	"Take emphasis choices and return a code.
	e.g. 'bold+italic' -> 3"

	| collectedChoices |
	collectedChoices := aStringOrSymbol findTokens: $+.
	(collectedChoices size < 1)
		ifTrue: [ self error: 'Bad choice for TextEmphasis: ', aStringOrSymbol asString ].
	(collectedChoices allSatisfy: [ :choice | self choices includes: choice ])
		ifFalse: [ self error: 'Bad choice for TextEmphasis: ', aStringOrSymbol asString ].
		
	^ collectedChoices 
				inject: 0 
				into: [:sum :choice | sum + (self privateCodeForChoice: choice) ]
	! !

!TextEmphasis class methodsFor: '*ui-entry' stamp: 'KenD 13/Dec/2021, 6:28:00 pm (UTC)'!
fromChoiceString: aStringOrSymbol
	"Answer an instance of me"
	
	^ self new emphasisCode: (self codeForChoice: aStringOrSymbol)! !

!TextEmphasis class methodsFor: '*ui-entry' stamp: 'KenD 13/Dec/2021, 6:28:00 pm (UTC)'!
fromUser

	^ self fromUser: 0
	! !

!TextEmphasis class methodsFor: '*ui-entry' stamp: 'KenD 13/Dec/2021, 6:28:00 pm (UTC)'!
fromUser: defaultChoiceCode
	"Put up a menu and answer an instance of me"
"
	(TextEmphasis fromUser: 3) asUIString.
"
	| emphasisCode |
	emphasisCode :=  (MultiSelectMenu 
							choices: TextEmphasis choices
							seed: defaultChoiceCode 
							title: 'Text Emphasis') invokeModal. 
	^ self new emphasisCode: emphasisCode ! !

!TextEmphasis class methodsFor: '*ui-entry' stamp: 'KenD 9/Dec/2022, 4:35:00 pm (UTC)'!
privateCodeForChoice: aStringOrSymbol
	"Take emphasis choice and return a code.  E.g. 'bold' -> 1
	Here, a multi-choice, like  'bold+italic', is an error.
	aStringOrSymbol MUST be in self choices"

	| index |
	index := (self choices indexOf: aStringOrSymbol
					 ifAbsent: [ self error: 
						'Bad choice for TextEmphasis: ', aStringOrSymbol asString ]).
	^ (index = 1)
		ifTrue: [ 0 ]
		ifFalse: [ 1 bitShift: index - 2 ]
		
	! !

!TextEmphasis class methodsFor: '*ui-entry' stamp: 'KenD 13/Dec/2021, 6:28:00 pm (UTC)'!
stringForCode: emphasisCode
	"Answer combined choices with $+.
	E.g. 3 -> 'bold+italic' "

	| stringResult |
	(emphasisCode isZero)
		ifTrue: [ ^ #normal asString ].

	stringResult := nil. 
	1 to: 7 do: [ :bitPos |
		((emphasisCode bitAt: bitPos) isZero)
			ifFalse: [ 
				(stringResult isNil)
					ifTrue: [ stringResult := self choices at: bitPos + 1 ]
					ifFalse: [ stringResult := stringResult
										, '+'
										,  (self choices at: bitPos + 1) 
					]
			]
	].
	
	^ stringResult! !

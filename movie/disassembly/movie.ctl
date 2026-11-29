@ $5B00 start
@ $5B00 org
b $5B00 Length-prefixed room records
@ $5B00 label=RoomRecords
D $5B00 256 indexed records end at 695F. Indexed records do not establish reachability.
c $6B00 Build current room from packed records
@ $6B00 label=LoadRoom
D $6B00 Reads current room ID at 8154; selects a record at 5B00 and a template at 7F00.
c $6C40 Code block (provisional classification)
c $6CD8 Code block (provisional classification)
c $6D01 Code block (provisional classification)
c $6EA8 Find indexed length-prefixed record
@ $6EA8 label=FindLengthPrefixedRecord
D $6EA8 Input A=index, HL=table. Walk record lengths. Return HL=first payload byte, B=length-1.
c $6EB6 Decode object descriptor fields
@ $6EB6 label=DecodeObjectDimensions
D $6EB6 Packed descriptor at 7D00+2*ID: low five bits are X extent, next five Y, upper six Z. Room loading can override these.
c $6EDA Code block (provisional classification)
c $6F15 Code block (provisional classification)
c $6F89 Code block (provisional classification)
c $6F9D Code block (provisional classification)
c $6FCB Code block (provisional classification)
c $6FEF Initialise packed room state
@ $6FEF label=InitialiseRoomState
D $6FEF Converts initial mutable placements to explicit Z/X/Y bytes. Python reconstruction matches all 3679 room-table bytes.
c $703E Code block (provisional classification)
c $7060 Code block (provisional classification)
c $7084 Code block (provisional classification)
c $70E4 Code block (provisional classification)
c $710E Code block (provisional classification)
c $7134 Code block (provisional classification)
c $7146 Code block (provisional classification)
c $71B5 Code block (provisional classification)
c $71E4 Code block (provisional classification)
c $7210 Draw a speech-bubble glyph
@ $7210 label=DrawSpeechGlyph
D $7210 Six stored rows at 9DEE + 6*code; appends a seventh blank row. Codes 03=space, 04..1D=A..Z.
c $7283 Read and encode a keyboard character
@ $7283 label=ReadTextKey
D $7283 Calls ROM KEY_SCAN at 028E and decode at 0347. Includes special control keys and repeat suppression.
b $72DA Unidentified data
c $72E4 Code block (provisional classification)
c $72EC Code block (provisional classification)
c $72EF Code block (provisional classification)
c $72F2 Code block (provisional classification)
c $72F5 Code block (provisional classification)
b $72F8 Unidentified data
c $731D Tokenise and dispatch entered speech
@ $731D label=ParseConversation
D $731D Uses the input at B9AD and word descriptors at 9581. Room-specific handlers precede general keyword dispatch.
b $73B0 Unidentified data
c $73B6 Code block (provisional classification)
c $73DA Code block (provisional classification)
c $73EC Code block (provisional classification)
c $73F1 Code block (provisional classification)
c $73F6 Code block (provisional classification)
c $7434 Code block (provisional classification)
c $74C5 Code block (provisional classification)
b $74D2 Unidentified data
c $75E3 Match encoded words against keyword IDs
@ $75E3 label=MatchConversationKeywords
D $75E3 Exact word length and content, ignoring bit 7. Python checks all 128 entries and rejects each with an appended X.
b $7630 Conversation keyword and handler tables
@ $7630 label=ConversationDispatchTables
D $7630 Includes overlapping three-byte keyword/handler tables and six-byte conditional entries. See analysis/dialogue.json.
b $76B8 Static compressed conversation replies
@ $76B8 label=CompressedReplies
D $76B8 57 streams ending before 77DB. Word tokens and spacing controls expand into the nine-column speech buffer.
c $77EE Find an indexed compressed reply
@ $77EE label=LookupReply
D $77EE A selects a stream at 76B8; tokens with both high bits set terminate each stream. All 57 addresses verified.
b $77FE Unidentified data
c $7825 Find a dictionary word by index
@ $7825 label=LookupDictionaryWord
D $7825 Normal entry uses HL=7A0D and A=word ID; each word starts with bit 7 set. All 128 addresses verified.
b $7827 Unidentified data
c $782A Code block (provisional classification)
c $7834 Code block (provisional classification)
c $786C Code block (provisional classification)
c $7875 Check room-specific progression conditions
@ $7875 label=CheckProgressionConditions
D $7875 Uses 18 room/condition pairs at 72F8. Condition 6 can set 9CDB to FF and copy the ending text. Full playthrough not verified.
c $792B Code block (provisional classification)
b $7939 Unidentified data
b $7A0E Encoded conversation dictionary
@ $7A0E label=ConversationDictionary
D $7A0E 128 indexed entries, ending at the FF marker at 7C1A. First character of each word has bit 7 set.
b $7F00 Packed room-layout templates
@ $7F00 label=RoomTemplates
D $7F00 38 length-prefixed templates. Terminator at 7FB5; geometry is only partly decoded.
b $8154 Current room identifier
@ $8154 label=CurrentRoomId
D $8154 New-game checkpoint is room 96. Transition routine E650 updates this byte.
b $8200 Player runtime record
@ $8200 label=PlayerRecord
D $8200 32-byte record. Coordinates at offsets 02 and 04; Q-input test changed offset 02 from 72 to 70.
c $9CDF Code block (provisional classification)
b $9CE6 Unidentified data
b $9E00 Verified speech font starts with space
@ $9E00 label=SpeechFont
D $9E00 Space and A-Z occupy 27 glyphs of six bytes each, ending at 9EA1.
b $A01C Special room-transition triples
@ $A01C label=RoomTransitionRemaps
D $A01C 46 triples: current room, proposed adjacent room, replacement room. Terminator at A0A6.
b $D000 Graphics address lookup window
@ $D000 label=GraphicsPointerWindow
D $D000 F07B indexes by twice an 8-bit ID. 208 entry-image slots decode in four formats; 48 are rejected. Runtime graphics may change.
c $E000 Original-tape game entry
@ $E000 label=GameEntry
D $E000 Reference snapshot stops here after the tape loader has unpacked the game.
b $E003 Unidentified data
c $E07A Visit active object records
@ $E07A label=UpdateObjects
D $E07A Walks from 8140 in 16- or 32-byte increments according to flag bit 3; individual behaviours are not all named.
c $E0A5 Code block (provisional classification)
b $E18E Unidentified data
c $E193 Code block (provisional classification)
c $E1AE Code block (provisional classification)
b $E1D5 Unidentified data
c $E1D6 Code block (provisional classification)
c $E220 Code block (provisional classification)
c $E251 Code block (provisional classification)
c $E260 Code block (provisional classification)
c $E26D Code block (provisional classification)
c $E282 Code block (provisional classification)
c $E297 Code block (provisional classification)
c $E2E6 Code block (provisional classification)
c $E2ED Code block (provisional classification)
c $E3DE Code block (provisional classification)
c $E417 Code block (provisional classification)
b $E44A Unidentified data
c $E454 Code block (provisional classification)
c $E48B Code block (provisional classification)
c $E49B Code block (provisional classification)
c $E4A0 Code block (provisional classification)
c $E54E Self-modifying pseudo-random generator
@ $E54E label=NextRandomNibble
D $E54E seed = 21*(seed+1) modulo 256; returns seed high nibble. Seed is the operand at E54F.
c $E562 Initialise game and room
@ $E562 label=InitialiseGame
D $E562 Disables interrupts, sets SP=940C and seeds the generator from R. Enters title/options then room setup.
c $E59B Main gameplay loop
@ $E59B label=GameLoop
D $E59B Polls input, updates projection, redraws, updates actors, delays and checks transitions. Not every call is fully decoded.
c $E5D5 CPU delay adjusted by workload
@ $E5D5 label=FrameDelay
D $E5D5 Subtracts F262 from a mutable target operand at E5DA/E5DB; clamps underflow to zero, then busy-waits.
c $E5F2 Code block (provisional classification)
c $E650 Apply player room transition
@ $E650 label=CheckRoomTransition
D $E650 Reads high four bits of 821E. Adds +16, -16, +1 or -1 to room ID, then applies A01C remaps.
c $E691 Code block (provisional classification)
c $E6BB Code block (provisional classification)
c $E6E0 Code block (provisional classification)
c $E764 Code block (provisional classification)
c $E77F Code block (provisional classification)
c $E7E4 Code block (provisional classification)
c $E7E9 Code block (provisional classification)
c $E7F2 Code block (provisional classification)
c $E87D Code block (provisional classification)
c $E886 Code block (provisional classification)
c $E891 Code block (provisional classification)
b $E899 Unidentified data
c $E89F Code block (provisional classification)
c $E8BD Code block (provisional classification)
b $E8C7 Unidentified data
c $E8CB Code block (provisional classification)
c $E8D9 Code block (provisional classification)
c $E8EF Code block (provisional classification)
c $E900 Code block (provisional classification)
c $E948 Code block (provisional classification)
c $E954 Code block (provisional classification)
b $E973 Unidentified data
c $E97E Code block (provisional classification)
b $E9A2 Unidentified data
c $E9AA Code block (provisional classification)
c $E9B5 Code block (provisional classification)
c $E9D0 Code block (provisional classification)
c $E9EF Code block (provisional classification)
b $EA34 Unidentified data
c $EA3C Code block (provisional classification)
c $EA53 Code block (provisional classification)
b $EA93 Unidentified data
c $EABB Title animation and option selection
@ $EABB label=TitleAndOptions
D $EABB Temporarily changes ED4D from CALL to RET. Runtime self-modification here is intentional.
c $EB49 Code block (provisional classification)
c $EB94 Code block (provisional classification)
c $EBB7 Code block (provisional classification)
c $EBC2 Code block (provisional classification)
b $EBCD Unidentified data
c $EBD5 Code block (provisional classification)
c $EBDB Code block (provisional classification)
c $EBED Code block (provisional classification)
c $EC19 Code block (provisional classification)
c $EC29 Code block (provisional classification)
c $EC44 Code block (provisional classification)
c $EC55 Code block (provisional classification)
c $EC69 Code block (provisional classification)
b $EC8A Encoded title text
@ $EC8A label=IntroText
D $EC8A Nine-byte lines; 03=space and 04..1D=A..Z. The separate conversation dictionary and reply bank are exported in dialogue.json.
c $ED4D Poll and dispatch player controls
@ $ED4D label=PollControls
D $ED4D First opcode is changed to RET during the title sequence, then restored to CALL.
c $EDDA Code block (provisional classification)
c $EDE6 Code block (provisional classification)
c $EED8 Code block (provisional classification)
c $EEE6 Code block (provisional classification)
c $EF13 Read configured input device
@ $EF13 label=ReadControlDevice
D $EF13 Mode operand EF16 selects keyboard, Kempston, Sinclair or cursor-key translation. Not all branches occurred in the replay.
c $EFA8 Code block (provisional classification)
c $EFB5 Code block (provisional classification)
c $EFE6 Beeper output loop
@ $EFE6 label=BeeperEffect
D $EFE6 Writes the Spectrum FE port. Sound effects are not yet catalogued.
c $F000 Project active objects into screen coordinates
@ $F000 label=ProjectObjects
D $F000 Uses object positions and bounds, room offsets and a graphics-address lookup. Full occlusion logic remains incomplete.
c $F06D Code block (provisional classification)
c $F07B Look up graphics address
@ $F07B label=LookupGraphicsAddress
D $F07B Uses A from the alternate AF pair as an 8-bit index into the pointer window at D000; returns BC.
c $F088 Redraw changed screen regions
@ $F088 label=RedrawChangedObjects
D $F088 Walks records from 8100 and consumes their dirty flag. Sprite masks are decoded; full-scene occlusion remains unfinished.
b $F23D Unidentified data
c $F247 Code block (provisional classification)
b $F272 Unidentified data
c $F27C Code block (provisional classification)
c $F29B Decode and composite a sprite into the redraw buffer
@ $F29B label=DrawSpriteToBuffer
D $F29B Four header formats, shared masks and composite strips. 1248 aligned draws match Python across all 208 entry-image sprites, three backgrounds and horizontal reflection.
b $F42E Unidentified data
c $F43C Code block (provisional classification)
c $F4C2 Code block (provisional classification)
c $F509 Code block (provisional classification)
c $F527 Code block (provisional classification)
c $F567 Code block (provisional classification)
c $F582 Code block (provisional classification)
c $F5A0 Code block (provisional classification)
c $F5E6 Code block (provisional classification)
c $F629 Code block (provisional classification)
b $F6C1 Unidentified data
c $F6C6 Code block (provisional classification)
b $F6CA Unidentified data
c $F6CE Code block (provisional classification)
c $F6D9 Code block (provisional classification)
c $F6EE Code block (provisional classification)
c $F700 Code block (provisional classification)
c $F747 Code block (provisional classification)
c $F760 Code block (provisional classification)
c $F763 Code block (provisional classification)
c $F766 Code block (provisional classification)
c $F769 Code block (provisional classification)
c $F76C Code block (provisional classification)
c $F76F Code block (provisional classification)
c $F772 Code block (provisional classification)
b $F775 Unidentified data
c $F7AE Code block (provisional classification)
c $F7B1 Code block (provisional classification)
c $F7B4 Code block (provisional classification)
c $F7B7 Code block (provisional classification)
c $F7BA Code block (provisional classification)
b $F7BD Unidentified data
c $F7F0 Code block (provisional classification)
c $F8CD Code block (provisional classification)
b $F93C Unidentified data
c $F941 Code block (provisional classification)
c $F9AE Code block (provisional classification)
b $F9C7 Unidentified data
c $F9D9 Code block (provisional classification)
b $F9ED Unidentified data
c $F9F9 Code block (provisional classification)
b $FA55 Unidentified data
c $FA58 Code block (provisional classification)
c $FACC Code block (provisional classification)
c $FB09 Code block (provisional classification)
c $FB33 Code block (provisional classification)
c $FB48 Code block (provisional classification)
c $FBAD Code block (provisional classification)
c $FBE1 Code block (provisional classification)
c $FBEE Code block (provisional classification)
b $FC2E Unidentified data
c $FC36 Code block (provisional classification)
c $FCA2 Code block (provisional classification)
c $FCD8 Beeper effect with a mutable read pointer
@ $FCD8 label=SampledBeeperEffect
D $FCD8 Uses pointer operand FCDC and writes its advanced value back at FCFC. The compared TAP differs here by one byte at entry.
b $FD01 Unidentified data
c $FD0F Code block (provisional classification)
c $FD48 Code block (provisional classification)
c $FD8E Code block (provisional classification)
c $FDAE Code block (provisional classification)
c $FDBA Code block (provisional classification)
c $FDC3 Code block (provisional classification)
c $FE03 Code block (provisional classification)
c $FE45 Code block (provisional classification)
c $FE7F Code block (provisional classification)
c $FE84 Code block (provisional classification)
b $FF04 Unidentified data
c $FF90 Code block (provisional classification)
c $FFAE Code block (provisional classification)
b $FFF2 Unidentified data

  ORG $5B00

; Length-prefixed room records
;
; 256 indexed records end at 695F. Indexed records do not establish
; reachability.
RoomRecords:
  DEFB $01,$03,$7F,$00,$03,$BA,$00,$08
  DEFB $B8,$00,$08,$D7,$04,$C6,$02,$03
  DEFB $B9,$00,$08,$B8,$00,$28,$FF,$95
  DEFB $66,$0C,$09,$B8,$01,$00,$06,$A8
  DEFB $00,$00,$00,$09,$BB,$01,$00,$0A
  DEFB $00,$00,$00,$00,$0F,$F1,$20,$0A
  DEFB $00,$BD,$71,$80,$80,$CE,$06,$FF
  DEFB $16,$68,$0C,$08,$9F,$00,$2A,$FF
  DEFB $27,$68,$0C,$0B,$83,$11,$00,$41
  DEFB $74,$4D,$F8,$00,$00,$00,$08,$C0
  DEFB $00,$A8,$FF,$42,$62,$10,$03,$A2
  DEFB $10,$08,$71,$00,$00,$FF,$F0,$66
  DEFB $08,$03,$A3,$10,$03,$92,$00,$0E
  DEFB $E1,$02,$00,$06,$0C,$E1,$00,$00
  DEFB $00,$C3,$00,$00,$00,$03,$A3,$00
  DEFB $08,$A7,$00,$00,$FF,$83,$65,$08
  DEFB $03,$BF,$00,$0D,$EE,$01,$00,$10
  DEFB $01,$00,$00,$00,$FF,$19,$63,$08
  DEFB $03,$C0,$00,$08,$7F,$00,$28,$FF
  DEFB $57,$63,$0C,$03,$B0,$00,$03,$C3
  DEFB $00,$13,$61,$13,$0A,$14,$12,$10
  DEFB $E1,$00,$00,$00,$CB,$00,$00,$00
  DEFB $CB,$00,$00,$00,$0D,$C2,$01,$20
  DEFB $04,$03,$00,$00,$00,$FF,$95,$5F
  DEFB $08,$1B,$EB,$22,$20,$02,$00,$41
  DEFB $74,$50,$04,$00,$00,$00,$C9,$00
  DEFB $00,$00,$B4,$41,$78,$64,$C4,$0E
  DEFB $B1,$6D,$58,$A0,$03,$8D,$00,$03
  DEFB $61,$00,$03,$A5,$10,$03,$D2,$00
  DEFB $03,$E0,$10,$03,$A9,$00,$08,$A8
  DEFB $00,$08,$FF,$95,$5F,$08,$0D,$EC
  DEFB $01,$02,$06,$01,$00,$00,$00,$FF
  DEFB $27,$67,$08,$0E,$D7,$02,$02,$06
  DEFB $06,$A8,$00,$00,$00,$A8,$00,$00
  DEFB $00,$08,$E1,$00,$28,$FF,$57,$63
  DEFB $0C,$08,$FC,$00,$02,$FF,$D2,$5B
  DEFB $06,$03,$8E,$00,$03,$81,$10,$03
  DEFB $82,$10,$03,$A0,$10,$0A,$CA,$00
  DEFB $22,$FF,$B7,$64,$08,$F7,$14,$09
  DEFB $70,$01,$00,$1C,$01,$00,$00,$00
  DEFB $15,$A2,$13,$28,$12,$41,$5C,$BC
  DEFB $14,$E1,$00,$00,$00,$F8,$00,$00
  DEFB $00,$A8,$00,$00,$00,$18,$EB,$23
  DEFB $8A,$02,$00,$0A,$10,$A8,$00,$00
  DEFB $00,$A8,$00,$00,$00,$F5,$00,$00
  DEFB $00,$FF,$5B,$63,$08,$03,$F2,$00
  DEFB $0E,$9D,$02,$00,$12,$10,$F5,$00
  DEFB $00,$00,$F5,$00,$00,$00,$09,$7F
  DEFB $01,$00,$10,$A8,$00,$00,$00,$14
  DEFB $A4,$10,$00,$F9,$6D,$42,$4D,$F9
  DEFB $41,$42,$4D,$B0,$6D,$40,$74,$DA
  DEFB $41,$84,$4D,$09,$E4,$01,$00,$00
  DEFB $01,$00,$00,$00,$0E,$BC,$21,$0A
  DEFB $00,$06,$C9,$00,$00,$00,$FF,$7C
  DEFB $60,$10,$03,$A1,$00,$03,$F1,$00
  DEFB $12,$D0,$21,$02,$00,$41,$52,$5A
  DEFB $C2,$00,$00,$00,$C2,$16,$FF,$8D
  DEFB $5E,$0A,$0E,$E5,$02,$08,$0E,$1A
  DEFB $01,$00,$00,$00,$CA,$00,$00,$00
  DEFB $43,$AB,$47,$00,$AA,$A0,$41,$84
  DEFB $84,$41,$68,$78,$41,$76,$78,$41
  DEFB $A8,$69,$41,$9E,$64,$41,$76,$69
  DEFB $41,$9C,$59,$00,$00,$00,$00,$C2
  DEFB $00,$00,$00,$EF,$00,$00,$00,$F0
  DEFB $00,$00,$00,$EF,$00,$00,$00,$F0
  DEFB $00,$00,$00,$F0,$00,$00,$00,$DD
  DEFB $41,$54,$98,$FF,$91,$5E,$06,$FF
  DEFB $27,$68,$08,$10,$E2,$00,$2A,$DD
  DEFB $41,$50,$8C,$DD,$41,$64,$8C,$DD
  DEFB $41,$78,$8C,$08,$C7,$00,$00,$FF
  DEFB $83,$65,$08,$13,$9D,$03,$2A,$1C
  DEFB $0C,$14,$A8,$00,$00,$00,$A8,$00
  DEFB $00,$00,$A8,$00,$00,$00,$03,$E9
  DEFB $00,$14,$8E,$02,$88,$06,$00,$01
  DEFB $00,$00,$00,$F0,$00,$00,$00,$BE
  DEFB $12,$B4,$41,$96,$96,$03,$B2,$00
  DEFB $0E,$C1,$12,$02,$12,$06,$E1,$00
  DEFB $00,$00,$E1,$00,$00,$00,$08,$B7
  DEFB $00,$01,$B1,$81,$76,$BE,$09,$C5
  DEFB $11,$02,$0A,$01,$00,$00,$00,$03
  DEFB $63,$10,$0E,$84,$12,$02,$10,$1C
  DEFB $F5,$00,$00,$00,$F5,$00,$00,$00
  DEFB $19,$CC,$22,$22,$00,$06,$08,$01
  DEFB $00,$00,$00,$05,$00,$00,$00,$CD
  DEFB $59,$87,$BC,$B2,$65,$40,$8C,$D0
  DEFB $14,$09,$AB,$01,$00,$1A,$02,$00
  DEFB $00,$00,$22,$CD,$21,$A0,$02,$06
  DEFB $01,$00,$00,$00,$D6,$5D,$48,$9A
  DEFB $EE,$67,$62,$B0,$EE,$67,$80,$B0
  DEFB $EE,$67,$9E,$B0,$BE,$41,$47,$6E
  DEFB $BE,$41,$47,$9A,$16,$AB,$02,$08
  DEFB $41,$45,$4E,$41,$4E,$96,$CA,$00
  DEFB $00,$00,$CA,$00,$00,$00,$CE,$61
  DEFB $78,$6C,$1E,$6F,$42,$08,$22,$08
  DEFB $06,$41,$54,$74,$05,$00,$00,$00
  DEFB $C2,$00,$00,$00,$F9,$6B,$40,$8C
  DEFB $AF,$41,$44,$6C,$FF,$5D,$67,$18
  DEFB $20,$8B,$21,$82,$02,$41,$74,$96
  DEFB $04,$00,$00,$00,$C5,$41,$45,$97
  DEFB $D4,$57,$46,$99,$EE,$69,$63,$A0
  DEFB $EE,$69,$93,$A0,$FF,$16,$68,$08
  DEFB $09,$C7,$01,$00,$12,$04,$00,$00
  DEFB $00,$18,$CD,$23,$00,$00,$0C,$18
  DEFB $14,$01,$00,$00,$00,$01,$00,$00
  DEFB $00,$01,$00,$00,$00,$FF,$15,$63
  DEFB $08,$16,$E4,$02,$28,$1A,$41,$70
  DEFB $70,$04,$00,$00,$00,$C9,$00,$00
  DEFB $00,$CB,$41,$48,$A6,$B4,$1C,$09
  DEFB $FC,$01,$00,$02,$E1,$00,$00,$00
  DEFB $08,$9F,$00,$2A,$FF,$27,$68,$0C
  DEFB $33,$D0,$43,$CA,$80,$0A,$14,$79
  DEFB $78,$78,$41,$B1,$5F,$00,$00,$00
  DEFB $00,$D0,$00,$00,$00,$C2,$00,$00
  DEFB $00,$F1,$67,$57,$9D,$FA,$5D,$42
  DEFB $6D,$EF,$0E,$BD,$5F,$51,$4B,$E4
  DEFB $41,$93,$9A,$E3,$41,$A7,$9A,$E2
  DEFB $A1,$A7,$9A,$13,$83,$01,$98,$06
  DEFB $04,$00,$00,$00,$B7,$41,$4D,$AA
  DEFB $D9,$1C,$AF,$41,$A3,$A7,$03,$C0
  DEFB $00,$12,$ED,$21,$80,$02,$00,$01
  DEFB $00,$00,$00,$FF,$0A,$62,$08,$FF
  DEFB $35,$63,$08,$0D,$83,$01,$00,$00
  DEFB $04,$00,$00,$00,$FF,$56,$5F,$0A
  DEFB $09,$90,$20,$20,$08,$FF,$0A,$62
  DEFB $18,$2D,$E2,$24,$A0,$08,$41,$64
  DEFB $8C,$41,$62,$7E,$41,$85,$98,$41
  DEFB $82,$7F,$C3,$00,$00,$00,$C3,$00
  DEFB $00,$00,$C3,$00,$00,$00,$C5,$00
  DEFB $00,$00,$B2,$69,$40,$5A,$CD,$63
  DEFB $84,$BD,$FF,$14,$5E,$08,$23,$CC
  DEFB $22,$02,$0A,$41,$5B,$A5,$41,$84
  DEFB $58,$C9,$00,$00,$00,$C9,$00,$00
  DEFB $00,$B4,$41,$4F,$A0,$E0,$5F,$50
  DEFB $9C,$B4,$41,$8C,$64,$D2,$71,$89
  DEFB $BF,$0D,$E3,$01,$08,$06,$04,$00
  DEFB $00,$00,$BF,$41,$58,$AA,$22,$9D
  DEFB $23,$2A,$00,$41,$62,$96,$41,$82
  DEFB $96,$10,$E1,$00,$00,$00,$E1,$00
  DEFB $00,$00,$E1,$00,$00,$00,$F7,$41
  DEFB $74,$84,$F7,$41,$7C,$64,$F7,$18
  DEFB $31,$E9,$43,$22,$28,$02,$06,$41
  DEFB $88,$96,$41,$8C,$6E,$01,$00,$00
  DEFB $00,$C2,$00,$00,$00,$C2,$00,$00
  DEFB $00,$FC,$41,$5A,$60,$FC,$41,$5A
  DEFB $8C,$B2,$73,$5B,$B0,$D3,$73,$86
  DEFB $B0,$C0,$41,$96,$96,$C0,$41,$8C
  DEFB $5A,$0C,$DE,$00,$08,$DA,$41,$88
  DEFB $70,$DA,$41,$88,$8E,$08,$E1,$00
  DEFB $2A,$FF,$27,$68,$0C,$15,$C2,$22
  DEFB $00,$00,$0E,$41,$96,$74,$01,$00
  DEFB $00,$00,$01,$00,$00,$00,$FF,$1B
  DEFB $67,$0C,$03,$A4,$00,$0E,$C3,$02
  DEFB $08,$12,$00,$02,$00,$00,$00,$05
  DEFB $00,$00,$00,$22,$E9,$40,$02,$0C
  DEFB $00,$CD,$5F,$73,$AC,$C7,$55,$45
  DEFB $79,$C8,$41,$45,$79,$C6,$69,$45
  DEFB $79,$E0,$41,$45,$96,$D2,$67,$40
  DEFB $5A,$FF,$FB,$68,$18,$08,$DD,$00
  DEFB $00,$C7,$63,$44,$82,$0E,$B0,$02
  DEFB $08,$06,$12,$F5,$00,$00,$00,$F5
  DEFB $00,$00,$00,$03,$C0,$10,$14,$CD
  DEFB $42,$2A,$00,$00,$06,$1C,$C3,$00
  DEFB $00,$00,$C5,$00,$00,$00,$FF,$1D
  DEFB $64,$10,$12,$F7,$21,$2A,$00,$06
  DEFB $04,$00,$00,$00,$FF,$27,$68,$08
  DEFB $FF,$BC,$65,$0C,$03,$F1,$00,$1D
  DEFB $90,$22,$0A,$00,$41,$80,$9F,$06
  DEFB $A9,$00,$00,$00,$DF,$00,$00,$00
  DEFB $F1,$73,$42,$70,$F2,$73,$42,$88
  DEFB $F2,$75,$42,$57,$0D,$BC,$01,$00
  DEFB $0E,$01,$00,$00,$00,$FF,$C0,$65
  DEFB $0C,$0A,$61,$10,$00,$C4,$0E,$CE
  DEFB $41,$52,$74,$29,$E4,$22,$22,$02
  DEFB $06,$41,$64,$50,$01,$00,$00,$00
  DEFB $F0,$00,$00,$00,$DC,$71,$5C,$A8
  DEFB $C4,$41,$46,$9A,$C4,$41,$5B,$AA
  DEFB $B4,$41,$4D,$52,$B5,$49,$9F,$50
  DEFB $B5,$49,$9F,$78,$03,$C6,$00,$03
  DEFB $C4,$00,$03,$D1,$00,$09,$92,$01
  DEFB $00,$08,$03,$00,$00,$00,$37,$8D
  DEFB $28,$02,$00,$06,$12,$41,$96,$80
  DEFB $71,$96,$80,$9D,$96,$80,$1A,$6D
  DEFB $80,$5A,$95,$80,$5A,$01,$00,$00
  DEFB $00,$01,$00,$00,$00,$F7,$00,$00
  DEFB $00,$F7,$00,$00,$00,$F7,$00,$00
  DEFB $00,$F7,$00,$00,$00,$F7,$00,$00
  DEFB $00,$F7,$00,$00,$00,$03,$7F,$00
  DEFB $08,$ED,$00,$08,$FF,$78,$60,$0C
  DEFB $03,$A5,$10,$09,$EA,$01,$00,$1A
  DEFB $01,$00,$00,$00,$12,$BF,$02,$02
  DEFB $06,$06,$A8,$00,$00,$00,$A8,$00
  DEFB $00,$00,$B9,$5D,$42,$5A,$08,$A1
  DEFB $10,$00,$FF,$FC,$5D,$08,$0B,$60
  DEFB $11,$02,$6F,$64,$82,$F5,$00,$00
  DEFB $00,$08,$9D,$00,$00,$FF,$5D,$60
  DEFB $06,$03,$A0,$00,$0E,$BF,$21,$02
  DEFB $00,$0A,$C0,$00,$00,$00,$FF,$8B
  DEFB $5C,$10,$0F,$A9,$20,$0A,$0A,$FF
  DEFB $2B,$68,$10,$CE,$61,$81,$A8,$CE
  DEFB $06,$08,$DE,$00,$02,$FB,$43,$41
  DEFB $A0,$12,$85,$21,$A8,$02,$0E,$04
  DEFB $00,$00,$00,$FF,$27,$68,$0C,$B0
  DEFB $6F,$64,$6F,$0F,$80,$11,$00,$41
  DEFB $50,$74,$F8,$00,$00,$00,$B9,$69
  DEFB $42,$8C,$03,$63,$10,$03,$DF,$00
  DEFB $0E,$8F,$02,$00,$12,$06,$F8,$00
  DEFB $00,$00,$F8,$00,$00,$00,$2A,$AC
  DEFB $65,$22,$AA,$0A,$02,$06,$0E,$41
  DEFB $5A,$90,$41,$90,$5A,$41,$88,$96
  DEFB $09,$00,$00,$00,$0A,$00,$00,$00
  DEFB $0B,$00,$00,$00,$08,$00,$00,$00
  DEFB $0C,$00,$00,$00,$FF,$46,$62,$20
  DEFB $03,$91,$00,$03,$E7,$00,$1C,$DD
  DEFB $23,$22,$00,$12,$14,$18,$01,$00
  DEFB $00,$00,$03,$00,$00,$00,$02,$00
  DEFB $00,$00,$FA,$5D,$42,$6C,$FA,$5D
  DEFB $42,$9C,$03,$80,$10,$2B,$AD,$41
  DEFB $80,$68,$02,$06,$04,$00,$00,$00
  DEFB $D2,$6D,$40,$5B,$B0,$6D,$40,$82
  DEFB $B2,$6D,$79,$B0,$C5,$41,$52,$9C
  DEFB $D0,$59,$54,$9B,$C5,$41,$88,$78
  DEFB $FD,$5F,$8C,$74,$D3,$6D,$9C,$B0
  DEFB $10,$FC,$02,$08,$1C,$41,$5A,$8C
  DEFB $CC,$00,$00,$00,$CC,$00,$00,$00
  DEFB $22,$70,$21,$82,$20,$06,$04,$00
  DEFB $00,$00,$D8,$6B,$40,$8A,$EE,$71
  DEFB $43,$54,$F1,$71,$54,$A0,$D6,$5D
  DEFB $47,$61,$BE,$41,$46,$63,$F8,$41
  DEFB $9A,$9D,$44,$82,$63,$80,$A0,$2A
  DEFB $08,$00,$10,$41,$BC,$80,$DF,$00
  DEFB $00,$00,$CC,$00,$00,$00,$A9,$00
  DEFB $00,$00,$CD,$63,$7E,$BD,$F8,$41
  DEFB $42,$64,$F8,$41,$42,$98,$BE,$41
  DEFB $60,$BB,$BE,$41,$8E,$BB,$D1,$5D
  DEFB $65,$B8,$D0,$5D,$93,$B7,$DA,$41
  DEFB $57,$48,$DA,$41,$48,$48,$DA,$41
  DEFB $B4,$47,$DA,$41,$A0,$46,$03,$B1
  DEFB $00,$0C,$C7,$00,$0A,$FB,$41,$42
  DEFB $5A,$FB,$41,$42,$82,$17,$84,$13
  DEFB $20,$04,$06,$00,$07,$00,$00,$00
  DEFB $01,$00,$00,$00,$C2,$00,$00,$00
  DEFB $FA,$5D,$42,$58,$10,$9D,$00,$00
  DEFB $D8,$65,$44,$96,$B9,$65,$42,$64
  DEFB $BE,$41,$45,$AA,$0D,$AE,$01,$08
  DEFB $00,$02,$00,$00,$00,$FF,$D2,$5B
  DEFB $06,$09,$E1,$30,$AA,$00,$FF,$D0
  DEFB $63,$16,$0D,$8D,$01,$02,$06,$C0
  DEFB $00,$00,$00,$FF,$15,$63,$0C,$09
  DEFB $A0,$11,$00,$12,$03,$00,$00,$00
  DEFB $09,$E4,$11,$00,$1C,$01,$00,$00
  DEFB $00,$03,$E6,$00,$12,$AE,$21,$A0
  DEFB $0A,$06,$01,$00,$00,$00,$FA,$5D
  DEFB $42,$6C,$FF,$D0,$63,$16,$03,$D2
  DEFB $00,$54,$E0,$84,$22,$08,$A8,$82
  DEFB $02,$41,$79,$B0,$41,$60,$61,$41
  DEFB $6B,$7A,$41,$A2,$52,$C9,$00,$00
  DEFB $00,$CB,$00,$00,$00,$CB,$00,$00
  DEFB $00,$F0,$00,$00,$00,$D0,$5D,$48
  DEFB $80,$DE,$71,$A3,$B8,$FA,$5D,$42
  DEFB $9C,$FA,$5D,$42,$6C,$B3,$41,$8A
  DEFB $4E,$B3,$41,$75,$9D,$C4,$41,$A3
  DEFB $B8,$DA,$41,$47,$B7,$FF,$56,$62
  DEFB $08,$BE,$41,$46,$85,$B2,$71,$66
  DEFB $BF,$D2,$71,$85,$BF,$26,$A1,$23
  DEFB $28,$0A,$41,$64,$5C,$41,$8C,$6E
  DEFB $41,$7C,$60,$CC,$00,$00,$00,$CC
  DEFB $00,$00,$00,$C5,$00,$00,$00,$D9
  DEFB $41,$B9,$47,$B5,$49,$9E,$42,$B5
  DEFB $49,$68,$42,$4D,$C2,$66,$0A,$A8
  DEFB $28,$00,$41,$7A,$91,$41,$85,$91
  DEFB $41,$64,$68,$41,$64,$78,$41,$82
  DEFB $68,$41,$82,$72,$CB,$00,$00,$00
  DEFB $CB,$00,$00,$00,$C3,$00,$00,$00
  DEFB $C3,$00,$00,$00,$C5,$00,$00,$00
  DEFB $C5,$00,$00,$00,$BF,$41,$5B,$B9
  DEFB $C7,$5D,$5D,$BA,$BF,$41,$45,$51
  DEFB $FA,$5D,$99,$BD,$D4,$41,$B8,$B7
  DEFB $F9,$6B,$41,$A7,$B0,$6F,$40,$56
  DEFB $36,$E4,$44,$AA,$AA,$00,$10,$41
  DEFB $90,$96,$41,$58,$A0,$41,$64,$A0
  DEFB $01,$00,$00,$00,$C2,$00,$00,$00
  DEFB $C2,$00,$00,$00,$C2,$00,$00,$00
  DEFB $F0,$16,$F0,$41,$50,$46,$F0,$41
  DEFB $5A,$46,$F0,$41,$64,$46,$F0,$41
  DEFB $96,$84,$F0,$41,$96,$74,$0C,$85
  DEFB $00,$0A,$B9,$65,$60,$6E,$B9,$65
  DEFB $96,$6E,$0C,$C6,$00,$00,$B9,$6D
  DEFB $42,$A0,$A7,$41,$46,$77,$15,$D7
  DEFB $03,$20,$12,$06,$41,$80,$90,$E1
  DEFB $00,$00,$00,$E1,$00,$00,$00,$E1
  DEFB $00,$00,$00,$1A,$CD,$21,$0A,$00
  DEFB $06,$04,$00,$00,$00,$CD,$59,$80
  DEFB $B0,$FF,$91,$5E,$06,$FF,$BA,$61
  DEFB $08,$FF,$1A,$68,$08,$08,$A3,$00
  DEFB $00,$FF,$3E,$62,$08,$03,$CB,$00
  DEFB $08,$A4,$10,$00,$B9,$5D,$42,$58
  DEFB $09,$E2,$01,$00,$06,$01,$00,$00
  DEFB $00,$03,$C5,$10,$11,$FE,$01,$AA
  DEFB $04,$07,$00,$00,$00,$FB,$41,$42
  DEFB $6E,$FF,$6D,$62,$08,$0D,$82,$20
  DEFB $0A,$02,$FF,$AD,$68,$06,$FF,$D4
  DEFB $67,$06,$26,$AC,$25,$00,$02,$06
  DEFB $12,$0E,$41,$5A,$90,$41,$74,$5A
  DEFB $09,$00,$00,$00,$09,$00,$00,$00
  DEFB $0B,$00,$00,$00,$09,$00,$00,$00
  DEFB $C7,$00,$00,$00,$DA,$41,$96,$96
  DEFB $08,$8B,$00,$00,$FF,$F0,$66,$08
  DEFB $08,$E5,$00,$AA,$FF,$D0,$63,$0E
  DEFB $09,$C5,$11,$00,$12,$01,$00,$00
  DEFB $00,$03,$E3,$10,$03,$A1,$00,$10
  DEFB $C7,$00,$08,$B9,$6D,$42,$65,$D7
  DEFB $41,$48,$96,$D7,$41,$47,$A6,$03
  DEFB $D2,$00,$06,$BF,$00,$02,$C0,$0E
  DEFB $0E,$7D,$02,$08,$1C,$18,$A8,$00
  DEFB $00,$00,$DA,$00,$00,$00,$03,$CF
  DEFB $00,$03,$A1,$10,$1C,$85,$04,$80
  DEFB $12,$41,$90,$5A,$41,$64,$4D,$0C
  DEFB $F8,$00,$00,$00,$F8,$00,$00,$00
  DEFB $F7,$00,$00,$00,$F7,$00,$00,$00
  DEFB $0E,$71,$02,$0A,$06,$12,$E1,$00
  DEFB $00,$00,$E1,$00,$00,$00,$11,$E8
  DEFB $20,$82,$02,$D7,$41,$50,$8C,$D7
  DEFB $41,$54,$78,$FF,$95,$66,$0C,$09
  DEFB $65,$01,$00,$08,$F8,$00,$00,$00
  DEFB $08,$60,$10,$20,$FF,$D4,$67,$06
  DEFB $13,$CF,$03,$2A,$0E,$06,$14,$01
  DEFB $00,$00,$00,$01,$00,$00,$00,$01
  DEFB $00,$00,$00,$0B,$61,$01,$00,$51
  DEFB $82,$64,$F5,$00,$00,$00,$0D,$A2
  DEFB $11,$20,$12,$01,$00,$00,$00,$FF
  DEFB $95,$5F,$08,$1A,$D7,$21,$8A,$08
  DEFB $1C,$F7,$00,$00,$00,$DA,$41,$98
  DEFB $78,$DA,$41,$A9,$78,$A7,$41,$49
  DEFB $B7,$FF,$61,$67,$0C,$12,$80,$12
  DEFB $08,$0E,$10,$01,$00,$00,$00,$01
  DEFB $00,$00,$00,$D3,$6D,$40,$84,$0C
  DEFB $C7,$00,$00,$B9,$6D,$42,$A0,$B9
  DEFB $6D,$42,$5A,$0B,$BD,$01,$00,$41
  DEFB $60,$46,$A9,$00,$00,$00,$12,$ED
  DEFB $02,$02,$0E,$00,$01,$00,$00,$00
  DEFB $01,$00,$00,$00,$CE,$41,$64,$A0
  DEFB $24,$DC,$23,$08,$00,$0C,$12,$1A
  DEFB $F8,$00,$00,$00,$F8,$00,$00,$00
  DEFB $F8,$00,$00,$00,$F7,$41,$58,$AA
  DEFB $F7,$5D,$62,$AA,$F7,$41,$68,$AA
  DEFB $F7,$41,$60,$A3,$03,$FD,$00,$03
  DEFB $FF,$00,$03,$F0,$00,$0E,$C2,$21
  DEFB $28,$00,$10,$02,$00,$00,$00,$FF
  DEFB $49,$67,$10,$08,$DF,$00,$0A,$FF
  DEFB $29,$63,$08,$03,$84,$10,$11,$C2
  DEFB $20,$2A,$02,$B9,$5D,$66,$BD,$B9
  DEFB $5D,$98,$BD,$FF,$74,$60,$10,$0C
  DEFB $D7,$00,$88,$FF,$D6,$67,$04,$FF
  DEFB $DC,$61,$08,$12,$CC,$21,$08,$20
  DEFB $06,$04,$00,$00,$00,$FF,$06,$5F
  DEFB $08,$FF,$5A,$62,$0C,$2E,$9C,$23
  DEFB $22,$2A,$41,$7A,$6E,$41,$64,$74
  DEFB $41,$78,$8C,$C5,$00,$00,$00,$CB
  DEFB $00,$00,$00,$CB,$00,$00,$00,$D8
  DEFB $6D,$45,$8C,$D2,$6D,$6E,$B0,$C5
  DEFB $41,$98,$A6,$D1,$55,$99,$A5,$D9
  DEFB $41,$88,$46,$1D,$AF,$03,$80,$57
  DEFB $4D,$75,$65,$4D,$8C,$73,$4D,$A0
  DEFB $CC,$00,$00,$00,$CC,$00,$00,$00
  DEFB $CC,$00,$00,$00,$D9,$41,$96,$4C
  DEFB $22,$BC,$23,$80,$02,$41,$64,$96
  DEFB $5D,$64,$96,$79,$64,$96,$F7,$00
  DEFB $00,$00,$F7,$00,$00,$00,$F7,$00
  DEFB $00,$00,$CE,$41,$8C,$A6,$CE,$41
  DEFB $6E,$A6,$17,$C7,$01,$A0,$81,$64
  DEFB $64,$F7,$00,$00,$00,$F7,$41,$87
  DEFB $5A,$F7,$41,$86,$78,$F7,$41,$8A
  DEFB $6C,$03,$CF,$00,$0D,$CC,$20,$8A
  DEFB $00,$FF,$49,$67,$0C,$FF,$65,$67
  DEFB $0C,$09,$62,$11,$02,$12,$01,$00
  DEFB $00,$00,$03,$FC,$00,$09,$CF,$01
  DEFB $00,$10,$01,$00,$00,$00,$09,$E3
  DEFB $01,$00,$00,$01,$00,$00,$00,$08
  DEFB $C0,$00,$2A,$FF,$A5,$68,$0A,$03
  DEFB $A3,$00,$03,$EE,$00,$1F,$BF,$22
  DEFB $00,$02,$41,$96,$4D,$41,$96,$64
  DEFB $01,$00,$00,$00,$C9,$00,$00,$00
  DEFB $B4,$41,$84,$50,$FA,$5D,$42,$5A
  DEFB $F2,$61,$80,$8C,$09,$92,$01,$00
  DEFB $16,$01,$00,$00,$00,$0A,$D0,$00
  DEFB $00,$F4,$0E,$F4,$0C,$F4,$18,$20
  DEFB $AC,$21,$00,$00,$73,$90,$B2,$C7
  DEFB $00,$00,$00,$C4,$41,$77,$4E,$C4
  DEFB $41,$84,$80,$C4,$41,$90,$B2,$C4
  DEFB $41,$7E,$67,$C4,$41,$8A,$99,$46
  DEFB $C2,$63,$88,$02,$22,$08,$06,$41
  DEFB $AB,$46,$41,$B7,$5A,$01,$00,$00
  DEFB $00,$F0,$00,$00,$00,$F0,$00,$00
  DEFB $00,$EF,$41,$A9,$B4,$FA,$5D,$A5
  DEFB $BD,$F0,$41,$BB,$B3,$DD,$41,$46
  DEFB $53,$EF,$41,$AE,$53,$FC,$41,$58
  DEFB $AA,$DA,$41,$8B,$B6,$DA,$41,$8B
  DEFB $A8,$DA,$41,$8B,$9C,$F9,$6B,$40
  DEFB $A7,$F9,$6B,$5B,$BC,$0D,$E5,$01
  DEFB $A8,$0E,$03,$00,$00,$00,$FF,$27
  DEFB $68,$0C,$08,$C6,$00,$00,$F7,$41
  DEFB $49,$78,$03,$89,$00,$1B,$A0,$20
  DEFB $00,$20,$CC,$41,$5A,$75,$CC,$02
  DEFB $CC,$41,$5A,$8B,$CC,$41,$5A,$96
  DEFB $FF,$15,$63,$08,$B1,$73,$5A,$BF
  DEFB $09,$E2,$20,$8A,$02,$FF,$94,$63
  DEFB $18,$03,$80,$10,$03,$92,$00,$03
  DEFB $8F,$00,$03,$60,$10,$03,$CF,$00
  DEFB $03,$C3,$00,$17,$BC,$22,$08,$02
  DEFB $06,$41,$5F,$47,$01,$00,$00,$00
  DEFB $A9,$00,$00,$00,$DA,$0E,$DA,$12
  DEFB $DA,$1C,$03,$A1,$10,$03,$9C,$00
  DEFB $09,$C0,$20,$80,$0A,$FF,$15,$63
  DEFB $18,$03,$61,$00,$09,$C0,$11,$00
  DEFB $1C,$A9,$00,$00,$00,$1D,$C8,$20
  DEFB $B9,$22,$D3,$59,$70,$C0,$D3,$71
  DEFB $70,$C0,$F8,$41,$46,$B2,$D4,$41
  DEFB $46,$86,$FF,$0B,$65,$08,$FF,$B7
  DEFB $64,$08,$10,$A1,$00,$00,$D9,$41
  DEFB $4B,$46,$D9,$41,$78,$46,$D9,$41
  DEFB $AF,$46,$19,$93,$20,$2A,$00,$B5
  DEFB $49,$82,$42,$B5,$49,$A0,$42,$B5
  DEFB $49,$64,$42,$B4,$41,$96,$55,$CE
  DEFB $41,$49,$8C,$10,$F1,$00,$0A,$B9
  DEFB $69,$6A,$42,$B9,$69,$94,$42,$B9
  DEFB $69,$BD,$70,$08,$EF,$00,$00,$FF
  DEFB $15,$63,$0C,$03,$A5,$10,$03,$81
  DEFB $10,$03,$85,$10,$09,$E3,$11,$02
  DEFB $16,$03,$00,$00,$00,$03,$B2,$00
  DEFB $03,$61,$00,$15,$A5,$03,$00,$41
  DEFB $46,$5F,$12,$08,$A9,$00,$00,$00
  DEFB $F5,$00,$00,$00,$F5,$00,$00,$00
  DEFB $33,$62,$45,$00,$AA,$02,$12,$41
  DEFB $5A,$B4,$41,$B4,$B4,$41,$B4,$5A
  DEFB $04,$01,$00,$00,$00,$01,$00,$00
  DEFB $00,$01,$00,$00,$00,$01,$00,$00
  DEFB $00,$C9,$00,$00,$00,$B9,$69,$64
  DEFB $BD,$B9,$69,$90,$BD,$DA,$06,$D9
  DEFB $41,$AC,$80,$09,$81,$01,$00,$10
  DEFB $E1,$00,$00,$00,$0C,$C2,$00,$0A
  DEFB $AF,$41,$50,$A0,$AF,$41,$82,$A0
  DEFB $03,$E1,$10,$03,$A5,$10,$19,$76
  DEFB $81,$00,$00,$00,$00,$00,$12,$0C
  DEFB $00,$00,$00,$FF,$F3,$68,$3C,$AF
  DEFB $41,$4A,$90,$D6,$73,$48,$98,$58
  DEFB $74,$80,$00,$00,$00,$00,$00,$F0
  DEFB $41,$7A,$AE,$F0,$41,$66,$5C,$F0
  DEFB $41,$7A,$5C,$F0,$41,$7A,$6E,$F0
  DEFB $41,$7A,$80,$F0,$41,$7A,$9C,$F0
  DEFB $41,$8E,$5C,$F0,$41,$8E,$6E,$F0
  DEFB $41,$8E,$80,$F0,$41,$8E,$9C,$F0
  DEFB $41,$8E,$AE,$F0,$41,$A2,$5C,$F0
  DEFB $41,$A2,$6E,$F0,$41,$A2,$80,$F0
  DEFB $41,$A2,$9C,$F0,$41,$A2,$AE,$F0
  DEFB $41,$66,$6E,$F0,$41,$66,$80,$F0
  DEFB $41,$66,$9C,$F0,$41,$66,$AE,$12
  DEFB $75,$A1,$00,$00,$00,$00,$00,$00
  DEFB $12,$03,$00,$00,$00,$FF,$EF,$68
  DEFB $50,$0E,$8E,$02,$00,$14,$00,$03
  DEFB $00,$00,$00,$03,$00,$00,$00,$00
  DEFB $71,$0A,$29,$AF,$FF,$E3,$E4,$E5
  DEFB $FF,$FF,$0B,$2A,$B7,$C4,$FF,$AE
  DEFB $EF,$F4,$F5,$A8,$F8,$A9,$FF,$83
  DEFB $84,$85,$88,$8A,$8C,$64,$66,$68
  DEFB $69,$6C,$6D,$6F,$FF,$0C,$11,$18
  DEFB $AD,$17,$FF,$DC,$B6,$FF,$BD,$FF
  DEFB $FF,$DA,$00,$00,$00,$00,$00,$00
  DEFB $FF,$E3,$E4,$E5,$FF,$FF,$EE,$FF
  DEFB $71,$AE,$F0,$F1,$F8,$A9,$FD,$FE
  DEFB $0A,$29,$C0,$FC,$FF,$C3,$CB,$CC
  DEFB $D0,$D2,$D3,$D4,$D7,$D9,$DD,$F2
  DEFB $FF,$0C,$17,$11,$18,$B9,$C4,$D5
  DEFB $D6,$E0,$E1,$F4,$B7,$F9,$BA,$BD
  DEFB $F5,$A8,$AD,$A7,$FF,$64,$66,$68
  DEFB $69,$6C,$6D,$6F,$DB,$8A,$8C,$DF
  DEFB $B1,$B2,$B3,$B4,$B5,$AF,$83,$84
  DEFB $85,$BE,$BF,$BC,$D8,$88,$FF,$CD
  DEFB $EF,$BB,$FF,$C5,$F6,$FF,$0D,$16
  DEFB $1D,$1E,$2B,$2C,$30,$FF,$FF,$FF
  DEFB $DA,$00,$76,$1B,$03,$13,$00,$3E
  DEFB $F3,$00,$00,$00,$00,$00,$98,$44
  DEFB $57,$30,$06,$A6,$00,$00,$00,$00
  DEFB $00,$8A,$80,$80,$20,$00,$D5,$00
  DEFB $00,$00,$00,$00,$8A,$80,$80,$20
  DEFB $00,$F4,$00,$00,$00,$00,$00,$FE
  DEFB $BA,$BA,$20,$00,$FD,$00,$00,$00
  DEFB $00,$00,$D9,$4A,$B8,$20,$00,$F3
  DEFB $00,$00,$00,$00,$00,$D8,$90,$B2
  DEFB $5A,$06,$F4,$00,$00,$00,$00,$00
  DEFB $D7,$4C,$66,$20,$00,$F3,$00,$00
  DEFB $00,$00,$00,$C5,$56,$B6,$20,$06
  DEFB $D5,$00,$00,$00,$00,$00,$E8,$80
  DEFB $80,$20,$00,$F3,$00,$00,$00,$00
  DEFB $00,$74,$A0,$50,$63,$06,$F6,$00
  DEFB $00,$00,$00,$00,$D5,$88,$46,$40
  DEFB $00,$A6,$00,$00,$00,$00,$00,$AD
  DEFB $4E,$4F,$50,$00,$A6,$00,$00,$00
  DEFB $00,$00,$BE,$62,$AA,$52,$00,$A6
  DEFB $00,$00,$00,$00,$00,$3D,$6A,$6B
  DEFB $50,$00,$A6,$00,$00,$00,$00,$00
  DEFB $3D,$8C,$8C,$4B,$00,$F4,$00,$00
  DEFB $00,$00,$00,$B2,$B4,$50,$20,$00
  DEFB $F3,$00,$00,$00,$00,$00,$60,$50
  DEFB $A0,$20,$06,$A6,$00,$00,$00,$00
  DEFB $00,$31,$5A,$96,$50,$00,$F3,$00
  DEFB $00,$00,$00,$00,$08,$87,$88,$20
  DEFB $06,$F3,$00,$00,$00,$00,$00,$7A
  DEFB $85,$A4,$58,$06,$FD,$00,$00,$00
  DEFB $00,$00,$5A,$93,$93,$50,$00,$F4
  DEFB $00,$00,$00,$00,$00,$48,$7C,$6E
  DEFB $4F,$00,$A6,$00,$00,$00,$00,$00
  DEFB $86,$89,$77,$4D,$00,$13,$00,$3E

; Build current room from packed records
;
; Reads current room ID at 8154; selects a record at 5B00 and a template at
; 7F00.
LoadRoom:
  LD HL,$8220
  PUSH HL
  LD DE,$8221
  LD BC,$01E0
  LD (HL),$00
  LDIR
  POP IX
  LD A,(CurrentRoomId)
  LD HL,RoomRecords
  CALL FindLengthPrefixedRecord
  PUSH HL
  PUSH BC
  LD B,A
  RLCA
  RLCA
  RLCA
  AND $07
  LD ($6F5C),A
  LD A,B
  AND $1F
  INC HL
  BIT 4,(HL)
  JR Z,LoadRoom_0
  XOR $20
LoadRoom_0:
  LD HL,RoomTemplates
  CALL FindLengthPrefixedRecord
  AND $0F
  LD ($F1B5),A
  INC HL
  DEC B
  LD A,(HL)
  AND $0F
  PUSH HL
  ADD A,A
  ADD A,A
  LD E,A
  LD HL,$7FC0
  ADD HL,DE
  LD A,(HL)
  LD ($F049),A
  INC HL
  LD A,(CurrentRoomId)
  CP $FC
  LD A,$02
  JR NC,LoadRoom_1
  XOR A
LoadRoom_1:
  ADD A,(HL)
  LD ($F058),A
  INC HL
  LD A,(HL)
  LD ($6B9A),A
  INC HL
  LD A,(HL)
  LD ($6BAE),A
  POP HL
  LD A,(HL)
  RRCA
  RRCA
  RRCA
  RRCA
  AND $07
  ADD A,$E9
  EX AF,AF'
  LD A,$01
  BIT 7,(HL)
  EXX
  LD HL,$843D
  JR NZ,LoadRoom_2
  LD HL,$844F
LoadRoom_2:
  LD ($F1CD),HL
  CALL LookupGraphicsAddress
  INC BC
  LD ($F1D2),BC
  INC BC
  LD ($6C35),BC
  EX AF,AF'
  LD ($F1D5),A
  LD B,$0C
  LD HL,$8430
LoadRoom_3:
  LD (HL),$00
  INC HL
  DJNZ LoadRoom_3
  LD A,$00
  SUB $40
  LD E,A
  LD C,$02
LoadRoom_4:
  RRCA
  RRCA
  RRCA
  RRCA
  AND $0F
  LD B,A
  XOR A
LoadRoom_5:
  SCF
  RLA
  DJNZ LoadRoom_5
  PUSH AF
  LD A,$00
  SUB $40
  DEC C
  JR NZ,LoadRoom_4
  LD D,A
  LD HL,$8430
  LD A,($F049)
  LD (HL),A
  INC HL
  LD C,A
  LD A,($F058)
  ADD A,$20
  LD (HL),A
  INC HL
  LD B,A
  POP AF
  LD (HL),A
  PUSH AF
  INC HL
  LD A,E
  ADD A,C
  LD (HL),A
  INC HL
  LD A,B
  SRL E
  SUB E
  LD (HL),A
  INC HL
  POP AF
  LD (HL),A
  INC HL
  LD (HL),C
  INC HL
  LD A,B
  SUB $08
  LD B,A
  LD (HL),A
  INC HL
  POP AF
  LD (HL),A
  PUSH AF
  INC HL
  LD A,C
  ADD A,D
  LD (HL),A
  INC HL
  LD A,B
  SRL D
  ADD A,D
  LD (HL),A
  INC HL
  POP AF
  LD (HL),A
  EXX
  EX DE,HL
  INC DE
  DEC B
  PUSH DE
  PUSH BC
  JR Z,LoadRoom_8
  LD C,B
LoadRoom_6:
  LD HL,$8432
  LD A,(DE)
  AND $03
  LD B,A
  ADD A,A
  ADD A,B
  CALL $9CDF
  LD A,(DE)
  AND $0C
  RRCA
  RRCA
  INC A
  LD B,A
  LD A,$7E
LoadRoom_7:
  RLCA
  RLCA
  DJNZ LoadRoom_7
  AND (HL)
  LD (HL),A
  INC DE
  DEC C
  JR NZ,LoadRoom_6
LoadRoom_8:
  EXX
  POP BC
  POP HL
  LD A,B
  OR A
  JP Z,$6D0B
  BIT 4,(HL)
  EXX
  PUSH IX
  LD HL,$9B25
  JR Z,LoadRoom_9
  LD HL,$9B25
LoadRoom_9:
  LD DE,$A40C
  LD BC,$0014
  LDIR
  LD BC,$0000
  INC BC
  LD A,(BC)
  OR (HL)
  LD (DE),A
  LD IXh,$18
  JR $6C45

; Code block (provisional classification)
  INC BC
  INC DE
  INC HL
  LD A,(BC)
  LD (DE),A
; This entry point is used by the routine at LoadRoom.
  INC BC
  INC DE
  INC HL
  LD A,(HL)
  LD (DE),A
  DEC IXh
  JR NZ,$6C40
  JR C,$6C5B
  PUSH DE
  LD DE,$FFD6
  ADD HL,DE
  POP DE
  LD IXh,$19
  JR $6C40
  POP HL
  EXX
; This entry point is used by the routine at 6D01.
  LD A,(HL)
  EXX
  LD IXl,A
  LD C,A
  LD IXh,$E2
  BIT 4,A
  JR Z,$6C6C
  LD IXh,$E2
  AND $0C
  RLCA
  RLCA
  RLCA
  ADD A,$60
  BIT 1,C
  JR NZ,$6C86
  LD D,A
  LD E,$3C
  BIT 0,C
  JR Z,$6C93
  LD A,($6B9A)
  ADD A,$04
  LD E,A
  JR $6C93
  LD E,A
  LD D,$3C
  BIT 0,C
  JR Z,$6C93
  LD A,($6BAE)
  ADD A,$04
  LD D,A
  LD A,C
  AND $02
  SET 7,A
  PUSH AF
  LD (HL),A
  INC L
  LD A,IXh
  LD (HL),A
  INC L
  LD (HL),E
  INC L
  LD (HL),$02
  INC L
  LD (HL),D
  INC L
  LD (HL),$02
  INC L
  LD (HL),$47
  INC L
  LD (HL),$06
  LD A,L
  ADD A,$08
  LD L,A
  INC HL
  INC IXh
  POP AF
  LD BC,$0C00
  JR Z,$6CBE
  LD BC,$FFF4
  LD (HL),A
  EX AF,AF'
  LD A,IXl
  INC A
  AND $02
  LD A,IXh
  JR NZ,$6CCB
  LD A,$E5
  CALL $6CD8
  EX AF,AF'
  LD (HL),A
  LD A,IXh
  INC A
  CALL $6CDD
  JR $6D01

; Code block (provisional classification)
;
; Used by the routine at 6C40.
  EX DE,HL
  OR A
  SBC HL,BC
  EX DE,HL
; This entry point is used by the routine at 6C40.
  INC L
  LD (HL),A
  INC L
  LD (HL),E
  INC L
  BIT 7,C
  LD A,$06
  JR Z,$6CEA
  LD A,$03
  LD (HL),A
  INC L
  LD (HL),D
  INC L
  XOR $05
  LD (HL),A
  INC L
  LD (HL),$21
  INC L
  LD (HL),$31
  LD A,L
  ADD A,$08
  LD L,A
  INC HL
  EX DE,HL
  ADD HL,BC
  ADD HL,BC
  EX DE,HL
  RET

; Code block (provisional classification)
;
; Used by the routine at 6C40.
  EXX
  INC HL
  DEC B
  JP NZ,$6C5D
  EXX
  PUSH HL
  POP IX
; This entry point is used by the routine at LoadRoom.
  POP BC
  POP HL
; This entry point is used by the routine at InitialiseRoomState.
  INC HL
  DEC B
  LD A,(HL)
  AND $0F
  LD IYl,A
  LD ($6FD3),A
  LD A,(HL)
  RLCA
  RLCA
  RLCA
  AND $07
  INC A
  LD C,A
  LD ($6E31),HL
  XOR A
  LD I,A
  DEC B
  LD (IX+$00),A
  OR B
  RET Z
  SUB C
  LD B,A
  LD A,C
  INC A
  CALL $9CDF
  LD D,H
  LD E,L
  LD C,IYl
  INC C
  DEC C
  JR Z,$6D45
  LD A,(HL)
  INC HL
  DEC B
  RRCA
  JR NC,$6D37
  INC HL
  DEC B
  XOR A
  JR $6D3B
  NOP
  LD C,$01
  LD ($6FCC),HL
  LD ($6FD0),IX
  LD A,(HL)
  CP $FF
  JR NZ,$6D64
  INC HL
  DEC B
  LD E,(HL)
  INC HL
  DEC B
  LD D,(HL)
  INC HL
  DEC B
  LD A,(HL)
  PUSH BC
  PUSH HL
  INC C
  LD B,A
  EX DE,HL
  JR $6D4F
  CALL DecodeObjectDimensions
  EXX
  INC HL
  DEC B
  LD A,(HL)
  SRL A
  JR NC,$6D81
  LD (IX+$06),A
  INC HL
  DEC B
  LD A,(HL)
  LD (IX+$02),A
  INC HL
  DEC B
  LD A,(HL)
  LD (IX+$04),A
  EXX
  JR $6D8D
  CALL $703E
  LD (IX+$06),A
  LD (IX+$04),B
  LD (IX+$02),C
  LD A,I
  LD C,$10
  OR A
  RRA
  RL C
  RR A
  JP Z,$6E2F
  RL C
  SLA C
  LD I,A
  LD A,C
  RRCA
  XOR C
  BIT 1,A
  JR Z,$6DAA
  LD A,D
  LD D,E
  LD E,A
  LD (IX+$03),D
  LD (IX+$05),E
  LD D,C
  LD E,$10
  EX AF,AF'
  LD HL,$9CF8
  LD BC,$0007
  CPDR
  JR NZ,$6DCF
  SLA C
  LD (IX+$16),C
  LD (IX+$17),$0F
  LD (IX+$15),$01
  SET 3,D
  LD E,$20
  LD HL,$87EA
  LD C,$04
  CPIR
  JR NZ,$6DEF
  BIT 1,D
  JR Z,$6DDE
  SET 6,D
  LD (IX+$17),$13
  DEC C
  DEC C
  JP P,$6DEF
  LD (IX+$1C),$0C
  LD (IX+$06),$44
  DEC IYl
  JP M,$6E19
  CP $A6
  JR C,$6E3E
  SET 3,D
  SET 4,D
  LD E,$20
  LD HL,$962E
  LD BC,$0006
  CP $A9
  JR Z,$6E16
  CPIR
  LD B,$02
  JR NZ,$6E16
  DEC B
  LD A,C
  CP $02
  JR NC,$6E16
  LD B,$03
  LD (IX+$1F),B
  LD (IX+$00),D
  LD D,$00
  ADD IX,DE
  EXX
  INC HL
  DEC B
  JP NZ,$6D4F
  DEC C
  LD (IX+$00),C
  RET Z
  POP HL
  POP BC
  JR $6E21
  PUSH HL
  LD HL,$0000
  INC HL
  LD ($6E31),HL
  LD A,(HL)
  LD C,$90
  POP HL
  JP $6D92
  LD E,A
  LD A,(IX+$06)
  CP $20
  JR NC,$6E53
  LD (IX+$07),$00
  LD (IX+$01),$00
  LD DE,$8820
  JR $6E19
  LD A,$03
  LD (IX+$03),A
  LD (IX+$05),A
  LD (IX+$07),$24
  DEC A
  LD (IX+$1F),A
  LD (IX+$1B),A
  LD A,E
  RRCA
  RRCA
  RRCA
  AND $1F
  LD B,$1F
  JR Z,$6E77
  DEC A
  LD B,$00
  JR Z,$6E77
  LD B,$42
  LD (IX+$1C),B
  LD A,R
  AND $03
  RRCA
  JR C,$6E83
  OR $08
  RRCA
  RRCA
  OR $88
  LD D,A
  RRCA
  XOR D
  BIT 5,A
  LD A,$01
  JR NZ,$6E92
  LD A,$58
  ADD A,B
  LD (IX+$01),A
  LD A,E
  AND $07
  LD HL,$B4AF
  CALL $9CDF
  LD A,(HL)
  LD (IX+$1D),A
  LD E,$20
  JP $6E19

; Find indexed length-prefixed record
;
; Input A=index, HL=table. Walk record lengths. Return HL=first payload byte,
; B=length-1.
FindLengthPrefixedRecord:
  LD B,A
  LD DE,$0000
  INC B
FindLengthPrefixedRecord_0:
  ADD HL,DE
  LD E,(HL)
  DJNZ FindLengthPrefixedRecord_0
  LD B,E
  INC HL
  LD A,(HL)
  DEC B
  RET

; Decode object descriptor fields
;
; Packed descriptor at 7D00+2*ID: low five bits are X extent, next five Y,
; upper six Z. Room loading can override these.
DecodeObjectDimensions:
  LD (IX+$01),A
; This entry point is used by the routine at F941.
DecodeObjectDimensions_0:
  EXX
  LD H,$00
  LD L,A
  EX AF,AF'
  ADD HL,HL
  LD BC,$7D00
  ADD HL,BC
  LD A,(HL)
  AND $1F
  LD D,A
  LD A,(HL)
  INC HL
  LD B,(HL)
  SRL B
  RRA
  SRL B
  RRA
  RRCA
  RRCA
  RRCA
  AND $1F
  LD E,A
  LD (IX+$07),B
  RET

; Code block (provisional classification)
;
; Used by the routine at InitialiseGame.
  CALL $6F9D
; This entry point is used by the routine at 6F9D.
  LD HL,$0118
  LD DE,$0114
  LD ($9CE8),HL
  LD HL,$087C
  CALL $6F8D
  LD HL,$50AF
  LD DE,$846F
  LD B,$04
  LD A,(HL)
  LD (DE),A
  INC L
  INC E
  LD A,(HL)
  LD (DE),A
  DEC L
  INC H
  LD A,E
  ADD A,$1F
  LD E,A
  DJNZ $6EF4
  LD HL,$106C
  LD ($9CE6),HL
  LD HL,$5AAF
  LD ($6F58),HL
  LD A,$02
  LD ($6F5E),A
  JR $6F57

; Code block (provisional classification)
  LD A,($9CF0)
  PUSH AF
  CALL $6F97
  POP AF
  LD ($9CF0),A
  LD A,($9CE6)
  PUSH AF
  LD A,$84
  LD ($9CE6),A
  LD ($9CEE),A
  CALL $6F97
  POP AF
  LD ($9CE6),A
  LD ($9CEE),A
  LD HL,$9CE8
  LD A,(HL)
  ADD A,$08
  LD (HL),A
  CP $C1
  RET NC
  DEC HL
  LD A,(HL)
  CP $78
  JR NC,$6F57
  LD B,$10
  CP $70
  JR NZ,$6F4E
  LD B,$08
  ADD A,B
  LD (HL),A
  DEC HL
  LD A,(HL)
  SUB B
  LD (HL),A
  LD ($9CEE),A
; This entry point is used by the routine at 6EDA.
  LD HL,$0000
  PUSH HL
  LD A,$00
  LD B,$00
  LD (HL),A
  INC HL
  DJNZ $6F5F
  LD C,$20
  LD A,($6F5E)
  CP $02
  JR NZ,$6F72
  LD A,$0A
  LD C,$24
  JR $6F7E
  CP $1E
  JR NZ,$6F78
  LD A,C
  INC C
  JR NC,$6F7E
  ADD A,$04
  LD C,$22
  POP HL
  LD ($6F5E),A
  SBC HL,BC
  LD ($6F58),HL
  JR $6F15

; Code block (provisional classification)
;
; Used by the routine at FC36.
  LD ($9CE8),DE
; This entry point is used by the routine at 6EDA.
  LD ($9CF0),DE
  LD ($9CE6),HL
  LD ($9CEE),HL
; This entry point is used by the routine at 6F15.
  LD HL,$9CDE
  JP RedrawChangedObjects_2

; Code block (provisional classification)
;
; Used by the routine at 6EDA.
  NOP
  LD HL,$59A0
  XOR A
  LD B,A
  LD (HL),A
  INC HL
  DJNZ $6FA3
  LD HL,$8240
  LD A,$80
  LD (HL),A
  BIT 3,A
  LD DE,$0010
  ADD HL,DE
  JR Z,$6FB6
  ADD HL,DE
  LD A,(HL)
  LD (HL),$00
  PUSH HL
  PUSH AF
  CALL $6EDD
  POP AF
  POP HL
  OR A
  JR NZ,$6FAC
  LD A,$C9
  LD ($6F9D),A
  JP $EFB5

; Code block (provisional classification)
;
; Used by the routine at GameLoop.
  LD HL,$0000
  LD IX,$0000
  LD B,$00
  DEC B
  RET M
  INC HL
  LD A,(IX+$06)
  SCF
  RLA
  LD (HL),A
  INC HL
  LD A,(IX+$02)
  LD (HL),A
  INC HL
  LD A,(IX+$04)
  LD (HL),A
  INC HL
  LD DE,$0020
  ADD IX,DE
  JR $6FD4

; Initialise packed room state
;
; Converts initial mutable placements to explicit Z/X/Y bytes. Python
; reconstruction matches all 3679 room-table bytes.
InitialiseRoomState:
  LD A,$C9
  LD ($6D45),A
  XOR A
  LD ($6F9D),A
  LD IX,$0556
  LD HL,RoomRecords
InitialiseRoomState_0:
  LD A,(HL)
  OR A
  JR Z,InitialiseRoomState_5
  PUSH HL
  PUSH AF
  DEC A
  JR Z,InitialiseRoomState_4
  LD B,A
  INC HL
  CALL $6D0D
  EX DE,HL
InitialiseRoomState_1:
  DEC IYl
  JP M,InitialiseRoomState_4
  LD A,(HL)
  SRL A
  JR NC,InitialiseRoomState_2
  INC HL
  LD C,(HL)
  INC HL
  LD B,(HL)
  INC HL
  JR InitialiseRoomState_3
InitialiseRoomState_2:
  CALL $703E
  PUSH BC
  EXX
  POP BC
  INC HL
InitialiseRoomState_3:
  SCF
  RLA
  EX DE,HL
  INC HL
  LD (HL),A
  INC HL
  LD (HL),C
  INC HL
  LD (HL),B
  INC HL
  EX DE,HL
  JR InitialiseRoomState_1
InitialiseRoomState_4:
  POP AF
  POP HL
  CALL $9CDF
  JR InitialiseRoomState_0
InitialiseRoomState_5:
  LD ($6D45),A
  RET

; Code block (provisional classification)
;
; Used by the routines at 6D01 and InitialiseRoomState.
  EXX
  LD H,$00
  ADD A,A
  LD L,A
  LD BC,$B846
  ADD HL,BC
  LD A,(HL)
  AND $3F
  ADD A,A
  ADD A,$40
  LD C,A
  LD B,(HL)
  INC HL
  LD A,(HL)
  RL B
  RLA
  RL B
  RLA
  RLCA
  AND $7E
  ADD A,$40
  LD B,A
  LD A,$20
  RET

; Code block (provisional classification)
;
; Used by the routines at InitialiseGame and TitleAndOptions.
  LD B,$00
  LD HL,$8100
  LD A,B
  OR (HL)
  RET Z
  LD C,$10
  BIT 3,(HL)
  JR Z,$7081
  ADD HL,BC
  EX DE,HL
  LD HL,$FFF8
  ADD HL,DE
  LD C,$04
  LDIR
  LD E,(HL)
  INC L
  LD D,(HL)
  INC L
  LD (HL),E
  INC L
  LD (HL),D
  LD C,$11
  ADD HL,BC
  JR $7065

; Code block (provisional classification)
;
; Used by the routine at E0A5.
  LD A,($71B6)
  RES 0,(IX+$00)
  CP $15
  LD IY,PlayerRecord
  JR C,$709E
  LD A,$FF
  LD ($70AB),A
  LD ($B9AD),A
  CALL $7146
  LD A,$14
  LD ($71B6),A
  CALL ReadControlDevice_0
  AND $00
  JR Z,$70AE
  AND $00
  JR Z,$70D1
  LD ($70AB),A
  CALL ReadTextKey
  OR A
  RET Z
  CP $01
  JR Z,$70D1
  EX AF,AF'
  CALL $72E4
  LD A,($71E5)
  LD D,A
  LD HL,$B9AD
  CALL $9CDF
  EX AF,AF'
  LD (HL),A
  INC HL
  LD (HL),$FF
  DEC HL
  JP $71EE
  PUSH IY
  CALL $72EC
  POP IY
  CALL $72E4
  XOR A
  LD ($EF14),A
; This entry point is used by the routine at 70E4.
  XOR A
  LD (IY+$17),A
  RET

; Code block (provisional classification)
;
; Used by the routines at 7134 and E0A5.
  PUSH IX
  RES 0,(IX+$00)
  LD HL,$0000
  LD ($9634),HL
  POP IY
  LD A,($71B6)
  CP $12
  JR NC,$70DF
  LD A,(IY+$17)
  CP $04
  JR NZ,$7105
  LD A,$C9
  LD ($EF14),A
  LD A,$FF
  LD ($71B6),A
  XOR A
  JP $71B8

; Code block (provisional classification)
;
; Used by the routine at 7134.
  PUSH IX
  POP IY
  CALL $7146
  LD HL,$B9AD
  LD BC,$001B
  LD A,$FF
  CPIR
  LD A,C
  LD B,$00
  CP $08
  JR C,$712E
  LD B,$18
  CP $11
  JR C,$712E
  LD B,$38
  LD A,B
  LD ($7239),A
  JR $713B

; Code block (provisional classification)
;
; Used by the routine at E0A5.
  LD A,($71B6)
  CP $15
  JR NC,$710E
; This entry point is used by the routine at 710E.
  LD A,$14
  LD ($71B6),A
  CALL $71E4
  RET NZ
  JR $70E4

; Code block (provisional classification)
;
; Used by the routines at 7084 and 710E.
  LD IX,$8100
  LD BC,$8B30
  LD A,(IY+$08)
  CP $78
  JR NC,$7159
  ADD A,$57
  LD BC,$8900
  SUB $40
  AND $F8
  LD (IX+$08),A
  LD (IX+$10),A
  ADD A,C
  LD (IX+$20),B
  LD (IX+$28),A
  LD (IX+$30),A
  LD A,(IY+$0A)
  ADD A,$2C
  CP $A8
  JR C,$7178
  LD A,$A7
  LD (IX+$0A),A
  LD (IX+$12),A
  SUB $0B
  LD (IX+$2A),A
  LD (IX+$32),A
  LD HL,$D201
  LD ($810C),HL
  LD HL,$CF43
  LD ($812C),HL
  LD (IX+$09),$40
  LD (IX+$0B),$1C
  LD (IX+$29),$10
  LD (IX+$2B),$0C
  XOR A
  LD ($71E5),A
  LD ($7239),A
  LD D,$1A
  LD A,$03
  CALL DrawSpeechGlyph
  DEC D
  JP P,$71AB
  RET

; Code block (provisional classification)
;
; Used by the routines at InitialiseGame, GameLoop and EC29.
  LD A,$01
  DEC A
; This entry point is used by the routine at 70E4.
  LD IX,$8100
  JR Z,$71CA
  LD ($71B6),A
  SET 0,(IX+$00)
  SET 0,(IX+$20)
  RET
  LD HL,$9CFB
  LD ($810C),HL
  LD ($812C),HL
  INC A
  LD (IX+$0B),A
  LD (IX+$2B),A
  LD (IX+$09),$08
  LD (IX+$29),$08
  JR $71C1

; Code block (provisional classification)
;
; Used by the routine at 7134.
  LD A,$00
  LD D,A
  LD HL,$B9AD
  CALL $9CDF
  LD A,(HL)
; This entry point is used by the routine at 7084.
  CP $FF
  RET Z
  CP $02
  JR Z,$7202
  CALL DrawSpeechGlyph
  LD A,D
  CP $1B
  ADC A,$00
  CP D
  LD ($71E5),A
  RET
  LD A,D
  OR A
  JR Z,$7208
  DEC A
  DEC HL
  LD (HL),$FF
  LD ($71E5),A
  LD D,A
  LD A,$03

; Draw a speech-bubble glyph
;
; Six stored rows at 9DEE + 6*code; appends a seventh blank row. Codes
; 03=space, 04..1D=A..Z.
DrawSpeechGlyph:
  EX AF,AF'
  LD A,D
  CP $1B
  RET Z
  LD L,$20
  SUB $09
  JR C,DrawSpeechGlyph_0
  LD L,$58
  SUB $09
  JR C,DrawSpeechGlyph_0
  LD L,$90
  SUB $09
DrawSpeechGlyph_0:
  ADD A,$0A
  LD H,A
  ADD A,A
  ADD A,H
  ADD A,A
  LD H,A
  AND $07
  LD ($725A),A
  LD A,H
  RRCA
  RRCA
  RRCA
  AND $1F
  ADD A,L
  ADD A,$00
  ADD A,$02
  LD L,A
  LD H,$D2
  PUSH DE
  EXX
  EX AF,AF'
  LD H,$00
  LD L,A
  ADD A,A
  CALL $9CDF
  LD BC,$9DEE
  ADD HL,HL
  ADD HL,BC
  LD B,$07
DrawSpeechGlyph_1:
  LD A,B
  DEC A
  LD A,$FC
  JR Z,DrawSpeechGlyph_2
  LD A,(HL)
  INC HL
DrawSpeechGlyph_2:
  EXX
  LD B,$00
  INC B
  LD C,$00
  LD DE,$03FF
  DEC B
  JR Z,DrawSpeechGlyph_4
DrawSpeechGlyph_3:
  SRL A
  RR C
  SCF
  RR D
  RR E
  DJNZ DrawSpeechGlyph_3
DrawSpeechGlyph_4:
  LD B,A
  LD A,D
  AND (HL)
  OR B
  LD (HL),A
  INC L
  LD A,E
  AND (HL)
  OR C
  LD (HL),A
  LD A,L
  ADD A,$07
  NOP
  LD L,A
  EXX
  DJNZ DrawSpeechGlyph_1
  POP DE
  RET

; Read and encode a keyboard character
;
; Calls ROM KEY_SCAN at 028E and decode at 0347. Includes special control keys
; and repeat suppression.
ReadTextKey:
  CALL $028E
  LD A,E
  INC A
  JR NZ,ReadTextKey_2
ReadTextKey_0:
  XOR A
ReadTextKey_1:
  LD ($7298),A
  RET
ReadTextKey_2:
  SUB $19
  JR Z,ReadTextKey_1
  SUB $0F
  JR Z,ReadTextKey_1
  LD A,$00
  OR A
  LD A,$00
  RET NZ
  LD A,D
  INC D
  JR Z,ReadTextKey_3
  CP $18
  JR Z,ReadTextKey_4
  CP $27
  JR NZ,ReadTextKey_0
  LD A,E
  CP $23
  LD A,$02
  JR Z,ReadTextKey_1
ReadTextKey_3:
  LD A,$21
  CP E
  LD A,$01
  JR Z,ReadTextKey_1
  LD A,$20
  CP E
  LD A,$03
  JR Z,ReadTextKey_1
  CALL $0347
  SUB $3D
  CP $1E
  JR NC,ReadTextKey_0
  JR ReadTextKey_1
ReadTextKey_4:
  LD A,E
  LD BC,$0005
  LD HL,$72DA
  CPIR
  JR NZ,ReadTextKey_0
  LD C,$04
  ADD HL,BC
  LD A,(HL)
  JR ReadTextKey_1

; Unidentified data
  DEFB $10,$08,$0F,$24,$0B,$1E,$1F,$20
  DEFB $21,$22

; Code block (provisional classification)
;
; Used by the routine at 7084.
  LD HL,$0384
  LD C,$08
  JP BeeperEffect

; Code block (provisional classification)
;
; Used by the routine at 7084.
  JP ParseConversation

; Code block (provisional classification)
;
; Used by the routine at E9EF.
  JP LookupReply

; Code block (provisional classification)
;
; Used by the routine at EA3C.
  JP LookupDictionaryWord

; Code block (provisional classification)
;
; Used by the routine at GameLoop.
  JP CheckProgressionConditions

; Unidentified data
  DEFB $C5,$20,$CD,$12,$D1,$43,$C2,$54
  DEFB $1B,$20,$5D,$12,$B6,$12,$A3,$11
  DEFB $81,$12,$73,$43,$AA,$54,$E7,$15
  DEFB $F9,$20,$2C,$20,$B8,$36,$4D,$36
  DEFB $9D,$11,$96,$60,$00

; Tokenise and dispatch entered speech
;
; Uses the input at B9AD and word descriptors at 9581. Room-specific handlers
; precede general keyword dispatch.
ParseConversation:
  LD HL,$0000
  LD C,$03
  LD ($9634),HL
  LD B,$1B
  LD HL,$B9AC
ParseConversation_0:
  INC HL
  LD A,(HL)
  EXX
  LD HL,$7821
  LD BC,$0004
  CPIR
  EXX
  JR NZ,ParseConversation_1
  LD (HL),C
ParseConversation_1:
  DJNZ ParseConversation_0
  LD I,A
  LD IY,$9581
  LD HL,$B9AC
  LD A,C
  LD B,$00
ParseConversation_2:
  INC HL
  BIT 7,(HL)
  JR NZ,ParseConversation_4
  CP (HL)
  JR Z,ParseConversation_2
  INC IY
  INC B
  LD (IY+$00),L
  INC IY
  LD (IY+$00),H
  INC IY
  LD (IY+$00),$01
ParseConversation_3:
  INC HL
  BIT 7,(HL)
  JR NZ,ParseConversation_4
  INC (IY+$00)
  CP (HL)
  JR NZ,ParseConversation_3
  DEC (IY+$00)
  JR ParseConversation_2
ParseConversation_4:
  LD A,B
  AND A
  RET Z
  LD HL,$9581
  PUSH HL
  POP IY
  LD (HL),B
  LD B,(HL)
  LD DE,$0003
  LD A,$09
ParseConversation_5:
  ADD HL,DE
  CP (HL)
  JR C,$73C6
  DJNZ ParseConversation_5
  LD HL,$77E4
  LD BC,$0002
  LD A,(CurrentRoomId)
  CP $79
  JR Z,$73DA
  CPIR
  JP Z,$786C
  LD C,$03
  CPIR
  JP Z,$7834
  LD HL,$73B0
  LD BC,$0003
  CPIR
  JR NZ,$73B6
  LD BC,$0002
  ADD HL,BC
  LD A,(HL)
  JR $73D5

; Unidentified data
  DEFB $F6,$9C,$BC,$20,$11,$12

; Code block (provisional classification)
;
; Used by the routine at ParseConversation.
  LD HL,$B9AD
  BIT 7,(HL)
  JR NZ,$7434
  LD A,(HL)
  INC HL
  CP (HL)
  JR NZ,$73B9
  INC HL
  CP (HL)
  JR NZ,$73B9
; This entry point is used by the routine at ParseConversation.
  CALL $73F6
  CALL NextRandomNibble
  CP $0F
  JP NC,$75CB
  CALL NextRandomNibble
  INC A
; This entry point is used by the routines at ParseConversation and 74C5.
  LD B,$06
; This entry point is used by the routine at 7434.
  LD C,A
  JR $73F1

; Code block (provisional classification)
;
; Used by the routine at ParseConversation.
  LD HL,$0CFB
  LD E,$01
  LD B,E
  CALL MatchConversationKeywords
  RET Z
  LD A,$06
  LD HL,$821F
  XOR (HL)
  LD (HL),A
  RET

; Code block (provisional classification)
;
; Used by the routine at 786C.
  LD B,$FF
  LD HL,$0506

; Code block (provisional classification)
;
; Used by the routine at 73B6.
  LD ($9634),BC
  RET

; Code block (provisional classification)
;
; Used by the routines at 73B6 and 7434.
  LD IY,$9581
  LD A,(IY+$00)
  DEC A
  RET NZ
  XOR A
  LD ($7826),A
  LD HL,$781A
  LD B,$07
  LD C,$01
  LD E,C
  CALL MatchConversationKeywords_0
  LD A,$03
  LD ($7826),A
  RET Z
  LD A,($753F)
  CP $07
  RET NC
  LD HL,$7808
  LD ($75F0),HL
  LD IX,$C5F8
  LD HL,$0015
  LD A,$06
  CALL $752F
  LD HL,$7A0D
  LD ($75F0),HL
  POP HL
  RET

; Code block (provisional classification)
;
; Used by the routine at 73B6.
  LD IY,$9581
  LD A,I
  CP $20
  JR Z,$7484
  LD B,$04
  LD HL,$76A8
  LD C,$01
  LD E,C
  CALL MatchConversationKeywords_0
  JR NZ,$7484
  LD HL,ConversationDispatchTables
  LD E,$03
  LD B,$08
  CALL MatchConversationKeywords
  JR NZ,$7478
  LD HL,$7651
  LD E,$06
  LD B,$06
  CALL MatchConversationKeywords
  JR NZ,$7469
  CALL $73F6
  JP $75CB
  LD B,(HL)
  INC HL
  LD A,(HL)
  INC HL
  LD H,(HL)
  LD L,A
  PUSH HL
  LD E,$03
  CALL MatchConversationKeywords
  JR Z,$7480
  POP DE
  LD A,(HL)
  INC HL
  LD H,(HL)
  LD L,A
  CALL NextRandomNibble
  JP (HL)
  POP HL
  INC HL
  JR $7478
  LD B,$07
  LD E,$03
  LD HL,$763C
  CALL MatchConversationKeywords
  JR NZ,$7478
  CALL NextRandomNibble
  CP $0D
  JR NC,$74B1
  CP $0B
  JP NC,$75CB
  CP $08
  RET NC
  CP $04
  JR NC,$744B
  CP $02
  JR NC,$74EC
  CP $09
  RET NC
  ADD A,$13
  LD B,$03
  JP $73D7
  CALL NextRandomNibble
  CP $0E
  JP NC,$7563
  CP $0A
  JR NC,$74F8
  CP $05
  JR NC,$74A7
  ADD A,$17
  JR $74CF

; Code block (provisional classification)
  CALL NextRandomNibble
  CP $0C
  RET NC
  AND $07
  ADD A,$1B
; This entry point is used by the routine at 7434.
  JP $73D5

; Unidentified data
  DEFB $FE,$0A,$0E,$30,$30,$06,$FE,$07
  DEFB $30,$10,$0E,$31,$C3,$EF,$73,$FE
  DEFB $0D,$D2,$63,$75,$E6,$03,$C6,$2C
  DEFB $18,$E3,$FE,$0E,$0E,$23,$30,$EC
  DEFB $E6,$07,$C6,$23,$18,$D7,$3A,$81
  DEFB $95,$D6,$03,$FE,$02,$D0,$3C,$FD
  DEFB $21,$87,$95,$21,$64,$95,$45,$2D
  DEFB $75,$20,$FC,$4F,$C5,$1E,$01,$4B
  DEFB $E5,$CD,$E6,$75,$E1,$C1,$28,$0C
  DEFB $FD,$23,$FD,$23,$FD,$23,$0D,$20
  DEFB $EB,$C3,$CB,$75,$DD,$21,$DB,$77
  DEFB $3E,$09,$21,$09,$00,$22,$47,$75
  DEFB $32,$53,$75,$06,$00,$21,$00,$00
  DEFB $11,$00,$95,$D5,$0E,$00,$79,$ED
  DEFB $B0,$DD,$E5,$E1,$01,$09,$00,$11
  DEFB $AD,$B9,$ED,$B0,$4F,$E1,$ED,$B0
  DEFB $FE,$09,$3E,$20,$38,$02,$3E,$FF
  DEFB $12,$13,$3E,$FF,$12,$47,$C3,$F1
  DEFB $73,$FD,$7E,$00,$FE,$03,$20,$5E
  DEFB $FD,$21,$84,$95,$21,$B6,$76,$0E
  DEFB $01,$59,$06,$02,$CD,$E6,$75,$FD
  DEFB $21,$81,$95,$28,$49,$06,$00,$FD
  DEFB $4E,$09,$2A,$88,$95,$11,$00,$95
  DEFB $D5,$ED,$B0,$3E,$03,$12,$13,$FD
  DEFB $4E,$06,$2A,$85,$95,$ED,$B0,$12
  DEFB $13,$FD,$4E,$03,$79,$2A,$82,$95
  DEFB $ED,$B0,$37,$FD,$8E,$06,$FD,$8E
  DEFB $09,$3C,$CD,$FE,$77,$4F,$E1,$11
  DEFB $AD,$B9,$ED,$B0,$FE,$1A,$30,$0A
  DEFB $ED,$5F,$0F,$3E,$20,$38,$02,$3E
  DEFB $1E,$12,$13,$3E,$FF,$12,$C3,$EC
  DEFB $73,$CD,$4E,$E5,$FE,$0E,$D2,$A7
  DEFB $74,$FE,$0D,$D2,$EC,$74,$FE,$0B
  DEFB $30,$87,$E6,$07,$C6,$26,$C3,$D5
  DEFB $73

; Match encoded words against keyword IDs
;
; Exact word length and content, ignoring bit 7. Python checks all 128 entries
; and rejects each with an appended X.
MatchConversationKeywords:
  LD C,(IY+$00)
; This entry point is used by the routines at 73F6 and 7434.
MatchConversationKeywords_0:
  PUSH IY
  LD D,$00
  LD A,B
MatchConversationKeywords_1:
  PUSH HL
  EX AF,AF'
MatchConversationKeywords_2:
  LD A,(HL)
  EXX
  LD HL,$7A0D
  CALL LookupDictionaryWord
  LD D,(IY+$02)
  LD E,(IY+$01)
  LD A,(IY+$03)
  LD ($7538),DE
  LD ($753F),A
  LD B,A
MatchConversationKeywords_3:
  LD A,(DE)
  XOR (HL)
  AND $7F
  JR NZ,MatchConversationKeywords_4
  INC DE
  DEC B
  INC HL
  BIT 7,(HL)
  JR Z,MatchConversationKeywords_3
  LD A,B
  OR A
  JR NZ,MatchConversationKeywords_4
  EXX
  INC HL
  POP BC
  INC A
  JR MatchConversationKeywords_5
MatchConversationKeywords_4:
  EXX
  ADD HL,DE
  DJNZ MatchConversationKeywords_2
  POP HL
  EX AF,AF'
  LD B,A
  INC IY
  INC IY
  INC IY
  DEC C
  JR NZ,MatchConversationKeywords_1
MatchConversationKeywords_5:
  POP IY
  RET

; Conversation keyword and handler tables
;
; Includes overlapping three-byte keyword/handler tables and six-byte
; conditional entries. See analysis/dialogue.json.
ConversationDispatchTables:
  DEFB $02,$D2,$74,$18,$D2,$74,$12,$F8
  DEFB $74,$35,$E1,$74,$0B,$B4,$74,$2A
  DEFB $F8,$74,$61,$EC,$74,$3B,$E1,$74
  DEFB $33,$EC,$74,$23,$EC,$74,$20,$EC
  DEFB $74,$45,$02,$75,$76,$B4,$74,$2F
  DEFB $03,$93,$76,$F8,$74,$59,$05,$7B
  DEFB $76,$B4,$74,$3F,$02,$9C,$76,$A7
  DEFB $74,$1A,$03,$8A,$76,$F8,$74,$09
  DEFB $03,$A2,$76,$A7,$74,$40,$C5,$74
  DEFB $2F,$A7,$74,$36,$EC,$74,$55,$EC
  DEFB $74,$5B,$EC,$74,$1B,$EC,$74,$3C
  DEFB $EC,$74,$18,$D2,$74,$02,$D2,$74
  DEFB $61,$EC,$74,$33,$EC,$74,$14,$EC
  DEFB $74,$64,$EC,$74,$22,$C5,$74,$45
  DEFB $A7,$74,$1E,$E1,$74,$16,$E1,$74
  DEFB $65,$67,$68,$69,$01,$5D,$12,$45
  DEFB $20,$30,$04,$70,$0A,$15,$2A,$07

; Static compressed conversation replies
;
; 57 streams ending before 77DB. Word tokens and spacing controls expand into
; the nine-column speech buffer.
CompressedReplies:
  DEFB $81,$08,$82,$63,$46,$82,$0E,$E2
  DEFB $62,$74,$82,$2D,$E2,$75,$01,$82
  DEFB $21,$E2,$45,$75,$01,$76,$E1,$07
  DEFB $45,$82,$1D,$E2,$81,$07,$45,$24
  DEFB $4C,$65,$E2,$65,$E2,$82,$37,$84
  DEFB $7B,$83,$37,$F0,$4F,$2A,$81,$6E
  DEFB $59,$E0,$78,$83,$79,$A1,$7A,$F2
  DEFB $82,$65,$E2,$04,$7F,$E0,$65,$07
  DEFB $45,$5A,$03,$E2,$5A,$82,$5E,$59
  DEFB $E2,$6F,$73,$45,$F1,$22,$0C,$56
  DEFB $E3,$83,$7A,$F3,$58,$2A,$3E,$E0
  DEFB $58,$2A,$21,$E0,$5B,$59,$82,$03
  DEFB $83,$74,$E1,$48,$5F,$F1,$45,$07
  DEFB $82,$7D,$01,$32,$3D,$E0,$22,$30
  DEFB $5C,$61,$E0,$82,$22,$83,$6C,$E1
  DEFB $0C,$1C,$E1,$49,$E0,$50,$04,$81
  DEFB $7F,$E1,$43,$59,$05,$E1,$39,$29
  DEFB $83,$45,$E3,$4E,$40,$45,$E3,$2F
  DEFB $59,$81,$5D,$64,$E0,$69,$20,$82
  DEFB $45,$44,$45,$07,$E2,$58,$2A,$7E
  DEFB $E0,$82,$40,$85,$40,$85,$40,$F0
  DEFB $81,$20,$45,$81,$44,$3A,$1D,$F2
  DEFB $57,$A2,$39,$18,$81,$36,$45,$E1
  DEFB $39,$22,$81,$41,$3A,$A1,$77,$E1
  DEFB $81,$5C,$2A,$81,$4D,$4A,$81,$7E
  DEFB $F1,$65,$45,$28,$59,$5E,$53,$E2
  DEFB $82,$57,$E0,$5F,$85,$51,$E1,$81
  DEFB $5F,$5D,$81,$31,$83,$23,$E3,$5C
  DEFB $6B,$20,$E1,$45,$6B,$75,$01,$82
  DEFB $58,$E1,$54,$45,$82,$42,$E1,$82
  DEFB $35,$E3,$09,$1E,$E1,$81,$38,$20
  DEFB $82,$45,$20,$E0,$39,$10,$45,$02
  DEFB $F1,$81,$52,$F2,$81,$1A,$01,$82
  DEFB $33,$E3,$72,$17,$E3,$72,$1F,$E3
  DEFB $43,$5D,$34,$71,$E3,$2F,$17,$01
  DEFB $7C,$E3,$40,$1F,$04,$E3,$2F,$17
  DEFB $5D,$64,$E3,$1A,$0B,$04,$17,$03
  DEFB $0C,$16,$03,$03,$89,$67,$E5,$F6
  DEFB $BC,$25,$66,$3E,$7E,$21

; Find an indexed compressed reply
;
; A selects a stream at 76B8; tokens with both high bits set terminate each
; stream. All 57 addresses verified.
LookupReply:
  LD HL,CompressedReplies
  OR A
  RET Z
  LD B,A
LookupReply_0:
  LD A,(HL)
  INC HL
  OR $3F
  INC A
  JR NZ,LookupReply_0
  DJNZ LookupReply_0
  RET

; Unidentified data
  DEFB $21,$C8,$B9,$01,$03,$1B,$2B,$71
  DEFB $10,$FC,$C9,$84,$16,$07,$89,$0A
  DEFB $94,$1A,$08,$9D,$1C,$96,$07,$87
  DEFB $09,$84,$05,$FF,$00,$01,$02,$03
  DEFB $04,$05,$06,$1E,$1F,$20,$21

; Find a dictionary word by index
;
; Normal entry uses HL=7A0D and A=word ID; each word starts with bit 7 set. All
; 128 addresses verified.
LookupDictionaryWord:
  JR $782A

; Unidentified data
  DEFB $21,$08,$78

; Code block (provisional classification)
;
; Used by the routine at LookupDictionaryWord.
  LD B,A
  INC B
  INC HL
  BIT 7,(HL)
  JR Z,$782C
  DJNZ $782C
  RET

; Code block (provisional classification)
;
; Used by the routines at ParseConversation and 786C.
  LD DE,$0004
  ADD HL,DE
  LD A,(HL)
  LD HL,$9CDD
  LD (HL),A
  LD B,$01
  LD E,B
  CALL MatchConversationKeywords
  RET Z
  LD IX,$8220
  LD D,$00
  LD A,(IX+$00)
  OR A
  RET Z
  BIT 3,A
  JR Z,$7866
  LD A,(IX+$01)
  CP $A9
  LD E,$20
  JR NZ,$7868
  LD (IX+$18),$13
  LD (IX+$1F),$01
  DEC A
  RET
  LD E,$10
  ADD IX,DE
  JR $784A

; Code block (provisional classification)
;
; Used by the routine at ParseConversation.
  CALL $7834
  RET NZ
  LD C,$FF
  JP $73EC

; Check room-specific progression conditions
;
; Uses 18 room/condition pairs at 72F8. Condition 6 can set 9CDB to FF and copy
; the ending text. Full playthrough not verified.
CheckProgressionConditions:
  LD A,($9CDB)
  INC A
  JR NZ,CheckProgressionConditions_0
  LD A,$00
  DEC A
  LD ($787C),A
  JP Z,GameEntry
  LD A,$05
  LD ($82F8),A
  RET
CheckProgressionConditions_0:
  LD A,(CurrentRoomId)
  LD B,A
  LD HL,$72F8
CheckProgressionConditions_1:
  LD A,(HL)
  CP B
  INC HL
  JR Z,CheckProgressionConditions_3
  INC HL
  OR A
  JR NZ,CheckProgressionConditions_1
; This entry point is used by the routine at 792B.
CheckProgressionConditions_2:
  XOR A
  LD ($94FE),A
  LD HL,$81DE
  SET 1,(HL)
  LD L,$FE
  SET 1,(HL)
  RET
CheckProgressionConditions_3:
  BIT 7,(HL)
  JR NZ,CheckProgressionConditions_2
  LD A,(HL)
  AND $0F
  ADD A,$32
  LD ($94FE),A
  LD A,(HL)
  AND $F0
  RRCA
  RRCA
  RRCA
  RRCA
  RET Z
  CP $06
  JR NZ,CheckProgressionConditions_4
  LD C,$F6
  CALL CheckProgressionConditions_5
  JR C,CheckProgressionConditions_2
  LD HL,PollControls
  LD (HL),$C9
  LD HL,$7939
  LD BC,$0018
  LD DE,$B9AD
  LDIR
  XOR A
  LD ($82F7),A
  DEC A
  LD ($9CDB),A
  JR CheckProgressionConditions_2
CheckProgressionConditions_4:
  PUSH HL
  LD HL,$792B
  PUSH HL
  DEC A
  JR Z,CheckProgressionConditions_7
  DEC A
  JR Z,CheckProgressionConditions_10
  LD BC,$03D5
  DEC A
  JR Z,CheckProgressionConditions_5
  LD C,$F4
  DEC A
  JR Z,CheckProgressionConditions_5
  LD C,$FD
CheckProgressionConditions_5:
  LD A,C
  LD IX,$8160
  LD DE,$0020
CheckProgressionConditions_6:
  CP (IX+$01)
  JP Z,$F7B7
  ADD IX,DE
  DJNZ CheckProgressionConditions_6
  SCF
  RET
CheckProgressionConditions_7:
  LD HL,$8220
CheckProgressionConditions_8:
  LD A,(HL)
  OR A
  RET Z
  BIT 3,A
  LD BC,$0010
  JR Z,CheckProgressionConditions_9
  LD C,$1F
  INC L
  LD A,(HL)
  DEC A
  CP $A3
  RET C
CheckProgressionConditions_9:
  ADD HL,BC
  JR CheckProgressionConditions_8
CheckProgressionConditions_10:
  LD A,($94FF)
  CP $01
  RET

; Code block (provisional classification)
  POP HL
  RET C
  SET 7,(HL)
  LD HL,$9CDB
  LD A,$08
  ADD A,(HL)
  LD (HL),A
  JP CheckProgressionConditions_2

; Unidentified data
  DEFB $03,$13,$0F,$04,$1C,$03,$0C,$17
  DEFB $03,$03,$04,$0A,$04,$0C,$11,$1F
  DEFB $03,$03,$03,$16,$04,$10,$1E,$FF
  DEFB $DD,$78,$21,$28,$12,$9E,$D4,$60
  DEFB $A7,$09,$1B,$DA,$D1,$89,$0D,$D4
  DEFB $D4,$96,$A7,$21,$28,$17,$C8,$D3
  DEFB $2F,$DA,$07,$5C,$D4,$5D,$DA,$0A
  DEFB $BE,$A5,$A0,$A6,$21,$28,$17,$C8
  DEFB $D3,$2F,$DA,$07,$6A,$D4,$5D,$DA
  DEFB $0A,$DA,$A5,$BC,$A6,$21,$28,$17
  DEFB $C8,$D3,$2F,$DA,$08,$78,$D4,$5D
  DEFB $DA,$09,$F6,$A5,$D8,$A6,$21,$28
  DEFB $05,$C8,$D3,$2F,$DA,$14,$EB,$D7
  DEFB $27,$89,$0F,$FA,$D3,$28,$A5,$21
  DEFB $28,$06,$C8,$D3,$2F,$DA,$12,$7F
  DEFB $DA,$4F,$89,$10,$F8,$D3,$26,$A5
  DEFB $21,$28,$05,$C8,$D3,$2F,$DA,$14
  DEFB $6E,$D8,$73,$89,$0F,$FA,$D3,$28
  DEFB $A5,$22,$28,$0C,$E6,$D8,$5E,$D9
  DEFB $0C,$96,$D8,$9B,$89,$10,$2E,$D9
  DEFB $A6,$D9,$21,$28,$04,$9E,$D4,$60
  DEFB $A7,$15,$BA,$D8,$74,$CF,$0F,$D0
  DEFB $D4,$92,$A7,$21,$28,$10,$9E,$D4
  DEFB $60,$A7,$09,$D6,$D9,$BF,$89,$0F
  DEFB $D0,$D4,$92,$A7,$22,$28,$08,$E6
  DEFB $D8,$5E,$D9,$11,$E8,$D9,$EE,$87
  DEFB $0F,$31,$D9,$A9,$D9

; Encoded conversation dictionary
;
; 128 indexed entries, ending at the FF marker at 7C1A. First character of each
; word has bit 7 set.
ConversationDictionary:
  DEFB $84,$11,$07,$84,$86,$04,$11,$84
  DEFB $05,$12,$18,$17,$84,$0F,$0F,$84
  DEFB $0F,$12,$11,$08,$84,$11,$1C,$84
  DEFB $15,$08,$8B,$04,$19,$08,$11,$22
  DEFB $17,$8A,$12,$12,$07,$84,$17,$8F
  DEFB $08,$17,$85,$08,$91,$04,$10,$08
  DEFB $85,$08,$09,$12,$15,$08,$85,$08
  DEFB $0F,$0C,$08,$19,$08,$85,$08,$17
  DEFB $85,$0C,$0A,$90,$1C,$85,$03,$85
  DEFB $12,$10,$05,$85,$1C,$85,$1C,$08
  DEFB $8B,$0C,$10,$86,$04,$11,$22,$17
  DEFB $85,$12,$16,$16,$89,$0C,$11,$07
  DEFB $86,$12,$10,$08,$86,$12,$12,$0F
  DEFB $86,$15,$04,$1D,$1C,$87,$04,$1C
  DEFB $97,$0B,$08,$10,$87,$12,$87,$12
  DEFB $06,$17,$12,$15,$87,$12,$11,$22
  DEFB $17,$87,$12,$12,$15,$87,$15,$18
  DEFB $11,$0E,$92,$13,$08,$11,$90,$18
  DEFB $16,$17,$88,$19,$08,$15,$1C,$88
  DEFB $1B,$13,$08,$06,$17,$8B,$04,$17
  DEFB $08,$8C,$16,$89,$12,$15,$89,$12
  DEFB $15,$08,$0C,$0A,$11,$08,$15,$89
  DEFB $15,$08,$11,$06,$0B,$89,$15,$0C
  DEFB $08,$11,$07,$8A,$0C,$19,$08,$8A
  DEFB $12,$96,$08,$06,$12,$11,$07,$8A
  DEFB $15,$08,$04,$17,$8A,$18,$11,$85
  DEFB $04,$0A,$8B,$08,$0F,$0F,$12,$8B
  DEFB $08,$0F,$13,$8B,$12,$10,$08,$8B
  DEFB $12,$1A,$8C,$8C,$22,$10,$8B,$0C
  DEFB $89,$12,$0F,$0F,$12,$1A,$8D,$12
  DEFB $05,$96,$0B,$0C,$09,$15,$04,$8F
  DEFB $0C,$0E,$08,$8E,$0C,$0F,$0F,$8E
  DEFB $11,$12,$1A,$8F,$04,$17,$08,$15
  DEFB $8F,$08,$04,$19,$08,$97,$0B,$0C
  DEFB $11,$0E,$9C,$12,$18,$90,$08,$17
  DEFB $90,$18,$06,$0B,$91,$0C,$06,$08
  DEFB $92,$1E,$0E,$1E,$92,$09,$8A,$0C
  DEFB $15,$0F,$92,$15,$93,$04,$15,$17
  DEFB $8C,$22,$0F,$0F,$97,$0B,$0C,$16
  DEFB $8C,$17,$22,$16,$93,$15,$04,$1C
  DEFB $0C,$11,$0A,$95,$08,$04,$0F,$0F
  DEFB $1C,$96,$04,$1C,$96,$08,$08,$96
  DEFB $0B,$04,$1A,$96,$0C,$0F,$0F,$1C
  DEFB $96,$12,$15,$15,$1C,$93,$04,$16
  DEFB $16,$1A,$12,$15,$07,$90,$08,$97
  DEFB $04,$0F,$0E,$0C,$11,$0A,$97,$08
  DEFB $0F,$0F,$97,$0B,$04,$17,$97,$0B
  DEFB $08,$97,$12,$97,$15,$1C,$97,$1C
  DEFB $13,$08,$9A,$04,$1C,$9A,$04,$16
  DEFB $9A,$08,$90,$12,$11,$08,$1C,$9A
  DEFB $0B,$04,$17,$8C,$10,$04,$0A,$0C
  DEFB $11,$08,$9A,$0B,$08,$15,$08,$9A
  DEFB $0B,$0C,$06,$0B,$9A,$0B,$12,$8B
  DEFB $08,$15,$08,$9A,$0C,$0F,$0F,$9A
  DEFB $12,$15,$15,$1C,$9C,$12,$18,$11
  DEFB $0A,$85,$08,$1C,$12,$11,$07,$8A
  DEFB $12,$07,$92,$11,$8B,$08,$15,$08
  DEFB $88,$0F,$0C,$10,$0C,$11,$04,$17
  DEFB $08,$85,$0F,$08,$16,$16,$8C,$17
  DEFB $91,$08,$08,$07,$95,$08,$16,$17
  DEFB $90,$04,$15,$15,$0C,$08,$07,$96
  DEFB $10,$04,$15,$17,$8A,$18,$1C,$84
  DEFB $0B,$96,$1A,$08,$08,$17,$9A,$0B
  DEFB $0C,$16,$0E,$1C,$87,$12,$0C,$11
  DEFB $0A,$93,$18,$1D,$1D,$0F,$08,$95
  DEFB $0C,$0A,$0B,$17,$FF,$0C,$0A,$0B
  DEFB $17,$FF,$81,$27,$00,$00,$03,$C0
  DEFB $07,$E0,$0F,$20,$0A,$E0,$09,$40
  DEFB $15,$C0,$14,$90,$2C,$30,$2C,$78
  DEFB $5B,$F8,$77,$C0,$6D,$D0,$41,$30
  DEFB $19,$F0,$19,$C8,$11,$0A,$12,$05
  DEFB $12,$05,$12,$04,$12,$1C,$1A,$6C
  DEFB $0B,$E8,$13,$E8,$01,$E8,$01,$E8
  DEFB $00,$E8,$00,$E0,$00,$E0,$00,$E0
  DEFB $00,$E0,$00,$60,$00,$E0,$00,$E0
  DEFB $01,$A0,$03,$20,$03,$60,$01,$E0
  DEFB $00,$20,$3F,$FC,$DF,$FB,$EF,$F7
  DEFB $F7,$F4,$57,$F7,$97,$FA,$AB,$F3
  DEFB $2B,$E9,$35,$EC,$35,$DE,$DA,$DF
  DEFB $EE,$E3,$B6,$EB,$82,$EC,$99,$EF
  DEFB $9B,$93,$AB,$50,$4B,$A0,$4B,$A0
  DEFB $4B,$20,$4B,$B8,$5B,$B6,$D7,$D7
  DEFB $CB,$D7,$B7,$D7,$BF,$D7,$7F,$D7
  DEFB $7F,$E7,$7F,$F7,$7F,$F7,$7F,$F7
  DEFB $FF,$F6,$7F,$F7,$7F,$F7,$BF,$F5
  DEFB $DF,$F4,$DF,$F6,$BF,$F7,$7F,$F4
  DEFB $81,$27,$00,$00,$03,$C0,$05,$E0
  DEFB $0D,$20,$0A,$E0,$09,$40,$1D,$C0
  DEFB $14,$90,$3C,$30,$6A,$78,$DB,$F8
  DEFB $F7,$C0,$0D,$D0,$01,$30,$19,$F0
  DEFB $19,$C8,$11,$0A,$12,$05,$12,$05
  DEFB $12,$04,$12,$1C,$1A,$6C,$0B,$E8
  DEFB $13,$E8,$01,$E8,$01,$E0,$00,$E0
  DEFB $00,$E0,$00,$60,$00,$60,$00,$C0
  DEFB $00,$E0,$00,$E0,$00,$E0,$01,$60
  DEFB $01,$A0,$01,$20,$01,$E0,$00,$60
  DEFB $3F,$FC,$DF,$FB,$AF,$F7,$B7,$F4
  DEFB $57,$F7,$97,$FA,$BB,$F3,$2B,$E9
  DEFB $3D,$EC,$56,$DE,$DB,$DF,$EF,$E3
  DEFB $B0,$EB,$87,$EC,$9B,$EF,$9B,$93
  DEFB $AB,$50,$4B,$A0,$4B,$A0,$4B,$20
  DEFB $4B,$B8,$5B,$B6,$D7,$D7,$CB,$D7
  DEFB $B7,$D7,$BF,$E7,$7F,$F7,$7F,$F7
  DEFB $FF,$F6,$FF,$F6,$7F,$F3,$7F,$F7
  DEFB $7F,$F7,$7F,$F7,$BF,$F6,$BF,$F5
  DEFB $BF,$F4,$BF,$F7,$7F,$F6,$81,$27
  DEFB $00,$00,$03,$C0,$05,$E0,$0B,$20
  DEFB $16,$E0,$1D,$40,$29,$C0,$34,$90
  DEFB $54,$30,$5A,$78,$7B,$F8,$67,$C0
  DEFB $0D,$D0,$01,$30,$19,$F0,$19,$C8
  DEFB $12,$0C,$12,$04,$0A,$06,$0A,$06
  DEFB $0A,$1C,$0C,$7C,$05,$DC,$0B,$D8
  DEFB $03,$D8,$01,$D8,$01,$D0,$01,$D0
  DEFB $00,$D0,$00,$D0,$01,$E0,$01,$C0
  DEFB $01,$C0,$00,$C0,$01,$40,$01,$40
  DEFB $01,$C0,$01,$C0,$00,$40,$3F,$FC
  DEFB $DF,$FB,$AF,$F7,$D7,$F4,$6B,$F7
  DEFB $BB,$FA,$95,$F3,$2D,$E9,$2A,$EC
  DEFB $5A,$DE,$DE,$DF,$E6,$E3,$B1,$EB
  DEFB $87,$EC,$9B,$EF,$9B,$D3,$4B,$B0
  DEFB $4B,$A0,$57,$60,$57,$60,$57,$B8
  DEFB $37,$BE,$AF,$BB,$D7,$DB,$CF,$DB
  DEFB $BF,$DB,$BF,$EB,$BF,$EB,$7F,$EB
  DEFB $7F,$EB,$BF,$F7,$BF,$FB,$BF,$FB
  DEFB $7F,$FB,$BF,$FA,$BF,$FA,$BF,$FB
  DEFB $BF,$FB,$7F,$FA,$41,$27,$F8,$B7
  DEFB $00,$00,$03,$C0,$05,$E0,$0F,$20
  DEFB $0A,$E0,$11,$40,$1D,$C0,$2C,$90
  DEFB $34,$30,$2A,$78,$33,$F8,$77,$C0
  DEFB $6D,$D0,$01,$30,$1B,$F8,$1B,$C8
  DEFB $12,$08,$0A,$04,$0A,$04,$04,$04
  DEFB $04,$1C,$06,$7C,$02,$DC,$04,$D8
  DEFB $03,$D8,$03,$D8,$03,$D0,$01,$D0
  DEFB $01,$D0,$01,$B0,$03,$B0,$03,$A0
  DEFB $03,$A0,$01,$80,$00,$80,$00,$80
  DEFB $01,$A0,$01,$A0,$00,$80,$42,$10
  DEFB $63,$5C,$21,$10,$82,$94,$00,$00
  DEFB $00,$00,$00,$00,$42,$10,$00,$00
  DEFB $A5,$65,$E0,$38,$A0,$38,$A0,$38
  DEFB $86,$3D,$86,$3D,$02,$35,$42,$48
  DEFB $E3,$50,$A2,$30,$A1,$59,$A1,$38
  DEFB $62,$78,$82,$58,$21,$00,$43,$29
  DEFB $43,$29,$A5,$38,$65,$41,$64,$30
  DEFB $85,$28,$24,$61,$84,$28,$A3,$28
  DEFB $A3,$28,$A3,$28,$83,$28,$64,$28
  DEFB $85,$28,$85,$28,$62,$78,$E5,$60
  DEFB $A5,$50,$63,$40,$A3,$38,$40,$39
  DEFB $40,$39,$86,$58,$82,$0C,$A1,$38
  DEFB $A5,$3C,$82,$58,$63,$8C,$63,$58
  DEFB $62,$58,$42,$48,$E3,$50,$A2,$30
  DEFB $63,$84,$A4,$28,$63,$5C,$24,$90
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$A0,$28
  DEFB $84,$2C,$63,$28,$43,$30,$43,$30
  DEFB $21,$08,$61,$10,$21,$10,$41,$08
  DEFB $83,$38,$82,$94,$82,$49,$E0,$51
  DEFB $28,$88,$C5,$59,$42,$30,$42,$30
  DEFB $00,$00

; Packed room-layout templates
;
; 38 length-prefixed templates. Terminator at 7FB5; geometry is only partly
; decoded.
RoomTemplates:
  DEFB $04,$0F,$92,$05,$05,$0F,$89,$00
  DEFB $01,$06,$0F,$90,$04,$05,$06,$06
  DEFB $0F,$81,$04,$07,$06,$06,$0F,$A7
  DEFB $04,$07,$09,$05,$0F,$94,$00,$01
  DEFB $04,$0C,$3A,$00,$03,$0C,$3A,$04
  DEFB $0D,$3A,$09,$04,$0F,$93,$06,$04
  DEFB $0E,$3A,$02,$05,$0F,$C6,$04,$07
  DEFB $05,$0F,$C0,$00,$09,$05,$0F,$91
  DEFB $05,$02,$05,$0F,$CC,$03,$0A,$06
  DEFB $0F,$8D,$07,$05,$06,$05,$0F,$CC
  DEFB $07,$01,$04,$0F,$AB,$04,$05,$0F
  DEFB $B8,$0B,$02,$08,$0F,$A1,$00,$03
  DEFB $07,$0B,$01,$06,$03,$80,$02,$06
  DEFB $0A,$03,$07,$80,$03,$0B,$80,$07
  DEFB $0F,$92,$00,$07,$09,$02,$03,$03
  DEFB $3B,$04,$03,$3B,$03,$03,$0A,$3E
  DEFB $04,$07,$3B,$01,$05,$0F,$C7,$00
  DEFB $02,$05,$0F,$9F,$03,$02,$04,$0C
  DEFB $3A,$05,$04,$0F,$99,$03,$05,$0F
  DEFB $9F,$00,$03,$05,$0F,$8D,$01,$06
  DEFB $06,$0F,$CA,$00,$03,$01,$05,$0F
  DEFB $B8,$03,$0A,$05,$0F,$CE,$03,$05
  DEFB $05,$0F,$AB,$04,$0A,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$35,$C0,$C0,$00,$37,$C0,$B0
  DEFB $10,$30,$B0,$C0,$10,$30,$B0,$B0
  DEFB $20,$49,$C0,$70,$28,$21,$70,$C0
  DEFB $10,$35,$B0,$A0,$18,$31,$A0,$B0
  DEFB $30,$4D,$C0,$50,$20,$45,$C0,$80
  DEFB $18,$2F,$90,$C0,$18,$45,$C0,$90
  DEFB $10,$40,$C0,$A0,$10,$35,$A0,$C0
  DEFB $30,$30,$90,$90,$20,$30,$80,$C0
  DEFB $00,$80,$40,$C0,$20,$A0,$60,$E0
  DEFB $10,$90,$50,$D0,$30,$B0,$70,$F0
  DEFB $08,$88,$48,$C8,$28,$A8,$68,$E8
  DEFB $18,$98,$58,$D8,$38,$B8,$78,$F8
  DEFB $04,$84,$44,$C4,$24,$A4,$64,$E4
  DEFB $14,$94,$54,$D4,$34,$B4,$74,$F4
  DEFB $0C,$8C,$4C,$CC,$2C,$AC,$6C,$EC
  DEFB $1C,$9C,$5C,$DC,$3C,$BC,$7C,$FC
  DEFB $02,$82,$42,$C2,$22,$A2,$62,$E2
  DEFB $12,$92,$52,$D2,$32,$B2,$72,$F2
  DEFB $0A,$8A,$4A,$CA,$2A,$AA,$6A,$EA
  DEFB $1A,$9A,$5A,$DA,$3A,$BA,$7A,$FA
  DEFB $06,$86,$46,$C6,$26,$A6,$66,$E6
  DEFB $16,$96,$56,$D6,$36,$B6,$76,$F6
  DEFB $0E,$8E,$4E,$CE,$2E,$AE,$6E,$EE
  DEFB $1E,$9E,$5E,$DE,$3E,$BE,$7E,$FE
  DEFB $01,$81,$41,$C1,$21,$A1,$61,$E1
  DEFB $11,$91,$51,$D1,$31,$B1,$71,$F1
  DEFB $09,$89,$49,$C9,$29,$A9,$69,$E9
  DEFB $19,$99,$59,$D9,$39,$B9,$79,$F9
  DEFB $05,$85,$45,$C5,$25,$A5,$65,$E5
  DEFB $15,$95,$55,$D5,$35,$B5,$75,$F5
  DEFB $0D,$8D,$4D,$CD,$2D,$AD,$6D,$ED
  DEFB $1D,$9D,$5D,$DD,$3D,$BD,$7D,$FD
  DEFB $03,$83,$43,$C3,$23,$A3,$63,$E3
  DEFB $13,$93,$53,$D3,$33,$B3,$73,$F3
  DEFB $0B,$8B,$4B,$CB,$2B,$AB,$6B,$EB
  DEFB $1B,$9B,$5B,$DB,$3B,$BB,$7B,$FB
  DEFB $07,$87,$47,$C7,$27,$A7,$67,$E7
  DEFB $17,$97,$57,$D7,$37,$B7,$77,$F7
  DEFB $0F,$8F,$4F,$CF,$2F,$AF,$6F,$EF
  DEFB $1F,$9F,$5F,$DF,$3F,$BF,$7F,$FF
  DEFB $88,$00,$C8,$00,$38,$00,$78,$00
  DEFB $80,$08,$80,$01,$FB,$9C,$FB,$9C
  DEFB $80,$08,$80,$01,$00,$00,$00,$00
  DEFB $00,$00,$00,$9B,$00,$00,$00,$00
  DEFB $88,$00,$C8,$00,$38,$00,$7D,$00
  DEFB $80,$08,$80,$01,$FB,$9C,$FB,$9C
  DEFB $80,$08,$80,$01,$00,$00,$00,$00
  DEFB $00,$00,$00,$9B,$00,$00,$00,$00
  DEFB $98,$00,$80,$00,$80,$00,$00,$00
  DEFB $80,$08,$80,$01,$FB,$9C,$FB,$9C
  DEFB $80,$08,$80,$01

; Current room identifier
;
; New-game checkpoint is room 96. Transition routine E650 updates this byte.
CurrentRoomId:
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$98,$00,$80,$00
  DEFB $80,$00,$00,$00,$80,$08,$80,$01
  DEFB $FB,$9C,$FB,$9C,$80,$08,$80,$01
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$98,$00,$80,$00
  DEFB $80,$00,$00,$00,$80,$08,$80,$01
  DEFB $FB,$9C,$FB,$9C,$80,$08,$80,$01
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$98,$00,$80,$00
  DEFB $80,$00,$00,$00,$80,$08,$80,$01
  DEFB $FB,$9C,$FB,$9C,$80,$08,$80,$01
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$99,$9A,$80,$03
  DEFB $80,$03,$00,$24,$80,$08,$80,$01
  DEFB $FB,$9C,$FB,$9C,$80,$08,$80,$01
  DEFB $02,$00,$00,$00,$00,$00,$00,$00
  DEFB $42,$00,$00,$01,$99,$9A,$80,$03
  DEFB $80,$03,$00,$24,$80,$08,$80,$01
  DEFB $FB,$9C,$FB,$9C,$80,$08,$80,$01
  DEFB $02,$00,$00,$00,$00,$00,$00,$00
  DEFB $42,$00,$00,$01

; Player runtime record
;
; 32-byte record. Coordinates at offsets 02 and 04; Q-input test changed offset
; 02 from 72 to 70.
PlayerRecord:
  DEFB $00,$58,$00,$03,$00,$03,$00,$24
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$02
  DEFB $00,$02,$05,$0F,$CC,$03,$0A,$06
  DEFB $0F,$8D,$07,$05,$06,$05,$0F,$CC
  DEFB $07,$01,$04,$0F,$AB,$04,$05,$0F
  DEFB $B8,$0B,$02,$08,$0F,$A1,$00,$03
  DEFB $07,$0B,$01,$06,$03,$80,$02,$06
  DEFB $0A,$03,$07,$80,$03,$0B,$80,$07
  DEFB $0F,$92,$00,$07,$09,$02,$03,$03
  DEFB $3B,$04,$03,$3B,$03,$03,$0A,$3E
  DEFB $04,$07,$3B,$01,$05,$0F,$C7,$00
  DEFB $02,$05,$0F,$9F,$03,$02,$04,$0C
  DEFB $3A,$05,$04,$0F,$99,$03,$05,$0F
  DEFB $9F,$00,$03,$05,$0F,$8D,$01,$06
  DEFB $06,$0F,$CA,$00,$03,$01,$05,$0F
  DEFB $B8,$03,$0A,$05,$0F,$CE,$03,$05
  DEFB $05,$0F,$AB,$04,$0A,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$35,$C0,$C0,$00,$37,$C0,$B0
  DEFB $10,$30,$B0,$C0,$10,$30,$B0,$B0
  DEFB $20,$49,$C0,$70,$28,$21,$70,$C0
  DEFB $10,$35,$B0,$A0,$18,$31,$A0,$B0
  DEFB $30,$4D,$C0,$50,$20,$45,$C0,$80
  DEFB $18,$2F,$90,$C0,$18,$45,$C0,$90
  DEFB $10,$40,$C0,$A0,$10,$35,$A0,$C0
  DEFB $30,$30,$90,$90,$20,$30,$80,$C0
  DEFB $00,$80,$40,$C0,$20,$A0,$60,$E0
  DEFB $10,$90,$50,$D0,$30,$B0,$70,$F0
  DEFB $08,$88,$48,$C8,$28,$A8,$68,$E8
  DEFB $18,$98,$58,$D8,$38,$B8,$78,$F8
  DEFB $04,$84,$44,$C4,$24,$A4,$64,$E4
  DEFB $14,$94,$54,$D4,$34,$B4,$74,$F4
  DEFB $0C,$8C,$4C,$CC,$2C,$AC,$6C,$EC
  DEFB $1C,$9C,$5C,$DC,$3C,$BC,$7C,$FC
  DEFB $02,$82,$42,$C2,$22,$A2,$62,$E2
  DEFB $12,$92,$52,$D2,$32,$B2,$72,$F2
  DEFB $0A,$8A,$4A,$CA,$2A,$AA,$6A,$EA
  DEFB $1A,$9A,$5A,$DA,$3A,$BA,$7A,$FA
  DEFB $06,$86,$46,$C6,$26,$A6,$66,$E6
  DEFB $16,$96,$56,$D6,$36,$B6,$76,$F6
  DEFB $0E,$8E,$4E,$CE,$2E,$AE,$6E,$EE
  DEFB $1E,$9E,$5E,$DE,$3E,$BE,$7E,$FE
  DEFB $01,$81,$41,$C1,$21,$A1,$61,$E1
  DEFB $11,$91,$51,$D1,$31,$B1,$71,$F1
  DEFB $09,$89,$49,$C9,$29,$A9,$69,$E9
  DEFB $19,$99,$59,$D9,$39,$B9,$79,$F9
  DEFB $05,$85,$45,$C5,$25,$A5,$65,$E5
  DEFB $15,$95,$55,$D5,$35,$B5,$75,$F5
  DEFB $0D,$8D,$4D,$CD,$2D,$AD,$6D,$ED
  DEFB $1D,$9D,$5D,$DD,$3D,$BD,$7D,$FD
  DEFB $03,$83,$43,$C3,$23,$A3,$63,$E3
  DEFB $13,$93,$53,$D3,$33,$B3,$73,$F3
  DEFB $0B,$8B,$4B,$CB,$2B,$AB,$6B,$EB
  DEFB $1B,$9B,$5B,$DB,$3B,$BB,$7B,$FB
  DEFB $07,$87,$47,$C7,$27,$A7,$67,$E7
  DEFB $17,$97,$57,$D7,$37,$B7,$77,$F7
  DEFB $0F,$8F,$4F,$CF,$2F,$AF,$6F,$EF
  DEFB $1F,$9F,$5F,$DF,$3F,$BF,$7F,$FF
  DEFB $88,$00,$C8,$00,$38,$00,$78,$00
  DEFB $80,$08,$80,$01,$FB,$9C,$FB,$9C
  DEFB $80,$08,$80,$01,$00,$00,$00,$00
  DEFB $00,$00,$00,$9B,$00,$00,$00,$00
  DEFB $00,$FF,$FF,$FF,$FF,$88,$FF,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $FF,$FF,$FF,$00,$00,$00,$D2,$A4
  DEFB $9C,$F3,$D2,$A4,$00,$00,$00,$00
  DEFB $00,$54,$7F,$80,$14,$7F,$00,$4C
  DEFB $FF,$70,$84,$FF,$C1,$08,$00,$03
  DEFB $00,$0C,$00,$30,$00,$C0,$03,$00
  DEFB $0C,$00,$30,$00,$C0,$00,$C1,$08
  DEFB $00,$0F,$00,$0F,$00,$F0,$00,$F0
  DEFB $0F,$00,$0F,$00,$F0,$00,$F0,$00
  DEFB $7F,$FF,$FC,$7F,$FF,$FC,$7F,$FF
  DEFB $FC,$7F,$FF,$FC,$7F,$FE,$00,$00
  DEFB $00,$00,$7F,$FE,$3F,$FF,$FE,$3F
  DEFB $FF,$FE,$3F,$FF,$FE,$3F,$FF,$FE
  DEFB $80,$00,$02,$80,$00,$02,$80,$00
  DEFB $02,$80,$00,$02,$80,$01,$80,$00
  DEFB $00,$01,$80,$01,$40,$00,$01,$40
  DEFB $00,$01,$40,$00,$01,$40,$00,$01
  DEFB $80,$00,$02,$83,$F0,$02,$83,$F0
  DEFB $02,$80,$00,$02,$80,$00,$60,$00
  DEFB $00,$06,$00,$01,$40,$00,$01,$40
  DEFB $00,$01,$40,$00,$01,$40,$00,$01
  DEFB $80,$00,$02,$87,$E0,$02,$87,$E0
  DEFB $02,$80,$00,$02,$80,$00,$18,$00
  DEFB $00,$18,$00,$01,$40,$00,$01,$40
  DEFB $00,$01,$40,$00,$01,$40,$00,$01
  DEFB $80,$30,$02,$8E,$00,$02,$8E,$00
  DEFB $02,$80,$00,$02,$80,$00,$06,$00
  DEFB $00,$60,$3F,$01,$40,$00,$01,$40
  DEFB $00,$01,$40,$00,$01,$40,$00,$01
  DEFB $80,$CC,$02,$9E,$FF,$02,$9E,$FF
  DEFB $02,$80,$00,$02,$80,$07,$E2,$00
  DEFB $00,$40,$FF,$C1,$40,$00,$01,$40
  DEFB $F0,$01,$47,$C1,$F1,$40,$1C,$01
  DEFB $83,$03,$02,$BE,$FF,$02,$BE,$FF
  DEFB $02,$80,$00,$62,$80,$1F,$F2,$00
  DEFB $00,$41,$FF,$E1,$40,$7E,$C1,$41
  DEFB $F0,$01,$43,$80,$E1,$40,$1C,$01
  DEFB $8F,$CF,$C2,$BE,$E0,$02,$BE,$E0
  DEFB $02,$8F,$FF,$F2,$80,$3F,$F2,$00
  DEFB $00,$43,$FF,$F1,$40,$FF,$41,$43
  DEFB $F0,$01,$43,$80,$E1,$40,$3E,$01
  DEFB $80,$84,$02,$BE,$FF,$82,$BE,$FF
  DEFB $82,$8D,$FF,$F2,$80,$7F,$E2,$00
  DEFB $00,$43,$FF,$F1,$41,$F3,$01,$47
  DEFB $F0,$01,$43,$80,$E1,$40,$3E,$01
  DEFB $81,$02,$02,$BD,$FF,$82,$BD,$FF
  DEFB $82,$8F,$FF,$E2,$80,$FF,$E2,$00
  DEFB $00,$47,$FF,$F9,$43,$F5,$61,$4F
  DEFB $F3,$F1,$43,$80,$E1,$40,$77,$01
  DEFB $82,$01,$02,$A3,$E0,$02,$A3,$E0
  DEFB $02,$87,$E4,$02,$81,$FF,$C2,$00
  DEFB $00,$47,$FF,$F9,$43,$F4,$E1,$4F
  DEFB $71,$F1,$43,$80,$E1,$40,$77,$01
  DEFB $83,$FF,$02,$BF,$FF,$02,$BF,$FF
  DEFB $02,$84,$54,$02,$81,$FF,$82,$00
  DEFB $00,$47,$FF,$F9,$43,$E0,$01,$4E
  DEFB $71,$F1,$43,$FF,$E1,$40,$E3,$81
  DEFB $80,$00,$02,$BF,$FF,$02,$BF,$FF
  DEFB $02,$85,$44,$02,$80,$FE,$02,$00
  DEFB $00,$43,$FF,$F1,$43,$D7,$E1,$4C
  DEFB $73,$F1,$43,$FF,$E1,$40,$E3,$81
  DEFB $80,$00,$82,$BF,$80,$02,$BF,$80
  DEFB $02,$88,$78,$02,$86,$70,$02,$00
  DEFB $00,$43,$FF,$F1,$42,$37,$E1,$48
  DEFB $77,$F1,$43,$FF,$E1,$41,$C1,$C1
  DEFB $80,$00,$C2,$9F,$FC,$82,$9F,$FC
  DEFB $02,$88,$80,$02,$8F,$20,$02,$00
  DEFB $00,$41,$FF,$E1,$43,$F0,$01,$40
  DEFB $7F,$91,$43,$80,$E1,$41,$FF,$C1
  DEFB $8F,$FF,$E2,$8F,$FC,$CA,$8F,$FD
  DEFB $FA,$88,$80,$02,$8F,$80,$02,$00
  DEFB $00,$40,$FF,$C1,$43,$FB,$C1,$40
  DEFB $7F,$01,$43,$80,$E1,$43,$FF,$E1
  DEFB $8F,$FF,$F2,$80,$03,$FA,$80,$01
  DEFB $F2,$95,$00,$02,$9F,$C0,$02,$00
  DEFB $00,$40,$1E,$01,$41,$FB,$C1,$40
  DEFB $7E,$01,$43,$80,$E1,$43,$80,$E1
  DEFB $8F,$FF,$E2,$80,$01,$FA,$80,$01
  DEFB $F2,$91,$00,$02,$9F,$80,$02,$00
  DEFB $00,$40,$1C,$01,$40,$F8,$01,$40
  DEFB $7C,$01,$43,$80,$E1,$47,$00,$71
  DEFB $80,$00,$C2,$80,$00,$FA,$80,$01
  DEFB $FA,$9F,$00,$02,$9F,$00,$02,$00
  DEFB $00,$40,$38,$01,$40,$00,$01,$40
  DEFB $78,$01,$47,$C1,$F1,$47,$00,$71
  DEFB $80,$00,$82,$80,$00,$FA,$80,$01
  DEFB $FE,$80,$00,$02,$8E,$00,$02,$00
  DEFB $00,$40,$60,$01,$40,$00,$01,$40
  DEFB $00,$01,$40,$00,$01,$40,$00,$01
  DEFB $80,$00,$02,$80,$01,$FA,$80,$01
  DEFB $32,$80,$00,$02,$80,$00,$02,$00
  DEFB $00,$40,$00,$01,$40,$00,$01,$40
  DEFB $00,$01,$40,$00,$01,$40,$00,$01
  DEFB $80,$00,$02,$80,$00,$02,$80,$00
  DEFB $12,$80,$00,$02,$80,$00,$02,$00
  DEFB $00,$40,$00,$01,$40,$00,$01,$40
  DEFB $00,$01,$40,$00,$01,$40,$00,$01
  DEFB $80,$00,$02,$80,$00,$02,$80,$00
  DEFB $02,$80,$00,$02,$80,$00,$02,$00
  DEFB $00,$40,$00,$01,$40,$00,$01,$40
  DEFB $00,$01,$40,$00,$01,$40,$00,$01
  DEFB $7F,$FF,$FC,$7F,$FF,$FC,$7F,$FF
  DEFB $FC,$7F,$FF,$FC,$7F,$FF,$FC,$00
  DEFB $00,$3F,$FF,$FE,$3F,$FF,$FE,$3F
  DEFB $FF,$FE,$3F,$FF,$FE,$3F,$FF,$FE
  DEFB $00,$00,$00,$FE,$00,$00,$00,$03
  DEFB $01,$80,$00,$00,$0C,$FE,$60,$00
  DEFB $00,$33,$01,$98,$00,$00,$CC,$00
  DEFB $66,$00,$00,$B0,$00,$1A,$00,$00
  DEFB $A0,$00,$0A,$00,$00,$A0,$00,$0A
  DEFB $00,$00,$A0,$00,$0A,$00,$00,$A0
  DEFB $00,$0A,$00,$00,$A0,$00,$0A,$00
  DEFB $00,$A0,$00,$0A,$00,$00,$B0,$00
  DEFB $1A,$00,$00,$CC,$00,$66,$00,$00
  DEFB $33,$01,$98,$00,$00,$0C,$FE,$60
  DEFB $00,$00,$03,$01,$80,$00,$00,$00
  DEFB $FE,$00,$00,$00,$81,$0B,$00,$00
  DEFB $01,$80,$06,$60,$1F,$18,$63,$E8
  DEFB $59,$C8,$6E,$D8,$74,$E0,$1D,$80
  DEFB $06,$00,$00,$00,$7F,$FE,$1F,$F8
  DEFB $07,$E0,$01,$C0,$00,$C0,$00,$C0
  DEFB $00,$C0,$00,$E0,$01,$F8,$07,$FE
  DEFB $9F,$FF,$F8,$F5,$E1,$A8,$FF,$4D
  DEFB $FB,$77,$5B,$FD,$7B,$57,$FD,$BD
  DEFB $97,$FD,$9D,$4F,$FD,$BD,$DF,$FB
  DEFB $7B,$DF,$FB,$F7,$DC,$FB,$6F,$DB
  DEFB $FA,$5F,$D7,$FA,$BF,$D6,$FD,$DF
  DEFB $D9,$FB,$DF,$D1,$FB,$DF,$DF,$FB
  DEFB $DF,$9F,$FD,$DF,$9F,$FE,$DF,$9F
  DEFB $FE,$07,$08,$09,$0C,$00,$04,$0B
  DEFB $0A,$15,$16,$00,$18,$30,$48,$60
  DEFB $89,$A1,$B9,$D1,$E9,$82,$1B,$00
  DEFB $00,$00,$00,$00,$70,$00,$00,$50
  DEFB $00,$18,$D8,$00,$7E,$50,$01,$FF
  DEFB $A0,$07,$FF,$C0,$1F,$FF,$D8,$7F
  DEFB $FF,$0E,$5F,$FF,$DA,$67,$FF,$E6
  DEFB $F9,$FF,$9B,$F6,$7E,$7D,$3D,$99
  DEFB $A8,$14,$A7,$30,$06,$BB,$C0,$01
  DEFB $BF,$80,$00,$7C,$00,$00,$08,$00
  DEFB $00,$18,$00,$00,$18,$00,$00,$18
  DEFB $00,$00,$18,$00,$00,$72,$00,$01
  DEFB $EB,$80,$00,$7E,$00,$00,$18,$00
  DEFB $FF,$FF,$F1,$FF,$FF,$E0,$FF,$E7
  DEFB $E0,$FF,$01,$C0,$7F,$00,$E0,$1F
  DEFB $00,$F0,$07,$00,$E0,$01,$00,$80
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$03,$00,$E0,$07,$00,$F0
  DEFB $1F,$00,$FC,$7F,$00,$FE,$FF,$C1
  DEFB $FF,$FF,$C3,$FF,$FF,$C3,$FF,$FF
  DEFB $C3,$FF,$FF,$81,$FF,$7F,$00,$FE
  DEFB $3F,$00,$FC,$7F,$00,$FE,$FF,$81
  DEFB $FF,$FA,$FB,$DE,$BB,$DD,$FB,$DD
  DEFB $77,$DD,$8F,$DD,$EF,$DD,$EF,$21
  DEFB $28,$16,$9E,$D4,$60,$A7,$08,$74
  DEFB $D5,$88,$A7,$0A,$66,$A8,$4C,$A9
  DEFB $21,$28,$15,$9E,$D4,$60,$A7,$0A
  DEFB $84,$D5,$88,$A7,$09,$84,$A8,$6A
  DEFB $A9,$21,$28,$0F,$C8,$D3,$2F,$DA
  DEFB $07,$98,$D5,$D9,$88,$12,$F4,$D3
  DEFB $22,$A5,$12,$28,$19,$B8,$D6,$01
  DEFB $90,$0F,$13,$D6,$8B,$D6,$EF,$1B
  DEFB $EE,$FD,$DF,$FE,$DF,$FA,$DF,$FA
  DEFB $D7,$FA,$D3,$FA,$DB,$FA,$DB,$FA
  DEFB $DB,$FA,$DB,$FA,$DB,$DE,$DB,$DD
  DEFB $E7,$DD,$EF,$DD,$EF,$DD,$EF,$DD
  DEFB $EF,$D3,$EF,$CB,$EF,$0B,$EF,$FD
  DEFB $EF,$FE,$DF,$FA,$BF,$FA,$BF,$FA
  DEFB $B7,$FA,$BB,$FA,$BB,$FA,$BB,$FA
  DEFB $BB,$FA,$3B,$DE,$BB,$DD,$7B,$DD
  DEFB $7B,$DD,$77,$DD,$97,$DD,$EF,$D3
  DEFB $EF,$CB,$EF,$1B,$CE,$FD,$DF,$FE
  DEFB $DF,$FA,$D7,$FA,$DB,$FA,$DB,$FA
  DEFB $DB,$FA,$DB,$FA,$DB,$FA,$DB,$FA
  DEFB $DB,$DE,$DB,$DD,$DB,$DD,$DB,$DD
  DEFB $EB,$DD,$EB,$DD,$F7,$D3,$EF,$CB
  DEFB $E9,$0B,$E8,$7E,$48,$FD,$7E,$D3
  DEFB $FB,$79,$D7,$FB,$C7,$D6,$FB,$DF
  DEFB $D1,$FA,$DF,$DF,$FA,$DF,$BF,$FD
  DEFB $DF,$BD,$FB,$DF,$B9,$FB,$DF,$B8
  DEFB $FB,$DF,$B8,$FD,$DF,$B8,$FE,$9D
  DEFB $5B,$7D,$5A,$FB,$B1,$E7,$6D,$97
  DEFB $9D,$77,$AC,$F7,$C3,$F7,$D3,$F7
  DEFB $D3,$DD,$BB,$1D,$7B,$DD,$7B,$DD
  DEFB $7B,$DD,$B3,$C3,$D3,$DD,$D3,$1D
  DEFB $D2,$03,$D2,$81,$1B,$00,$00,$01
  DEFB $80,$07,$80,$1F,$80,$7E,$80,$78
  DEFB $80,$60,$80,$40,$80,$40,$80,$40
  DEFB $80,$41,$C0,$47,$F0,$5F,$FC,$7F
  DEFB $FE,$5F,$FA,$47,$E2,$61,$86,$58
  DEFB $9A,$46,$E2,$41,$82,$40,$82,$40
  DEFB $82,$40,$82,$40,$80,$00,$80,$00
  DEFB $80,$00,$80,$7F,$FE,$1F,$FC,$07
  DEFB $FC,$01,$FC,$00,$FC,$00,$FC,$60
  DEFB $FC,$78,$FC,$78,$FC,$78,$FC,$18
  DEFB $F0,$00,$C0,$00,$80,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$18,$18,$78,$1C,$78,$1C,$78
  DEFB $1C,$78,$BC,$7D,$FC,$7F,$FC,$7F
  DEFB $FC,$82,$19,$00,$30,$00,$00,$C8
  DEFB $00,$03,$38,$00,$0C,$C8,$00,$33
  DEFB $08,$00,$4C,$08,$00,$48,$04,$00
  DEFB $48,$04,$00,$48,$04,$00,$48,$04
  DEFB $00,$24,$04,$00,$24,$0E,$00,$24
  DEFB $31,$80,$24,$C0,$60,$27,$00,$18
  DEFB $24,$00,$68,$23,$01,$88,$20,$C6
  DEFB $08,$30,$38,$18,$2C,$10,$68,$23
  DEFB $11,$88,$00,$D6,$00,$00,$38,$00
  DEFB $00,$10,$00,$00,$10,$00,$FF,$E0
  DEFB $FF,$3F,$C0,$FF,$0F,$C0,$FF,$03
  DEFB $C0,$FF,$00,$C0,$FF,$00,$C0,$FF
  DEFB $00,$80,$FF,$00,$80,$FF,$00,$80
  DEFB $FF,$00,$80,$FF,$01,$80,$FF,$01
  DEFB $00,$FE,$01,$00,$F8,$01,$00,$E0
  DEFB $01,$00,$C0,$01,$00,$C0,$01,$00
  DEFB $C0,$01,$00,$C0,$01,$00,$C0,$01
  DEFB $00,$C0,$01,$00,$C0,$3B,$00,$EE
  DEFB $FF,$80,$FF,$FF,$E3,$FF,$FF,$E3
  DEFB $FF,$83,$25,$00,$00,$10,$00,$00
  DEFB $00,$7C,$00,$00,$01,$FF,$00,$00
  DEFB $07,$FF,$C0,$00,$1F,$FF,$F0,$00
  DEFB $7F,$FF,$D0,$01,$FF,$FF,$10,$07
  DEFB $FF,$FC,$10,$1F,$FF,$F1,$90,$3F
  DEFB $FF,$E6,$10,$4F,$FF,$20,$10,$73
  DEFB $FC,$20,$30,$7C,$F0,$20,$D0,$7F
  DEFB $03,$23,$10,$7F,$4C,$2C,$10,$7F
  DEFB $40,$31,$90,$7F,$40,$E6,$10,$7F
  DEFB $43,$20,$10,$7F,$4C,$20,$30,$7F
  DEFB $70,$20,$D0,$7F,$43,$23,$10,$7F
  DEFB $4C,$2C,$10,$7F,$40,$31,$90,$7F
  DEFB $40,$E6,$10,$7F,$43,$20,$10,$7F
  DEFB $4C,$20,$30,$7F,$70,$20,$E0,$7F
  DEFB $43,$23,$20,$7F,$4C,$2C,$C0,$7F
  DEFB $40,$33,$00,$3F,$40,$CC,$00,$2F
  DEFB $43,$30,$00,$33,$4C,$C0,$00,$3C
  DEFB $73,$00,$00,$0F,$4C,$00,$00,$03
  DEFB $F0,$00,$00,$00,$C0,$00,$00,$FF
  DEFB $FF,$C1,$FF,$FF,$7F,$00,$FF,$FF
  DEFB $1F,$00,$FC,$FF,$07,$00,$F0,$FF
  DEFB $01,$00,$E0,$7F,$00,$00,$E0,$1F
  DEFB $00,$00,$E0,$07,$00,$00,$E0,$01
  DEFB $00,$00,$E0,$00,$00,$00,$E0,$00
  DEFB $00,$00,$E0,$00,$00,$00,$E0,$00
  DEFB $00,$00,$E0,$00,$00,$00,$E0,$00
  DEFB $00,$00,$E0,$00,$00,$00,$E0,$00
  DEFB $00,$00,$E0,$00,$00,$00,$E0,$00
  DEFB $00,$00,$E0,$00,$00,$00,$E0,$00
  DEFB $00,$00,$E0,$00,$00,$00,$E0,$00
  DEFB $00,$00,$E0,$00,$00,$00,$E0,$00
  DEFB $00,$00,$E0,$00,$00,$00,$E0,$00
  DEFB $00,$00,$F0,$00,$00,$00,$F0,$00
  DEFB $00,$00,$F8,$00,$00,$00,$FC,$01
  DEFB $00,$00,$FF,$01,$00,$C0,$FF,$01
  DEFB $00,$F0,$FF,$01,$00,$FC,$FF,$03
  DEFB $00,$FF,$FF,$0F,$C0,$FF,$FF,$3F
  DEFB $F0,$FF,$FF,$82,$18,$00,$00,$00
  DEFB $01,$F0,$00,$03,$18,$00,$02,$E8
  DEFB $00,$02,$08,$00,$02,$08,$00,$01
  DEFB $F0,$00,$01,$18,$00,$07,$5E,$00
  DEFB $1F,$1F,$80,$7F,$FE,$80,$5F,$F8
  DEFB $80,$47,$E1,$80,$61,$A6,$80,$59
  DEFB $38,$80,$47,$60,$80,$41,$A0,$80
  DEFB $41,$00,$80,$41,$00,$80,$41,$00
  DEFB $80,$41,$00,$00,$01,$00,$00,$01
  DEFB $00,$00,$01,$00,$00,$7F,$F0,$FF
  DEFB $3F,$E0,$FF,$1F,$C0,$FF,$1F,$C0
  DEFB $FF,$1F,$C0,$FF,$1F,$C0,$FF,$3F
  DEFB $E0,$FF,$1F,$80,$FF,$07,$00,$FE
  DEFB $01,$00,$FC,$00,$00,$FC,$00,$00
  DEFB $FC,$00,$00,$FC,$00,$00,$FC,$00
  DEFB $00,$FC,$00,$60,$FC,$18,$70,$FC
  DEFB $38,$7A,$FC,$38,$7E,$FC,$38,$7E
  DEFB $FC,$38,$FE,$FE,$3D,$FE,$FF,$3F
  DEFB $FE,$FF,$3F,$FE,$FF,$81,$11,$00
  DEFB $10,$00,$7C,$01,$FF,$07,$FF,$1F
  DEFB $FD,$7F,$C5,$3F,$05,$4C,$07,$B4
  DEFB $05,$B8,$07,$B8,$05,$B8,$0F,$78
  DEFB $0C,$78,$30,$78,$C0,$3F,$00,$0C
  DEFB $00,$FF,$C1,$7F,$00,$1F,$00,$07
  DEFB $00,$01,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$C0,$00,$F0,$01
  DEFB $FC,$03,$FF,$41,$11,$C9,$8C,$00
  DEFB $10,$00,$7C,$01,$FF,$07,$FF,$1F
  DEFB $FD,$7F,$C5,$3F,$25,$4C,$57,$B2
  DEFB $A5,$B9,$57,$BA,$A5,$B9,$57,$7A
  DEFB $8C,$79,$30,$78,$C0,$3F,$00,$0C
  DEFB $00,$41,$11,$C9,$8C,$00,$10,$00
  DEFB $7C,$01,$FF,$07,$FF,$1F,$FD,$7F
  DEFB $C5,$3F,$15,$4C,$A7,$B1,$55,$BA
  DEFB $A7,$B9,$55,$BA,$A7,$79,$4C,$7A
  DEFB $30,$78,$C0,$3F,$00,$0C,$00,$81
  DEFB $19,$00,$00,$07,$80,$1F,$80,$3F
  DEFB $80,$7F,$00,$7C,$00,$70,$00,$64
  DEFB $40,$05,$F0,$07,$FC,$1F,$FF,$3F
  DEFB $FE,$1F,$F8,$07,$E0,$01,$80,$00
  DEFB $00,$07,$80,$01,$80,$01,$80,$01
  DEFB $80,$00,$7F,$7F,$80,$00,$80,$00
  DEFB $80,$00,$80,$1F,$FE,$07,$FC,$01
  DEFB $FC,$01,$FC,$00,$FE,$00,$FF,$C0
  DEFB $FD,$00,$F0,$09,$C0,$07,$00,$03
  DEFB $00,$01,$00,$03,$80,$07,$E0,$1F
  DEFB $F8,$1F,$FC,$0F,$FC,$1F,$FC,$3F
  DEFB $FC,$3F,$00,$01,$00,$00,$00,$01
  DEFB $FC,$7F,$FC,$7F,$FC,$81,$1A,$06
  DEFB $00,$19,$00,$35,$00,$65,$00,$A5
  DEFB $00,$A5,$00,$A5,$00,$A4,$80,$A2
  DEFB $80,$93,$C0,$57,$F0,$5F,$FC,$7F
  DEFB $FE,$5F,$FA,$47,$E2,$59,$9A,$66
  DEFB $A6,$61,$C6,$41,$C2,$41,$C2,$40
  DEFB $82,$40,$82,$40,$80,$00,$80,$00
  DEFB $80,$00,$80,$07,$FF,$03,$FE,$01
  DEFB $FE,$00,$FE,$00,$FE,$00,$FE,$00
  DEFB $FE,$00,$FC,$00,$FC,$00,$F0,$00
  DEFB $C0,$00,$80,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$10,$08,$38
  DEFB $18,$38,$18,$78,$1C,$78,$1C,$78
  DEFB $BC,$7D,$FC,$7F,$FC,$7F,$FC,$42
  DEFB $19,$9E,$8A,$00,$30,$00,$00,$C8
  DEFB $00,$03,$38,$00,$0C,$D8,$00,$33
  DEFB $A8,$00,$7D,$58,$00,$7A,$A8,$00
  DEFB $7D,$54,$00,$7A,$AC,$00,$7D,$54
  DEFB $00,$3E,$AC,$00,$3D,$5E,$00,$3E
  DEFB $BB,$80,$3D,$D5,$60,$3F,$AA,$B8
  DEFB $3D,$55,$78,$3F,$AB,$E8,$3F,$D7
  DEFB $E8,$3F,$FF,$E8,$2F,$F7,$E0,$33
  DEFB $F7,$98,$00,$F6,$00,$00,$30,$00
  DEFB $00,$20,$00,$00,$30,$00,$42,$19
  DEFB $9E,$8A,$00,$30,$00,$00,$F8,$00
  DEFB $03,$F8,$00,$0F,$F8,$00,$37,$F8
  DEFB $00,$77,$F8,$00,$77,$FC,$00,$77
  DEFB $FC,$00,$77,$FC,$00,$77,$FC,$00
  DEFB $37,$FC,$00,$37,$F2,$00,$37,$CF
  DEFB $80,$37,$3F,$E0,$34,$FF,$F8,$33
  DEFB $FF,$E8,$3C,$FF,$98,$3F,$3E,$68
  DEFB $3F,$C9,$98,$0F,$F6,$60,$33,$F9
  DEFB $98,$00,$FA,$00,$00,$38,$00,$00
  DEFB $00,$00,$00,$18,$00,$81,$23,$03
  DEFB $00,$1C,$C0,$73,$C0,$6E,$C0,$6C
  DEFB $40,$69,$40,$6A,$40,$68,$C0,$6D
  DEFB $C0,$2F,$40,$4C,$40,$60,$40,$68
  DEFB $C0,$6A,$40,$68,$C0,$6A,$40,$68
  DEFB $C0,$6A,$40,$68,$C0,$6A,$40,$68
  DEFB $C0,$6A,$40,$68,$C0,$6C,$C0,$6C
  DEFB $C0,$6C,$C0,$68,$40,$6A,$40,$6A
  DEFB $40,$6A,$40,$6A,$40,$68,$C0,$6B
  DEFB $C0,$3F,$00,$0C,$00,$07,$FC,$00
  DEFB $F8,$00,$F8,$00,$F8,$00,$F8,$00
  DEFB $F8,$00,$F8,$00,$F8,$00,$F8,$00
  DEFB $F8,$00,$F8,$00,$F8,$00,$F8,$00
  DEFB $F8,$00,$F8,$00,$F8,$00,$F8,$00
  DEFB $F8,$00,$F8,$00,$F8,$00,$F8,$00
  DEFB $F8,$00,$F8,$00,$F8,$00,$F8,$00
  DEFB $F8,$00,$F8,$00,$F8,$00,$F8,$00
  DEFB $F8,$00,$F8,$00,$F8,$00,$F8,$01
  DEFB $FC,$03,$FF,$82,$22,$00,$02,$00
  DEFB $00,$0F,$80,$00,$3F,$E0,$00,$FF
  DEFB $F8,$03,$FF,$FE,$0F,$FF,$FA,$3F
  DEFB $FF,$E2,$FF,$FF,$8A,$DF,$FE,$3A
  DEFB $AF,$F8,$FA,$D5,$E3,$FA,$AA,$8F
  DEFB $FA,$D5,$BF,$FA,$AA,$BE,$7A,$D5
  DEFB $BD,$BA,$AA,$BB,$3A,$D5,$BA,$BA
  DEFB $AA,$B9,$7A,$D5,$BC,$FA,$AA,$BF
  DEFB $FA,$D5,$BF,$BA,$AA,$BE,$FA,$D5
  DEFB $BB,$E2,$AA,$BF,$86,$D5,$BE,$18
  DEFB $6A,$B8,$64,$1D,$A1,$84,$66,$86
  DEFB $18,$59,$98,$60,$46,$61,$80,$62
  DEFB $86,$00,$1A,$98,$00,$07,$E0,$00
  DEFB $01,$80,$00,$FF,$0F,$FE,$FF,$03
  DEFB $F8,$FF,$00,$E0,$3F,$00,$80,$0F
  DEFB $00,$00,$03,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$80,$00,$00
  DEFB $80,$00,$00,$80,$00,$00,$80,$00
  DEFB $00,$E0,$00,$00,$F8,$00,$00,$FE
  DEFB $01,$80,$FF,$07,$E0,$FF,$1F,$F8
  DEFB $FF,$3F,$FC,$FF,$CF,$FB,$FF,$F7
  DEFB $FB,$FF,$4F,$F7,$FF,$E7,$F3,$FF
  DEFB $1B,$6E,$FE,$FD,$9F,$FD,$FE,$FF
  DEFB $FD,$FA,$FF,$FD,$FA,$7F,$FE,$FA
  DEFB $7F,$FF,$FA,$BF,$FF,$FA,$CF,$FF
  DEFB $FA,$EF,$FF,$FA,$EF,$FF,$FA,$EF
  DEFB $FF,$DE,$EF,$FF,$DD,$EF,$FF,$DD
  DEFB $EF,$FF,$DD,$EF,$FF,$DD,$EF,$FF
  DEFB $DD,$EF,$FF,$DB,$EF,$FF,$CB,$EF
  DEFB $FF,$4B,$EF,$FF,$FF,$87,$FF,$FF
  DEFB $7B,$FF,$FF,$7D,$FE,$FF,$EB,$FD
  DEFB $FF,$A1,$FC,$FF,$CE,$FA,$FF,$48
  DEFB $F5,$7F,$1B,$F5,$BF,$B5,$F6,$BF
  DEFB $AB,$FA,$BF,$A7,$FA,$BF,$1F,$FB
  DEFB $3F,$7F,$FA,$BF,$F8,$F9,$BF,$E7
  DEFB $C7,$BF,$9F,$BF,$BF,$3F,$B6,$BF
  DEFB $BF,$B9,$BF,$BF,$C5,$DF,$F0,$FB
  DEFB $DF,$FF,$FB,$DF,$FF,$FB,$DF,$BF
  DEFB $FD,$DF,$9F,$FE,$DF,$9F,$FE,$BB
  DEFB $51,$BD,$69,$5D,$AB,$CE,$AA,$EE
  DEFB $B2,$C7,$A9,$9F,$7B,$7F,$7A,$FC
  DEFB $79,$B3,$5B,$2B,$5B,$9B,$B8,$FB
  DEFB $7B,$FB,$7B,$FB,$7B,$FB,$B3,$FB
  DEFB $D3,$FB,$D3,$FD,$DF,$FE,$BF,$FA
  DEFB $BF,$FA,$BB,$FA,$D9,$FA,$DD,$FA
  DEFB $DD,$FA,$DD,$FA,$DD,$FA,$BD,$DE
  DEFB $B9,$DD,$BB,$DD,$C3,$DD,$EF,$DD
  DEFB $EF,$DD,$EF,$D3,$EF,$CB,$EF,$0B
  DEFB $EF,$81,$15,$00,$00,$07,$80,$08
  DEFB $40,$19,$C0,$1A,$40,$18,$80,$09
  DEFB $E0,$07,$40,$11,$C0,$3A,$D0,$7A
  DEFB $D8,$7B,$58,$7B,$58,$7D,$B8,$7D
  DEFB $E0,$3D,$90,$26,$70,$3D,$E0,$1F
  DEFB $80,$06,$00,$00,$00,$1F,$FE,$0F
  DEFB $FC,$07,$F8,$03,$F8,$03,$F8,$03
  DEFB $F8,$07,$F0,$07,$F8,$03,$F0,$01
  DEFB $E0,$00,$C0,$00,$C0,$00,$C0,$00
  DEFB $C0,$00,$E0,$01,$E0,$01,$E0,$01
  DEFB $F0,$03,$F8,$07,$FE,$9F,$FF,$81
  DEFB $13,$01,$C0,$0F,$F8,$1F,$FE,$2B
  DEFB $61,$54,$81,$6B,$29,$D6,$29,$AA
  DEFB $A9,$D4,$A9,$AC,$A9,$D4,$A1,$AC
  DEFB $81,$D4,$29,$AC,$03,$D4,$8C,$AC
  DEFB $30,$D4,$C0,$3F,$00,$0C,$00,$0F
  DEFB $E0,$07,$80,$03,$00,$01,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$C0,$00
  DEFB $F0,$00,$FC,$03,$FF,$82,$1A,$00
  DEFB $00,$00,$00,$00,$18,$00,$00,$68
  DEFB $00,$01,$88,$00,$06,$08,$00,$18
  DEFB $E8,$00,$60,$28,$01,$8E,$C8,$06
  DEFB $19,$88,$18,$56,$08,$60,$B2,$08
  DEFB $41,$E3,$28,$41,$00,$A8,$40,$79
  DEFB $E8,$40,$83,$48,$43,$1A,$D8,$44
  DEFB $65,$60,$49,$F9,$80,$47,$E6,$00
  DEFB $5B,$D8,$00,$5C,$E0,$00,$59,$80
  DEFB $00,$46,$00,$00,$58,$00,$00,$60
  DEFB $00,$00,$00,$00,$00,$FF,$FF,$E7
  DEFB $FF,$FF,$C1,$FF,$7F,$C0,$FF,$1F
  DEFB $C0,$FF,$07,$C0,$FF,$01,$C0,$7F
  DEFB $00,$C0,$1F,$00,$C0,$07,$00,$C0
  DEFB $01,$00,$C0,$00,$00,$C0,$00,$00
  DEFB $C0,$00,$00,$C0,$00,$00,$C0,$00
  DEFB $00,$C0,$00,$00,$C0,$00,$00,$E0
  DEFB $00,$00,$F8,$00,$00,$FE,$00,$80
  DEFB $FF,$00,$E0,$FF,$00,$F8,$FF,$00
  DEFB $FE,$FF,$80,$FF,$FF,$E0,$FF,$FF
  DEFB $F9,$FF,$FF,$42,$1A,$D5,$91,$00
  DEFB $00,$00,$00,$00,$18,$00,$00,$68
  DEFB $00,$01,$88,$00,$06,$08,$00,$18
  DEFB $E8,$00,$61,$88,$01,$82,$28,$06
  DEFB $03,$48,$18,$07,$08,$64,$0F,$28
  DEFB $4C,$66,$08,$54,$69,$88,$55,$86
  DEFB $88,$55,$9E,$88,$58,$6C,$98,$41
  DEFB $8C,$60,$41,$E9,$80,$41,$A6,$00
  DEFB $47,$18,$00,$59,$60,$00,$41,$80
  DEFB $00,$46,$00,$00,$58,$00,$00,$60
  DEFB $00,$00,$00,$00,$00,$82,$18,$00
  DEFB $00,$20,$00,$00,$70,$00,$00,$D0
  DEFB $00,$01,$D8,$00,$07,$88,$00,$1C
  DEFB $88,$00,$73,$88,$00,$FE,$88,$03
  DEFB $F3,$88,$04,$1C,$88,$08,$C7,$88
  DEFB $0B,$F1,$D8,$0C,$0C,$D0,$72,$43
  DEFB $70,$2C,$0D,$20,$33,$F3,$C0,$3C
  DEFB $CF,$60,$3F,$3F,$00,$7F,$7F,$80
  DEFB $1F,$7E,$00,$07,$78,$00,$01,$60
  DEFB $00,$00,$80,$00,$00,$00,$00,$FF
  DEFB $FF,$F1,$FF,$FF,$E0,$FF,$7F,$E0
  DEFB $FF,$1F,$C0,$FF,$07,$C0,$FF,$01
  DEFB $C0,$FF,$00,$C0,$3F,$00,$C0,$1F
  DEFB $00,$C0,$0F,$00,$C0,$07,$00,$C0
  DEFB $07,$00,$C0,$01,$00,$E0,$00,$00
  DEFB $E0,$01,$00,$F0,$01,$00,$F8,$01
  DEFB $00,$F0,$01,$00,$F8,$00,$00,$FC
  DEFB $01,$00,$FE,$07,$80,$FF,$1F,$E0
  DEFB $FF,$7F,$F8,$FF,$FF,$FE,$FF,$3F
  DEFB $FC,$FF,$CF,$FB,$FF,$F7,$FB,$FF
  DEFB $4F,$F7,$FF,$E7,$FB,$FF,$1B,$F6
  DEFB $FF,$FD,$EF,$FF,$FE,$DF,$FF,$FA
  DEFB $BF,$FF,$FA,$BF,$FF,$FA,$BF,$FF
  DEFB $FA,$77,$FF,$FA,$77,$F7,$FA,$77
  DEFB $E9,$FA,$77,$F6,$FA,$F7,$F5,$DE
  DEFB $EF,$F7,$DD,$EF,$FB,$DD,$CF,$FC
  DEFB $DD,$2F,$FF,$DD,$EF,$FF,$DD,$EF
  DEFB $FF,$D3,$EF,$FF,$CB,$EF,$FF,$0B
  DEFB $EF,$FF,$0C,$00,$04,$45,$0C,$00
  DEFB $08,$15,$05,$40,$42,$25,$40,$01
  DEFB $52,$01,$41,$01,$02,$10,$51,$18
  DEFB $02,$00,$05,$40,$0A,$45,$07,$10
  DEFB $02,$04,$03,$14,$02,$54,$17,$01
  DEFB $66,$D9,$55,$54,$12,$44,$41,$55
  DEFB $B6,$44,$00,$59,$42,$80,$01,$44
  DEFB $56,$08,$21,$94,$16,$01,$15,$40
  DEFB $61,$61,$0C,$00,$00,$45,$0C,$00
  DEFB $41,$15,$45,$40,$07,$01,$00,$01
  DEFB $57,$05,$11,$01,$03,$24,$51,$18
  DEFB $01,$60,$05,$40,$0A,$45,$07,$10
  DEFB $01,$54,$03,$54,$02,$04,$17,$41
  DEFB $66,$49,$55,$80,$16,$04,$42,$09
  DEFB $46,$04,$10,$6C,$22,$54,$61,$44
  DEFB $26,$05,$61,$84,$16,$00,$55,$40
  DEFB $51,$60,$00,$00,$00,$F0,$03,$00
  DEFB $00,$00,$E0,$03,$00,$00,$00,$C0
  DEFB $03,$00,$00,$00,$C0,$07,$00,$00
  DEFB $00,$C0,$0F,$00,$00,$00,$E0,$7F
  DEFB $00,$00,$00,$E0,$FF,$03,$00,$00
  DEFB $E0,$FF,$1F,$00,$00,$F0,$FF,$FF
  DEFB $00,$00,$F8,$FF,$FF,$07,$00,$FC
  DEFB $FF,$FF,$3F,$00,$FF,$80,$00,$80
  DEFB $00,$80,$00,$00,$00,$03,$08,$22
  DEFB $01,$FB,$9C,$00,$00,$80,$00,$80
  DEFB $00,$80,$00,$00,$00,$0F,$08,$22
  DEFB $01,$FB,$9C,$00,$00,$80,$00,$80
  DEFB $00,$80,$00,$00,$00,$1B,$08,$22
  DEFB $01,$FB,$9C,$00,$00,$80,$00,$80
  DEFB $00,$80,$00,$00,$00,$27,$08,$22
  DEFB $01,$FB,$9C,$00,$00,$80,$00,$90
  DEFB $00,$70,$00,$00,$00,$10,$10,$1C
  DEFB $09,$D1,$B0,$82,$16,$00,$00,$00
  DEFB $03,$F0,$00,$0C,$0C,$00,$10,$04
  DEFB $00,$0C,$18,$00,$13,$E4,$00,$1C
  DEFB $1C,$00,$17,$FC,$00,$74,$67,$00
  DEFB $3D,$56,$80,$35,$57,$60,$1D,$5D
  DEFB $50,$1D,$54,$B0,$15,$54,$A0,$15
  DEFB $54,$50,$15,$74,$50,$15,$54,$28
  DEFB $15,$54,$28,$1D,$5C,$10,$0F,$F8
  DEFB $00,$03,$E0,$00,$00,$00,$00,$3F
  DEFB $F0,$FF,$0F,$C0,$FF,$07,$80,$FF
  DEFB $03,$80,$FF,$03,$80,$FF,$03,$80
  DEFB $FF,$03,$80,$FF,$01,$00,$FF,$00
  DEFB $00,$FE,$01,$00,$F8,$01,$00,$F0
  DEFB $03,$00,$E0,$03,$00,$E0,$03,$00
  DEFB $F0,$03,$80,$E0,$03,$80,$E0,$03
  DEFB $80,$C0,$03,$80,$C1,$03,$80,$E3
  DEFB $03,$08,$1B,$06,$08,$13,$17,$FF
  DEFB $FF,$02,$16,$16,$D2,$B4,$14,$B5
  DEFB $80,$0A,$00,$06,$1E,$78,$68,$68
  DEFB $30,$30,$30,$00,$9F,$07,$01,$80
  DEFB $C0,$C0,$E1,$E1,$E1,$F3,$99,$81
  DEFB $00,$00,$F8,$FF,$FF,$07,$00,$FC
  DEFB $FF,$FF,$3F,$00,$FF,$80,$00,$80
  DEFB $00,$80,$00,$00,$00,$03,$08,$22
  DEFB $01,$FB,$9C,$00,$00,$80,$00,$80
  DEFB $00,$80,$00,$00,$00,$0F,$08,$22
  DEFB $01,$FB,$9C,$00,$00,$80,$00,$80
  DEFB $00,$80,$00,$00,$00,$1B,$08,$22
  DEFB $01,$FB,$9C,$00,$00,$80,$00,$80
  DEFB $00,$80,$00,$00,$00,$27,$08,$22
  DEFB $01,$FB,$9C,$00,$00,$80,$00,$90
  DEFB $00,$70,$00,$00,$00,$10,$10,$1C
  DEFB $09,$D1,$B0,$82,$16,$00,$00,$00
  DEFB $03,$F0,$00,$0C,$0C,$00,$10,$04
  DEFB $00,$0C,$18,$00,$13,$E4,$00,$1C
  DEFB $1C,$00,$17,$FC,$00,$74,$67,$00
  DEFB $3D,$56,$80,$35,$57,$60,$1D,$5D
  DEFB $50,$1D,$54,$B0,$15,$54,$A0,$15
  DEFB $54,$50,$15,$74,$50,$15,$54,$28
  DEFB $15,$54,$28,$1D,$5C,$10,$0F,$F8
  DEFB $00,$03,$E0,$00,$00,$00,$00,$3F
  DEFB $F0,$FF,$0F,$C0,$FF,$07,$80,$FF
  DEFB $03,$80,$FF,$03,$80,$FF,$03,$80
  DEFB $FF,$03,$80,$FF,$01,$00,$FF,$00
  DEFB $00,$FE,$01,$00,$F8,$01,$00,$F0
  DEFB $03,$00,$E0,$03,$00,$E0,$03,$00
  DEFB $F0,$03,$80,$E0,$03,$80,$E0,$03
  DEFB $80,$C0,$03,$80,$C1,$03,$80,$E3
  DEFB $03,$08,$1B,$06,$08,$13,$17,$FF
  DEFB $FF,$02,$16,$16,$D2,$B4,$14,$B5
  DEFB $80,$0A,$00,$06,$1E,$78,$68,$68
  DEFB $30,$30,$30,$00,$9F,$07,$01,$80
  DEFB $C0,$C0,$E1,$E1,$E1,$F3,$99,$81
  DEFB $FF,$F0,$7F,$E0,$3F,$C0,$7F,$80
  DEFB $3F,$80,$1F,$00,$1F,$00,$0F,$00
  DEFB $07,$00,$07,$00,$07,$00,$07,$00
  DEFB $07,$00,$0F,$80,$07,$00,$07,$00
  DEFB $03,$00,$03,$00,$07,$00,$07,$00
  DEFB $03,$00,$03,$40,$03,$80,$C0,$D0
  DEFB $F8,$C4,$C9,$A8,$FF,$FF,$FF,$81
  DEFB $25,$00,$00,$02,$00,$02,$00,$27
  DEFB $20,$57,$50,$47,$10,$4A,$90,$32
  DEFB $60,$02,$00,$02,$00,$02,$00,$02
  DEFB $00,$02,$00,$02,$00,$02,$00,$02
  DEFB $00,$02,$00,$02,$00,$02,$00,$02
  DEFB $00,$02,$00,$02,$00,$02,$00,$02
  DEFB $00,$0F,$80,$12,$40,$0F,$80,$02
  DEFB $00,$02,$00,$0A,$80,$07,$00,$08
  DEFB $80,$12,$40,$12,$40,$22,$20,$20
  DEFB $20,$20,$20,$BF,$FF,$1F,$FF,$1B
  DEFB $FB,$01,$F0,$00,$E0,$00,$E0,$00
  DEFB $E0,$01,$F0,$13,$F9,$1F,$FF,$1F
  DEFB $FF,$1F,$FF,$1F,$FF,$1F,$FF,$1F
  DEFB $FF,$1F,$FF,$1F,$FF,$1F,$FF,$1F
  DEFB $FF,$1F,$FF,$1F,$FF,$1F,$FF,$1F
  DEFB $FF,$0F,$FE,$07,$FC,$03,$F8,$07
  DEFB $FC,$0F,$FC,$0F,$FE,$07,$FC,$0F
  DEFB $FE,$07,$FC,$03,$F8,$03,$F8,$11
  DEFB $F1,$31,$F1,$F1,$F1,$83,$22,$00
  DEFB $00,$00,$00,$00,$00,$03,$E0,$00
  DEFB $38,$07,$00,$00,$FC,$1A,$00,$00
  DEFB $1E,$14,$00,$00,$0A,$34,$00,$00
  DEFB $0A,$34,$00,$00,$0A,$2C,$00,$00
  DEFB $0A,$68,$00,$00,$0E,$58,$00,$1F
  DEFB $06,$50,$00,$3A,$C6,$E0,$00,$41
  DEFB $66,$60,$00,$01,$A4,$60,$00,$00
  DEFB $64,$40,$00,$00,$24,$40,$00,$00
  DEFB $24,$80,$00,$00,$22,$80,$00,$00
  DEFB $32,$80,$00,$00,$13,$38,$00,$00
  DEFB $13,$64,$00,$00,$09,$E0,$00,$00
  DEFB $09,$C0,$00,$00,$0A,$00,$00,$00
  DEFB $1F,$80,$00,$00,$6A,$60,$00,$00
  DEFB $42,$20,$00,$00,$60,$60,$00,$00
  DEFB $7F,$E0,$00,$00,$7F,$E0,$00,$00
  DEFB $3F,$C0,$00,$00,$5F,$A0,$00,$00
  DEFB $20,$40,$00,$00,$1F,$80,$00,$FF
  DEFB $FF,$1F,$F8,$FF,$E3,$2F,$F0,$FF
  DEFB $C0,$07,$F8,$7F,$80,$03,$FF,$BF
  DEFB $00,$83,$FF,$BF,$06,$81,$FF,$7F
  DEFB $07,$81,$FF,$FF,$07,$81,$FF,$FF
  DEFB $07,$C0,$FF,$07,$07,$C0,$FF,$03
  DEFB $0C,$E0,$FF,$01,$08,$F0,$FF,$00
  DEFB $00,$F0,$FF,$3D,$80,$F0,$FF,$7F
  DEFB $80,$F8,$FF,$FF,$81,$F8,$FF,$FF
  DEFB $01,$FC,$FF,$FF,$01,$FC,$FF,$FF
  DEFB $01,$E0,$FF,$FF,$03,$C0,$FF,$FF
  DEFB $03,$80,$FF,$FF,$07,$D0,$FF,$FF
  DEFB $07,$F8,$FF,$FF,$07,$FC,$FF,$FF
  DEFB $01,$F8,$FF,$FF,$00,$F0,$FF,$FF
  DEFB $00,$F0,$FF,$FF,$00,$F0,$FF,$FF
  DEFB $00,$F0,$FF,$FF,$00,$F0,$FF,$FF
  DEFB $01,$F8,$FF,$FF,$00,$F0,$FF,$FF
  DEFB $01,$F8,$FF,$FF,$03,$FC,$FF,$21
  DEFB $28,$17,$C6,$D3,$2D,$DA,$08,$88
  DEFB $D4,$5B,$DA,$09,$16,$A6,$F8,$A6
  DEFB $21,$28,$14,$9C,$D4,$5E,$A7,$0C
  DEFB $EE,$D4,$86,$A7,$08,$BC,$A7,$A2
  DEFB $A8,$21,$28,$14,$9E,$D4,$60,$A7
  DEFB $0E,$06,$D5,$88,$A7,$06,$DC,$A7
  DEFB $C2,$A8,$21,$28,$16,$9E,$D4,$60
  DEFB $A7,$08,$22,$D5,$13,$D8,$0A,$F2
  DEFB $A7,$D8,$A8,$21,$28,$14,$9E,$D4
  DEFB $60,$A7,$0B,$32,$D5,$88,$A7,$09
  DEFB $16,$A8,$FC,$A8,$21,$28,$15,$9C
  DEFB $D4,$5E,$A7,$0A,$48,$D5,$86,$A7
  DEFB $09,$2E,$A8,$14,$A9,$C3,$FF,$E7
  DEFB $FF,$81,$14,$00,$00,$00,$78,$00
  DEFB $44,$00,$54,$00,$54,$00,$12,$03
  DEFB $92,$07,$DA,$07,$DA,$00,$92,$03
  DEFB $12,$03,$54,$03,$54,$03,$44,$C3
  DEFB $78,$33,$00,$04,$C0,$0F,$C0,$0F
  DEFB $80,$00,$00,$FF,$E1,$FF,$C0,$FF
  DEFB $80,$FF,$80,$FF,$80,$3F,$00,$1F
  DEFB $00,$0F,$00,$0F,$00,$1F,$00,$1F
  DEFB $00,$1F,$80,$1F,$80,$1C,$80,$10
  DEFB $C0,$00,$E0,$03,$F8,$07,$F8,$07
  DEFB $FC,$0F,$FE,$82,$1E,$00,$00,$00
  DEFB $00,$06,$00,$00,$1F,$80,$00,$7E
  DEFB $60,$01,$F9,$90,$07,$E7,$50,$1F
  DEFB $9C,$A8,$7E,$72,$A8,$59,$CA,$B8
  DEFB $47,$2A,$68,$42,$A9,$E8,$42,$A7
  DEFB $D8,$41,$9F,$68,$41,$7D,$88,$61
  DEFB $F6,$68,$59,$D9,$A8,$47,$66,$28
  DEFB $41,$98,$28,$41,$60,$28,$41,$40
  DEFB $28,$41,$40,$68,$41,$41,$98,$41
  DEFB $46,$78,$41,$59,$F8,$41,$67,$E0
  DEFB $41,$1F,$80,$61,$7E,$00,$19,$F8
  DEFB $00,$07,$E0,$00,$01,$80,$00,$FF
  DEFB $9F,$FF,$FF,$07,$FE,$FF,$01,$F8
  DEFB $7F,$00,$F0,$1F,$00,$E0,$07,$00
  DEFB $E0,$00,$00,$C0,$00,$00,$C0,$00
  DEFB $00,$C0,$00,$00,$C0,$00,$00,$C0
  DEFB $00,$00,$C0,$00,$00,$C0,$00,$00
  DEFB $C0,$00,$00,$C0,$00,$00,$C0,$00
  DEFB $00,$C0,$00,$00,$C0,$00,$00,$C0
  DEFB $00,$00,$C0,$00,$00,$C0,$00,$00
  DEFB $C0,$00,$00,$C0,$00,$00,$C0,$00
  DEFB $00,$E0,$00,$00,$F8,$00,$00,$FE
  DEFB $01,$80,$FF,$07,$E0,$FF,$1F,$F8
  DEFB $FF,$81,$15,$00,$00,$00,$78,$01
  DEFB $FC,$07,$FA,$1F,$E2,$7F,$9A,$DE
  DEFB $1A,$E9,$AA,$F1,$B2,$F2,$B2,$F3
  DEFB $02,$F3,$1A,$F0,$7A,$F1,$E2,$F7
  DEFB $9A,$F6,$6A,$F1,$B8,$F6,$E0,$F3
  DEFB $80,$76,$00,$10,$00,$FF,$E1,$7F
  DEFB $C0,$1F,$80,$07,$00,$01,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$80,$00
  DEFB $E0,$00,$F8,$00,$FE,$81,$FF,$81
  DEFB $23,$00,$00,$07,$00,$05,$80,$05
  DEFB $C0,$03,$C0,$01,$C0,$03,$60,$63
  DEFB $60,$19,$60,$0F,$A0,$09,$A0,$08
  DEFB $C0,$08,$C0,$08,$C0,$08,$C0,$08
  DEFB $40,$08,$40,$08,$40,$08,$40,$08
  DEFB $00,$08,$00,$08,$00,$08,$00,$08
  DEFB $00,$08,$00,$08,$00,$08,$00,$08
  DEFB $00,$08,$00,$08,$00,$08,$00,$6B
  DEFB $00,$1C,$00,$36,$00,$C1,$80,$1F
  DEFB $FF,$0F,$FE,$0F,$FC,$0F,$F8,$1F
  DEFB $F8,$3F,$F8,$19,$F0,$00,$F0,$01
  DEFB $F0,$07,$F0,$07,$F0,$47,$F8,$47
  DEFB $F8,$47,$F8,$47,$F8,$C7,$F8,$C7
  DEFB $F8,$C7,$F8,$C7,$F8,$C7,$FD,$C7
  DEFB $FF,$C7,$FF,$C7,$FF,$C7,$FF,$C7
  DEFB $FF,$C7,$FF,$C7,$FF,$C7,$FF,$C7
  DEFB $FF,$C7,$FF,$01,$FF,$00,$FE,$01
  DEFB $FF,$00,$FE,$10,$FC,$82,$11,$00
  DEFB $00,$00,$01,$FE,$00,$07,$F2,$00
  DEFB $1F,$C1,$00,$7F,$01,$00,$6C,$01
  DEFB $00,$54,$00,$80,$6A,$00,$80,$56
  DEFB $01,$C0,$6A,$03,$60,$55,$0D,$90
  DEFB $23,$B6,$60,$39,$D9,$80,$1E,$66
  DEFB $00,$07,$98,$00,$01,$E0,$00,$00
  DEFB $00,$00,$7F,$80,$FF,$0F,$00,$FF
  DEFB $07,$00,$FF,$01,$00,$FE,$00,$00
  DEFB $FE,$00,$00,$FE,$00,$00,$FC,$00
  DEFB $00,$FC,$00,$00,$F8,$00,$00,$F0
  DEFB $00,$00,$E0,$01,$00,$F0,$01,$00
  DEFB $F8,$03,$00,$FE,$07,$80,$FF,$1F
  DEFB $E0,$FF,$7F,$F8,$FF,$81,$19,$00
  DEFB $00,$00,$68,$00,$68,$00,$78,$00
  DEFB $68,$00,$5C,$00,$E6,$00,$F8,$01
  DEFB $F8,$01,$F8,$03,$F8,$07,$78,$0F
  DEFB $78,$0F,$F0,$1F,$70,$1B,$D0,$3D
  DEFB $D0,$3D,$50,$7F,$50,$7D,$50,$7B
  DEFB $50,$27,$50,$31,$D8,$0F,$E0,$03
  DEFB $00,$FF,$E9,$FF,$C0,$FF,$C0,$FF
  DEFB $C0,$FF,$C0,$FF,$80,$7F,$00,$7F
  DEFB $80,$3F,$C0,$3F,$C0,$1F,$C0,$0F
  DEFB $C0,$07,$C0,$07,$E0,$03,$E0,$03
  DEFB $E0,$01,$E0,$01,$E0,$00,$E0,$00
  DEFB $E0,$00,$E0,$01,$E0,$01,$C0,$03
  DEFB $E0,$0F,$F8,$80,$10,$00,$03,$0C
  DEFB $30,$C0,$00,$00,$03,$0C,$30,$C0
  DEFB $03,$0C,$30,$C0,$00,$3F,$0F,$03
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$C0,$F0,$FC,$00,$00,$00
  DEFB $03,$00,$0C,$00,$30,$00,$C0,$03
  DEFB $00,$0C,$00,$30,$03,$2C,$0C,$23
  DEFB $30,$20,$C0,$20,$63,$20,$5C,$20
  DEFB $48,$20,$48,$20,$48,$20,$48,$20
  DEFB $48,$20,$48,$20,$48,$20,$48,$20
  DEFB $48,$20,$48,$20,$48,$20,$48,$20
  DEFB $48,$20,$48,$20,$48,$20,$48,$20
  DEFB $48,$20,$48,$20,$48,$20,$48,$20
  DEFB $48,$30,$48,$0C,$48,$03,$70,$00
  DEFB $C0,$FF,$3F,$FF,$0F,$FF,$03,$FF
  DEFB $00,$3F,$00,$0F,$00,$03,$00,$01
  DEFB $00,$01,$00,$01,$00,$01,$00,$01
  DEFB $00,$01,$00,$01,$C0,$01,$C0,$01
  DEFB $C0,$01,$C0,$01,$C0,$01,$C0,$01
  DEFB $C0,$01,$C0,$01,$C0,$01,$C0,$01
  DEFB $C0,$01,$C0,$01,$C0,$01,$C0,$01
  DEFB $C0,$01,$C0,$01,$C0,$01,$C0,$01
  DEFB $C0,$01,$C0,$01,$C0,$01,$C0,$03
  DEFB $C0,$0F,$E0,$3F,$F0,$00,$00,$00
  DEFB $C0,$03,$30,$0C,$0C,$30,$02,$C0
  DEFB $0E,$00,$36,$00,$CA,$03,$0A,$0C
  DEFB $12,$30,$32,$C0,$D2,$03,$92,$0D
  DEFB $52,$3A,$92,$C9,$52,$0A,$92,$09
  DEFB $52,$0A,$92,$09,$52,$0A,$92,$09
  DEFB $52,$0A,$92,$09,$52,$0A,$92,$09
  DEFB $52,$0A,$92,$09,$52,$0A,$92,$09
  DEFB $52,$0A,$92,$09,$52,$0A,$92,$09
  DEFB $52,$0A,$92,$0D,$52,$03,$92,$00
  DEFB $DC,$00,$30,$00,$00,$FF,$FC,$3F
  DEFB $F0,$0F,$C0,$03,$80,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$04,$00,$07
  DEFB $00,$07,$00,$07,$00,$07,$00,$07
  DEFB $00,$07,$00,$07,$00,$07,$00,$07
  DEFB $00,$07,$00,$07,$00,$07,$00,$07
  DEFB $00,$07,$00,$07,$00,$07,$00,$07
  DEFB $00,$07,$00,$07,$00,$0F,$00,$3F
  DEFB $80,$FF,$C0,$FF,$F3,$11,$3B,$22
  DEFB $25,$9B,$71,$9B,$19,$3F,$9B,$8B
  DEFB $9B,$11,$38,$22,$BD,$9B,$0D,$9C
  DEFB $16,$E1,$9B,$31,$9C,$81,$19,$00
  DEFB $00,$00,$10,$00,$10,$00,$30,$00
  DEFB $F0,$43,$C0,$4E,$40,$7E,$60,$72
  DEFB $60,$13,$E0,$13,$E0,$3E,$E0,$3D
  DEFB $C0,$3F,$40,$3C,$40,$31,$C0,$17
  DEFB $00,$1C,$40,$11,$00,$04,$40,$11
  DEFB $00,$04,$40,$11,$00,$04,$00,$10
  DEFB $00,$FF,$E7,$FF,$E3,$FF,$E3,$FF
  DEFB $E0,$3D,$E0,$08,$F0,$00,$F8,$00
  DEFB $F0,$00,$F0,$01,$F0,$03,$F0,$01
  DEFB $F0,$01,$F8,$01,$F8,$01,$F8,$01
  DEFB $F8,$03,$FC,$03,$F8,$03,$FC,$03
  DEFB $F8,$03,$FC,$03,$F8,$03,$FC,$03
  DEFB $FF,$C3,$FF,$00,$00,$00,$89

; Code block (provisional classification)
;
; Used by the routines at LoadRoom, 6D01, InitialiseRoomState, 7084, 71E4,
; DrawSpeechGlyph, E1AE, E26D, E417, E4A0, E5F2, E6E0, E7E9, E900, E9EF, EA53,
; TitleAndOptions, PollControls, EDE6, F247, F43C, F941, FB48, FBE1, FCA2, FE45
; and FFAE.
  ADD A,L
  LD L,A
  LD A,$00
  ADC A,H
  LD H,A
  RET

; Unidentified data
  DEFB $04,$78,$C8,$01,$F8,$F5,$E1,$A8
  DEFB $04,$78,$C0,$01,$C7,$CD,$D8,$DD
  DEFB $DE,$DC,$D6,$20,$80,$01,$00,$FF
  DEFB $00,$00,$00,$10,$20,$30,$40,$50
  DEFB $60,$70,$80,$90,$A0,$B0,$C0,$D0
  DEFB $E0,$F0,$01,$11,$21,$31,$41,$51
  DEFB $61,$71,$81,$91,$A1,$B1,$C1,$D1
  DEFB $E1,$F1,$02,$12,$22,$32,$42,$52
  DEFB $62,$72,$82,$92,$A2,$B2,$C2,$D2
  DEFB $E2,$F2,$03,$13,$23,$33,$43,$53
  DEFB $63,$73,$83,$93,$A3,$B3,$C3,$D3
  DEFB $E3,$F3,$04,$14,$24,$34,$44,$54
  DEFB $64,$74,$84,$94,$A4,$B4,$C4,$D4
  DEFB $E4,$F4,$05,$15,$25,$35,$45,$55
  DEFB $65,$75,$85,$95,$A5,$B5,$C5,$D5
  DEFB $E5,$F5,$06,$16,$26,$36,$46,$56
  DEFB $66,$76,$86,$96,$A6,$B6,$C6,$D6
  DEFB $E6,$F6,$07,$17,$27,$37,$47,$57
  DEFB $67,$77,$87,$97,$A7,$B7,$C7,$D7
  DEFB $E7,$F7,$08,$18,$28,$38,$48,$58
  DEFB $68,$78,$88,$98,$A8,$B8,$C8,$D8
  DEFB $E8,$F8,$09,$19,$29,$39,$49,$59
  DEFB $69,$79,$89,$99,$A9,$B9,$C9,$D9
  DEFB $E9,$F9,$0A,$1A,$2A,$3A,$4A,$5A
  DEFB $6A,$7A,$8A,$9A,$AA,$BA,$CA,$DA
  DEFB $EA,$FA,$0B,$1B,$2B,$3B,$4B,$5B
  DEFB $6B,$7B,$8B,$9B,$AB,$BB,$CB,$DB
  DEFB $EB,$FB,$0C,$1C,$2C,$3C,$4C,$5C
  DEFB $6C,$7C,$8C,$9C,$AC,$BC,$CC,$DC
  DEFB $EC,$FC,$0D,$1D,$2D,$3D,$4D,$5D
  DEFB $6D,$7D,$8D,$9D,$AD,$BD,$CD,$DD
  DEFB $ED,$FD,$0E,$1E,$2E,$3E,$4E,$5E
  DEFB $6E,$7E,$8E,$9E,$AE,$BE,$CE,$DE
  DEFB $EE,$FE,$0F,$1F,$2F,$3F,$4F,$5F
  DEFB $6F,$7F,$8F,$9F,$AF,$BF,$CF,$DF
  DEFB $EF,$FF

; Verified speech font starts with space
;
; Space and A-Z occupy 27 glyphs of six bytes each, ending at 9EA1.
SpeechFont:
  DEFB $FC,$FC,$FC,$FC,$FC,$FC,$DC,$AC
  DEFB $74,$04,$74,$74,$0C,$74,$0C,$74
  DEFB $74,$0C,$8C,$74,$7C,$7C,$74,$8C
  DEFB $1C,$6C,$74,$74,$6C,$1C,$04,$7C
  DEFB $0C,$7C,$7C,$04,$04,$7C,$0C,$7C
  DEFB $7C,$7C,$8C,$74,$7C,$44,$74,$8C
  DEFB $74,$74,$04,$74,$74,$74,$8C,$DC
  DEFB $DC,$DC,$DC,$8C,$F4,$F4,$F4,$F4
  DEFB $74,$8C,$6C,$5C,$3C,$5C,$6C,$74
  DEFB $7C,$7C,$7C,$7C,$7C,$04,$74,$24
  DEFB $54,$74,$74,$74,$74,$34,$54,$54
  DEFB $64,$74,$8C,$74,$74,$74,$74,$8C
  DEFB $0C,$74,$74,$0C,$7C,$7C,$8C,$74
  DEFB $74,$54,$64,$8C,$0C,$74,$74,$0C
  DEFB $6C,$74,$8C,$7C,$8C,$F4,$74,$8C
  DEFB $04,$DC,$DC,$DC,$DC,$DC,$74,$74
  DEFB $74,$74,$74,$8C,$74,$74,$74,$74
  DEFB $AC,$DC,$74,$74,$54,$54,$24,$74
  DEFB $74,$AC,$DC,$DC,$AC,$74,$74,$74
  DEFB $AC,$DC,$DC,$DC,$04,$EC,$DC,$BC
  DEFB $7C,$04,$FC,$FC,$FC,$FC,$FC,$BC
  DEFB $FC,$FC,$FC,$FC,$DC,$BC,$8C,$74
  DEFB $EC,$DC,$FC,$DC,$DC,$DC,$DC,$DC
  DEFB $FC,$DC,$EC,$DC,$FC,$FC,$FC,$FC
  DEFB $8C,$74,$64,$54,$34,$8C,$DC,$9C
  DEFB $DC,$DC,$DC,$8C,$8C,$74,$F4,$8C
  DEFB $7C,$04,$8C,$74,$CC,$F4,$74,$8C
  DEFB $EC,$CC,$AC,$6C,$04,$EC,$04,$7C
  DEFB $0C,$F4,$74,$8C,$8C,$7C,$0C,$74
  DEFB $74,$8C,$04,$F4,$EC,$DC,$BC,$BC
  DEFB $8C,$74,$8C,$74,$74,$8C,$8C,$74
  DEFB $74,$84,$F4,$8C,$34,$2C,$DC,$BC
  DEFB $64,$64,$C1,$39,$00,$00,$00,$03
  DEFB $00,$0C,$00,$31,$00,$C0,$03,$01
  DEFB $0C,$00,$30,$01,$C0,$00,$00,$01
  DEFB $80,$00,$00,$01,$80,$00,$00,$01
  DEFB $80,$00,$00,$01,$80,$00,$00,$01
  DEFB $80,$00,$00,$01,$80,$00,$00,$01
  DEFB $80,$00,$00,$01,$80,$00,$00,$01
  DEFB $80,$00,$00,$01,$80,$00,$00,$01
  DEFB $80,$00,$00,$01,$80,$00,$00,$01
  DEFB $80,$00,$00,$01,$80,$00,$00,$01
  DEFB $80,$00,$00,$01,$80,$00,$00,$01
  DEFB $80,$00,$00,$01,$80,$00,$00,$01
  DEFB $80,$00,$00,$01,$80,$00,$00,$03
  DEFB $80,$0C,$00,$30,$80,$C0,$03,$00
  DEFB $8C,$00,$30,$00,$C0,$00,$81,$29
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00

; Special room-transition triples
;
; 46 triples: current room, proposed adjacent room, replacement room.
; Terminator at A0A6.
RoomTransitionRemaps:
  DEFB $20,$1F,$CD,$CD,$CE,$20,$9C,$9B
  DEFB $52,$52,$53,$9C,$9C,$9D,$F5,$F5
  DEFB $F4,$9C,$8C,$8D,$E5,$E5,$E4,$8C
  DEFB $F7,$E7,$27,$27,$37,$F7,$F9,$E9
  DEFB $29,$29,$39,$F9,$F9,$FA,$3A,$3A
  DEFB $39,$F9,$18,$08,$13,$13,$23,$18
  DEFB $3A,$3B,$F0,$F0,$EF,$3A,$C2,$B2
  DEFB $95,$95,$A5,$C2,$85,$84,$15,$15
  DEFB $16,$85,$0A,$FA,$FF,$FF,$0F,$0A
  DEFB $9F,$9E,$78,$78,$79,$9F,$EF,$F0
  DEFB $A7,$A7,$A6,$EF,$AF,$B0,$35,$35
  DEFB $34,$AF,$A8,$98,$6C,$6C,$7C,$A8
  DEFB $6C,$6B,$8F,$8F,$90,$6C,$C2,$C3
  DEFB $AA,$AA,$A9,$C2,$6F,$70,$10,$10
  DEFB $0F,$6F,$F3,$03,$0E,$0E,$FE,$F3
  DEFB $F4,$04,$0F,$0F,$FF,$F4,$3F,$4F
  DEFB $FB,$FB,$EB,$3F,$AA,$AB,$CE,$CE
  DEFB $CD,$AA,$00,$81,$26,$00,$00,$03
  DEFB $00,$06,$80,$0D,$C0,$0E,$C0,$13
  DEFB $80,$14,$80,$2B,$00,$2A,$E0,$2E
  DEFB $F0,$4D,$F0,$53,$C0,$5B,$D0,$77
  DEFB $D0,$2F,$D0,$2B,$C8,$30,$C8,$30
  DEFB $48,$70,$44,$50,$2C,$68,$20,$0E
  DEFB $20,$07,$A0,$06,$E0,$06,$E0,$03
  DEFB $60,$03,$60,$03,$60,$01,$60,$00
  DEFB $E0,$01,$C0,$01,$80,$01,$40,$03
  DEFB $C0,$03,$40,$02,$40,$03,$60,$01
  DEFB $80,$3F,$FF,$DF,$FC,$6F,$FD,$B7
  DEFB $FB,$77,$FB,$CB,$FD,$2B,$FD,$D5
  DEFB $F8,$55,$F7,$75,$EF,$B2,$EF,$CA
  DEFB $E3,$DA,$EB,$EE,$EB,$F5,$EB,$D5
  DEFB $D3,$0D,$D3,$0D,$D2,$0E,$AA,$0A
  DEFB $B4,$16,$C4,$71,$F4,$EF,$F5,$6F
  DEFB $F7,$6F,$F7,$DF,$F6,$DF,$F6,$DF
  DEFB $F6,$BF,$F6,$7F,$F7,$BF,$FB,$BF
  DEFB $FD,$BF,$FA,$DF,$FB,$DF,$FA,$5F
  DEFB $FA,$DF,$F6,$BF,$F9,$81,$27,$00
  DEFB $00,$01,$80,$03,$C0,$06,$E0,$05
  DEFB $60,$0A,$C0,$0A,$C0,$1A,$C0,$35
  DEFB $B0,$2B,$B8,$25,$78,$6E,$E0,$55
  DEFB $E8,$7D,$E8,$23,$E8,$0C,$E8,$0C
  DEFB $24,$1C,$14,$14,$14,$04,$0A,$02
  DEFB $0E,$03,$08,$03,$E8,$03,$F8,$01
  DEFB $B8,$01,$B8,$01,$B8,$01,$B8,$01
  DEFB $D8,$00,$D8,$00,$D0,$00,$F0,$00
  DEFB $F0,$00,$D0,$00,$D0,$00,$B0,$00
  DEFB $B0,$00,$D0,$00,$D8,$7F,$FE,$BF
  DEFB $FD,$DF,$FB,$6F,$F7,$AF,$F6,$57
  DEFB $FB,$57,$FB,$5B,$F3,$AD,$ED,$D5
  DEFB $DD,$A5,$DE,$76,$E7,$AA,$D7,$BE
  DEFB $D7,$C5,$D7,$33,$D7,$37,$A4,$3B
  DEFB $A8,$2B,$A8,$27,$50,$5F,$70,$DF
  DEFB $90,$DF,$D7,$DF,$DF,$BF,$DD,$BF
  DEFB $DD,$BF,$DD,$BF,$DD,$BF,$DB,$7F
  DEFB $DB,$7F,$EB,$7F,$EF,$7F,$EF,$7F
  DEFB $EB,$7F,$EB,$7F,$ED,$7F,$ED,$7F
  DEFB $EB,$7F,$DB,$81,$27,$00,$00,$01
  DEFB $80,$03,$C0,$07,$60,$06,$E0,$0D
  DEFB $40,$15,$C0,$1A,$C0,$2B,$B0,$35
  DEFB $B8,$2B,$78,$6A,$E0,$5D,$E8,$7D
  DEFB $E8,$27,$E8,$0C,$E8,$0C,$34,$0C
  DEFB $14,$04,$14,$04,$04,$04,$0A,$03
  DEFB $0E,$03,$C0,$03,$F8,$03,$B8,$01
  DEFB $B8,$01,$98,$01,$98,$01,$98,$01
  DEFB $B8,$01,$30,$01,$B0,$01,$B0,$01
  DEFB $A0,$00,$A0,$00,$E0,$00,$E0,$00
  DEFB $90,$00,$C0,$7F,$FE,$BF,$FD,$DF
  DEFB $FB,$EF,$F6,$6F,$F7,$B7,$FA,$AB
  DEFB $FB,$5B,$F3,$D5,$ED,$AD,$DD,$D5
  DEFB $DE,$56,$E7,$BA,$D7,$BE,$D7,$E5
  DEFB $D7,$33,$D7,$37,$AC,$37,$A8,$2F
  DEFB $A8,$2F,$A0,$2F,$50,$DF,$70,$DF
  DEFB $83,$DF,$DF,$DF,$DD,$BF,$DD,$BF
  DEFB $D9,$BF,$D9,$BF,$D9,$BF,$DD,$BF
  DEFB $EC,$BF,$ED,$BF,$ED,$BF,$F5,$7F
  DEFB $F5,$7F,$F7,$7F,$F7,$7F,$E9,$7F
  DEFB $F3,$81,$27,$00,$00,$01,$80,$03
  DEFB $C0,$05,$60,$06,$E0,$0A,$C0,$16
  DEFB $C0,$19,$40,$36,$B0,$35,$B8,$35
  DEFB $78,$6A,$E0,$75,$E8,$7D,$E8,$2F
  DEFB $E8,$0C,$E8,$04,$34,$04,$04,$04
  DEFB $04,$04,$04,$04,$02,$07,$86,$07
  DEFB $F0,$03,$BC,$03,$BC,$03,$BC,$01
  DEFB $9C,$01,$9C,$01,$9C,$03,$98,$03
  DEFB $18,$03,$18,$03,$18,$03,$08,$01
  DEFB $08,$01,$08,$03,$18,$03,$9C,$00
  DEFB $C0,$7F,$FE,$BF,$FD,$DF,$FB,$AF
  DEFB $F6,$6F,$F7,$57,$FB,$6B,$FB,$9B
  DEFB $F2,$6D,$ED,$AD,$DD,$AD,$DE,$56
  DEFB $E7,$AE,$D7,$BE,$D7,$F5,$D7,$33
  DEFB $D7,$2F,$AC,$2F,$A0,$2F,$A0,$2F
  DEFB $A0,$2F,$40,$EF,$61,$EF,$8F,$DF
  DEFB $BD,$DF,$BD,$DF,$BD,$BF,$B9,$BF
  DEFB $B9,$BF,$B9,$DF,$D9,$DF,$DA,$DF
  DEFB $DA,$DF,$DA,$DF,$D6,$BF,$D6,$BF
  DEFB $D6,$DF,$DA,$DF,$B9,$3F,$C3,$81
  DEFB $26,$00,$00,$03,$00,$05,$80,$0D
  DEFB $C0,$0B,$40,$1A,$80,$15,$80,$15
  DEFB $00,$35,$60,$2B,$70,$56,$F0,$5D
  DEFB $C0,$33,$D0,$4F,$D0,$0F,$A0,$0B
  DEFB $A0,$08,$90,$10,$10,$10,$10,$10
  DEFB $10,$18,$10,$0C,$18,$0F,$C8,$0E
  DEFB $F8,$0E,$70,$0E,$38,$06,$38,$06
  DEFB $18,$06,$18,$0E,$38,$0C,$38,$0C
  DEFB $18,$0C,$18,$04,$08,$04,$08,$04
  DEFB $18,$06,$1C,$0F,$00,$3F,$FF,$DF
  DEFB $FE,$AF,$FD,$B7,$FB,$D7,$FA,$5B
  DEFB $FD,$AB,$FD,$AB,$F8,$AD,$F6,$D5
  DEFB $EE,$6A,$EF,$BA,$F3,$CD,$EB,$F2
  DEFB $EB,$F5,$F5,$D7,$F5,$17,$E9,$0B
  DEFB $E8,$0B,$E8,$0B,$E8,$1B,$E8,$37
  DEFB $D8,$F7,$D3,$77,$DF,$77,$EE,$77
  DEFB $DD,$6F,$DD,$6F,$DB,$6F,$DB,$77
  DEFB $DD,$B7,$DD,$B7,$DB,$B7,$DB,$AF
  DEFB $D7,$AF,$D7,$AF,$DB,$6F,$BB,$D7
  DEFB $FF,$FC,$DF,$FB,$EF,$F7,$D7,$F4
  DEFB $57,$F7,$AB,$FA,$AD,$F3,$35,$E9
  DEFB $5A,$EC,$32,$DE,$DA,$DF,$EE,$E3
  DEFB $B1,$EB,$8F,$EC,$B7,$DF,$B7,$A3
  DEFB $17,$A0,$17,$40,$2F,$40,$DF,$B8
  DEFB $BF,$BE,$5F,$BB,$BF,$BB,$DF,$DB
  DEFB $DF,$DD,$DF,$DD,$DF,$ED,$BF,$ED
  DEFB $DF,$EC,$EF,$F6,$EF,$F6,$6F,$F6
  DEFB $5F,$FA,$5F,$FA,$6F,$FA,$6F,$FB
  DEFB $5F,$F6,$BF,$FF,$11,$3B,$22,$0C
  DEFB $A4,$71,$9B,$19,$50,$A4,$8B,$9B
  DEFB $00,$00,$00,$03,$00,$0C,$00,$30
  DEFB $00,$C0,$03,$00,$0C,$00,$30,$03
  DEFB $2C,$0C,$23,$30,$23,$C0,$0C,$63
  DEFB $30,$5C,$C3,$48,$0C,$48,$30,$48
  DEFB $40,$48,$40,$48,$40,$48,$40,$48
  DEFB $40,$48,$40,$48,$40,$48,$40,$48
  DEFB $40,$48,$40,$48,$40,$48,$40,$48
  DEFB $40,$48,$40,$48,$40,$48,$40,$48
  DEFB $40,$48,$40,$48,$40,$48,$40,$48
  DEFB $40,$48,$40,$48,$40,$48,$43,$48
  DEFB $4C,$48,$70,$48,$43,$48,$0C,$48
  DEFB $30,$48,$C2,$48,$0E,$48,$32,$48
  DEFB $42,$48,$42,$48,$42,$48,$42,$48
  DEFB $42,$48,$42,$48,$42,$48,$42,$48
  DEFB $4C,$48,$70,$70,$43,$C0,$81,$07
  DEFB $00,$00,$06,$00,$19,$80,$67,$80
  DEFB $7E,$00,$18,$00,$00,$00,$9F,$FF
  DEFB $07,$FE,$01,$FC,$00,$FC,$00,$FE
  DEFB $81,$FF,$E7,$FF,$81,$29,$00,$00
  DEFB $00,$00,$03,$C0,$0F,$C0,$03,$E0
  DEFB $0C,$C0,$1F,$F0,$3F,$D0,$7F,$E8
  DEFB $5F,$F8,$57,$FC,$59,$EC,$5A,$5C
  DEFB $5B,$DC,$5B,$DC,$5B,$DC,$53,$DC
  DEFB $79,$DC,$3E,$5C,$3F,$DC,$3F,$DC
  DEFB $3B,$EC,$3B,$EC,$3B,$F0,$3B,$F4
  DEFB $3B,$F4,$3B,$F4,$3B,$F8,$1B,$F8
  DEFB $13,$F8,$12,$78,$12,$10,$12,$10
  DEFB $12,$10,$12,$10,$12,$10,$12,$10
  DEFB $12,$10,$1E,$30,$0F,$E0,$03,$80
  DEFB $FF,$FF,$3F,$FC,$0F,$F8,$07,$F8
  DEFB $0F,$F0,$07,$F0,$03,$E0,$01,$E0
  DEFB $00,$C0,$00,$C0,$20,$80,$00,$80
  DEFB $00,$80,$00,$80,$00,$80,$00,$80
  DEFB $00,$80,$00,$80,$01,$80,$01,$80
  DEFB $01,$80,$01,$80,$01,$80,$01,$C0
  DEFB $01,$80,$01,$80,$01,$80,$01,$C0
  DEFB $03,$C0,$03,$C0,$03,$C0,$03,$E0
  DEFB $03,$E0,$03,$E0,$03,$E0,$03,$E0
  DEFB $03,$E0,$03,$E0,$03,$E0,$07,$F0
  DEFB $0F,$F8,$0B,$F8,$07,$F8,$04,$E0
  DEFB $04,$20,$08,$20,$08,$40,$10,$60
  DEFB $20,$A0,$20,$A0,$21,$20,$11,$E0
  DEFB $1E,$70,$0E,$00,$1B,$F8,$13,$F0
  DEFB $12,$10,$12,$10,$14,$20,$14,$20
  DEFB $08,$40,$08,$40,$10,$80,$10,$80
  DEFB $09,$80,$07,$C0,$1B,$F8,$13,$F8
  DEFB $11,$F8,$11,$78,$11,$08,$11,$08
  DEFB $11,$08,$11,$08,$09,$08,$0A,$08
  DEFB $0A,$08,$0F,$18,$0E,$B0,$00,$E0
  DEFB $3B,$EC,$7B,$F0,$7B,$F4,$73,$F4
  DEFB $73,$F4,$33,$F8,$21,$FC,$21,$FC
  DEFB $21,$F4,$41,$84,$42,$84,$42,$84
  DEFB $42,$42,$84,$42,$84,$42,$88,$7C
  DEFB $78,$78,$38,$00,$23,$F8,$21,$F8
  DEFB $21,$78,$21,$08,$21,$08,$21,$08
  DEFB $21,$08,$21,$08,$41,$08,$41,$08
  DEFB $43,$08,$7F,$F0,$3E,$E0,$1B,$F8
  DEFB $0B,$F8,$09,$F8,$09,$78,$09,$08
  DEFB $09,$08,$09,$08,$09,$08,$11,$10
  DEFB $12,$10,$12,$10,$1A,$10,$1F,$E0
  DEFB $0C,$F0,$0B,$F8,$0B,$F8,$08,$F8
  DEFB $08,$30,$08,$50,$08,$50,$08,$60
  DEFB $10,$A0,$10,$C0,$30,$80,$30,$80
  DEFB $3F,$00,$1E,$00,$3B,$F4,$33,$F4
  DEFB $31,$F4,$11,$F8,$11,$FC,$11,$FC
  DEFB $20,$7C,$21,$84,$42,$84,$42,$84
  DEFB $42,$42,$84,$42,$84,$42,$88,$7C
  DEFB $78,$78,$38,$00,$03,$C0,$0F,$C0
  DEFB $0F,$E0,$0F,$F0,$07,$F0,$07,$F0
  DEFB $03,$F0,$01,$F0,$01,$F0,$01,$F0
  DEFB $03,$F0,$03,$E0,$07,$F1,$03,$C0
  DEFB $03,$E0,$03,$E0,$03,$E0,$03,$F0
  DEFB $03,$F0,$07,$F8,$07,$F8,$03,$FC
  DEFB $03,$FC,$07,$FC,$0F,$F8,$03,$C0
  DEFB $03,$C0,$03,$C0,$03,$C0,$03,$C0
  DEFB $03,$C0,$03,$C0,$03,$C0,$07,$C0
  DEFB $07,$C0,$07,$C0,$07,$C0,$07,$E0
  DEFB $0F,$F0,$01,$80,$00,$C0,$00,$80
  DEFB $00,$80,$00,$80,$01,$C0,$01,$80
  DEFB $01,$80,$01,$80,$00,$80,$00,$80
  DEFB $00,$80,$00,$00,$80,$00,$80,$00
  DEFB $C0,$80,$C0,$C0,$C1,$E1,$01,$C0
  DEFB $01,$C0,$01,$C0,$01,$C0,$01,$C0
  DEFB $01,$C0,$01,$C0,$01,$C0,$00,$C0
  DEFB $00,$C0,$00,$C0,$00,$E0,$01,$F0
  DEFB $03,$C0,$07,$C0,$07,$C0,$07,$C0
  DEFB $07,$C0,$07,$C0,$07,$C0,$07,$C0
  DEFB $03,$E0,$03,$E0,$03,$E0,$03,$E0
  DEFB $03,$F0,$07,$E0,$03,$C0,$07,$C0
  DEFB $07,$C0,$07,$E0,$07,$E0,$07,$E0
  DEFB $07,$F0,$03,$F0,$03,$F8,$01,$FC
  DEFB $01,$FC,$01,$FE,$03,$FF,$01,$80
  DEFB $01,$80,$01,$80,$03,$C0,$03,$80
  DEFB $03,$80,$01,$80,$01,$80,$00,$80
  DEFB $00,$80,$00,$00,$80,$00,$80,$00
  DEFB $C0,$80,$C0,$C0,$C1,$E1,$81,$29
  DEFB $00,$00,$00,$00,$01,$E0,$03,$E0
  DEFB $01,$78,$00,$50,$07,$B4,$07,$AE
  DEFB $0D,$8E,$13,$DA,$3F,$C6,$3B,$9C
  DEFB $3A,$5C,$3B,$DC,$3B,$DE,$3B,$DA
  DEFB $3B,$C6,$3B,$9E,$3A,$5E,$39,$DE
  DEFB $3D,$D2,$1D,$D6,$1E,$56,$11,$54
  DEFB $17,$58,$17,$5C,$16,$DC,$19,$D8
  DEFB $1F,$C8,$1F,$C8,$0E,$48,$08,$48
  DEFB $08,$48,$08,$48,$08,$48,$08,$48
  DEFB $08,$48,$08,$48,$08,$78,$0F,$F0
  DEFB $03,$C0,$FF,$FF,$7F,$F8,$3F,$F0
  DEFB $1F,$E0,$3F,$C0,$1F,$C0,$0F,$80
  DEFB $0F,$00,$07,$00,$03,$00,$01,$00
  DEFB $01,$80,$01,$80,$01,$80,$01,$00
  DEFB $01,$00,$01,$00,$01,$00,$01,$00
  DEFB $01,$00,$01,$00,$03,$00,$03,$00
  DEFB $03,$80,$03,$C0,$03,$80,$03,$80
  DEFB $03,$C0,$03,$C0,$03,$C0,$07,$C0
  DEFB $07,$C0,$07,$C0,$07,$C0,$07,$C0
  DEFB $07,$C0,$07,$C0,$07,$C0,$07,$C0
  DEFB $07,$E0,$0F,$F0,$16,$DC,$19,$DC
  DEFB $3F,$D8,$3F,$D0,$5F,$90,$46,$10
  DEFB $42,$10,$42,$10,$46,$10,$46,$10
  DEFB $3A,$10,$3A,$10,$03,$F0,$00,$F8
  DEFB $19,$EC,$1F,$E8,$1F,$E0,$1F,$90
  DEFB $26,$10,$20,$90,$41,$10,$41,$10
  DEFB $42,$20,$42,$20,$24,$20,$3C,$20
  DEFB $1F,$E0,$01,$F0,$16,$EC,$19,$E8
  DEFB $1F,$E0,$1F,$A0,$06,$20,$04,$20
  DEFB $04,$20,$0C,$20,$0A,$10,$12,$10
  DEFB $12,$10,$12,$10,$0F,$10,$07,$F0
  DEFB $00,$F8,$17,$58,$17,$7E,$16,$EE
  DEFB $19,$F6,$1F,$F0,$1F,$E8,$1F,$88
  DEFB $17,$08,$21,$08,$21,$08,$21,$84
  DEFB $42,$84,$42,$84,$42,$42,$3E,$42
  DEFB $1E,$7E,$00,$1F,$1F,$C8,$1F,$88
  DEFB $27,$08,$41,$08,$41,$08,$43,$08
  DEFB $45,$08,$59,$08,$71,$08,$31,$08
  DEFB $01,$F8,$00,$FC,$19,$DC,$1F,$D8
  DEFB $1F,$D0,$0F,$90,$16,$10,$12,$10
  DEFB $22,$10,$42,$10,$42,$10,$22,$10
  DEFB $3E,$10,$1E,$10,$03,$F0,$00,$F0
  DEFB $16,$E8,$19,$F4,$1F,$E4,$1F,$C4
  DEFB $0E,$48,$08,$48,$08,$50,$08,$50
  DEFB $08,$50,$10,$A0,$10,$A0,$10,$C0
  DEFB $10,$C0,$1F,$40,$0F,$80,$19,$DC
  DEFB $1F,$D8,$1F,$C8,$1F,$88,$16,$88
  DEFB $10,$88,$10,$88,$20,$88,$21,$84
  DEFB $21,$84,$21,$84,$3E,$84,$1E,$7C
  DEFB $00,$3E,$03,$80,$03,$80,$01,$C0
  DEFB $01,$E0,$00,$E0,$00,$E0,$00,$E0
  DEFB $00,$E0,$00,$E0,$00,$E0,$01,$E0
  DEFB $01,$E0,$03,$E0,$3F,$C0,$03,$80
  DEFB $03,$C0,$03,$E0,$03,$E0,$01,$E0
  DEFB $01,$E0,$00,$E0,$00,$E0,$00,$F0
  DEFB $00,$F0,$01,$F0,$01,$F0,$03,$F0
  DEFB $07,$E0,$03,$80,$03,$C0,$03,$E0
  DEFB $03,$F0,$07,$F0,$0F,$F0,$0F,$F0
  DEFB $07,$F0,$07,$E0,$03,$E0,$03,$E0
  DEFB $03,$E0,$07,$E0,$0F,$E0,$1F,$C0
  DEFB $03,$80,$03,$00,$03,$00,$03,$00
  DEFB $03,$80,$03,$C0,$03,$C0,$03,$C0
  DEFB $01,$C0,$01,$C0,$01,$80,$00,$80
  DEFB $00,$80,$00,$00,$01,$00,$03,$00
  DEFB $87,$01,$03,$C0,$03,$C0,$01,$C0
  DEFB $00,$C0,$00,$C0,$00,$C0,$00,$C0
  DEFB $00,$C0,$20,$C0,$21,$C0,$33,$C0
  DEFB $7F,$80,$03,$80,$03,$C0,$03,$E0
  DEFB $07,$E0,$03,$E0,$03,$E0,$01,$E0
  DEFB $00,$E0,$00,$E0,$01,$E0,$01,$E0
  DEFB $03,$E0,$07,$E0,$3F,$E0,$03,$80
  DEFB $03,$80,$03,$80,$03,$80,$07,$C0
  DEFB $07,$C0,$07,$E0,$07,$E0,$07,$E0
  DEFB $03,$F0,$03,$F0,$03,$F8,$03,$F8
  DEFB $03,$F8,$07,$FC,$03,$80,$03,$C0
  DEFB $03,$C0,$03,$C0,$03,$C0,$03,$C0
  DEFB $03,$C0,$81,$C1,$01,$80,$01,$80
  DEFB $01,$80,$01,$80,$03,$80,$87,$01
  DEFB $11,$28,$1B,$A4,$A4,$F6,$A4,$0D
  DEFB $46,$A5,$28,$A6,$11,$28,$1C,$A4
  DEFB $A4,$F6,$A4,$0C,$60,$A5,$42,$A6
  DEFB $11,$28,$1A,$A4,$A4,$F6,$A4,$0E
  DEFB $78,$A5,$5A,$A6,$11,$28,$16,$A2
  DEFB $A4,$F4,$A4,$12,$94,$A5,$76,$A6
  DEFB $11,$28,$1B,$A4,$A4,$F6,$A4,$0D
  DEFB $B8,$A5,$9A,$A6,$11,$28,$1A,$A4
  DEFB $A4,$F6,$A4,$0E,$D2,$A5,$B4,$A6
  DEFB $11,$28,$1B,$A4,$A4,$F6,$A4,$0D
  DEFB $EE,$A5,$D0,$A6,$11,$28,$18,$A2
  DEFB $A4,$F4,$A4,$10,$08,$A6,$EA,$A6
  DEFB $11,$28,$1A,$0C,$A7,$5E,$A7,$0E
  DEFB $B0,$A7,$96,$A8,$11,$28,$1A,$0E
  DEFB $A7,$60,$A7,$0E,$CC,$A7,$B2,$A8
  DEFB $11,$28,$19,$0E,$A7,$60,$A7,$0F
  DEFB $E8,$A7,$CE,$A8,$11,$28,$17,$0E
  DEFB $A7,$60,$A7,$11,$06,$A8,$EC,$A8
  DEFB $11,$28,$1C,$0C,$A7,$5E,$A7,$0C
  DEFB $28,$A8,$0E,$A9,$11,$28,$1A,$0E
  DEFB $A7,$60,$A7,$0E,$40,$A8,$26,$A9
  DEFB $11,$28,$19,$0E,$A7,$60,$A7,$0F
  DEFB $5C,$A8,$42,$A9,$11,$28,$1A,$0E
  DEFB $A7,$60,$A7,$0E,$7A,$A8,$60,$A9
  DEFB $C1,$39,$00,$03,$00,$0C,$00,$30
  DEFB $00,$C3,$03,$0C,$0C,$30,$30,$40
  DEFB $C2,$40,$0E,$40,$32,$40,$C2,$40
  DEFB $02,$40,$02,$40,$02,$40,$02,$40
  DEFB $02,$40,$02,$40,$02,$40,$02,$40
  DEFB $02,$40,$02,$40,$02,$40,$02,$40
  DEFB $02,$40,$02,$40,$02,$40,$02,$40
  DEFB $02,$40,$02,$40,$02,$43,$02,$4C
  DEFB $02,$70,$02,$43,$02,$0C,$0C,$30
  DEFB $30,$C2,$C3,$0E,$0C,$32,$30,$42
  DEFB $C2,$42,$0E,$42,$32,$42,$42,$42
  DEFB $42,$42,$42,$42,$42,$42,$42,$4C
  DEFB $42,$70,$42,$43,$42,$0F,$4C,$3C
  DEFB $70,$F0,$43,$C0,$0F,$00,$3C,$00
  DEFB $F0,$00,$C0,$00,$C1,$39,$00,$00
  DEFB $00,$03,$00,$0C,$00,$31,$00,$C4
  DEFB $03,$11,$0C,$44,$31,$11,$C4,$44
  DEFB $11,$11,$44,$44,$11,$11,$44,$44
  DEFB $11,$11,$44,$44,$11,$11,$44,$44
  DEFB $11,$11,$44,$44,$11,$11,$44,$44
  DEFB $11,$11,$44,$44,$11,$11,$44,$44
  DEFB $11,$11,$44,$44,$11,$11,$44,$44
  DEFB $11,$11,$44,$44,$11,$11,$44,$44
  DEFB $11,$11,$44,$44,$11,$11,$44,$44
  DEFB $11,$11,$44,$44,$11,$11,$44,$44
  DEFB $11,$11,$44,$44,$11,$11,$44,$44
  DEFB $11,$11,$44,$44,$11,$11,$44,$44
  DEFB $11,$13,$44,$4C,$11,$30,$44,$C0
  DEFB $13,$00,$4C,$00,$30,$00,$C0,$00
  DEFB $C1,$39,$00,$03,$00,$0C,$00,$30
  DEFB $00,$C3,$03,$0C,$0C,$30,$30,$D3
  DEFB $C3,$14,$0C,$14,$38,$15,$C9,$15
  DEFB $0A,$94,$2A,$D5,$E9,$14,$28,$94
  DEFB $29,$14,$AB,$14,$A8,$95,$A8,$15
  DEFB $28,$14,$29,$15,$2A,$94,$2A,$D4
  DEFB $29,$14,$28,$94,$A9,$14,$2B,$14
  DEFB $A8,$95,$A8,$15,$28,$14,$29,$15
  DEFB $2A,$94,$2A,$D4,$29,$14,$A8,$94
  DEFB $29,$14,$AB,$14,$A8,$95,$28,$15
  DEFB $28,$14,$29,$15,$2A,$94,$2A,$D4
  DEFB $29,$17,$A8,$94,$29,$10,$AB,$13
  DEFB $A8,$9C,$28,$30,$28,$C3,$CB,$0C
  DEFB $0C,$30,$30,$C0,$C3,$00,$0C,$00
  DEFB $30,$00,$C0,$00,$C1,$39,$00,$03
  DEFB $00,$0C,$00,$33,$00,$CF,$03,$37
  DEFB $0C,$F7,$31,$F4,$CD,$F2,$3D,$CE
  DEFB $BD,$3E,$BC,$FC,$B3,$F3,$8B,$CB
  DEFB $3B,$3B,$F8,$BC,$F3,$B3,$CF,$8F
  DEFB $FC,$77,$F3,$F7,$CF,$77,$3F,$FF
  DEFB $BF,$74,$BF,$73,$BF,$6F,$BF,$1F
  DEFB $FC,$DC,$B1,$D1,$8D,$CD,$2D,$3D
  DEFB $EC,$BD,$E3,$BD,$CB,$B4,$3B,$B3
  DEFB $BB,$87,$BB,$37,$B8,$F7,$B3,$F7
  DEFB $8F,$FF,$3F,$F7,$EF,$F4,$EF,$F3
  DEFB $EF,$CF,$FF,$1F,$EC,$DC,$F3,$D1
  DEFB $CB,$CD,$3B,$3D,$B8,$BD,$B3,$BC
  DEFB $8F,$B3,$2F,$CC,$EF,$30,$EC,$C0
  DEFB $E3,$00,$CC,$00,$30,$00,$C0,$00
  DEFB $82,$28,$00,$00,$00,$00,$3C,$00
  DEFB $00,$FC,$00,$00,$3E,$00,$00,$CC
  DEFB $00,$01,$FF,$80,$03,$FE,$98,$07
  DEFB $FF,$F8,$05,$FF,$F8,$05,$3C,$E0
  DEFB $05,$83,$E0,$05,$BF,$C0,$05,$BF
  DEFB $00,$05,$BF,$80,$05,$BF,$80,$05
  DEFB $BF,$80,$07,$3C,$80,$03,$83,$80
  DEFB $03,$FF,$80,$03,$FF,$80,$03,$BF
  DEFB $00,$03,$BF,$00,$03,$BF,$00,$03
  DEFB $BF,$00,$03,$BF,$80,$03,$BF,$80
  DEFB $03,$BF,$80,$01,$BF,$80,$01,$3F
  DEFB $80,$01,$27,$80,$01,$21,$00,$01
  DEFB $21,$00,$01,$21,$00,$01,$21,$00
  DEFB $01,$21,$00,$01,$21,$00,$01,$21
  DEFB $00,$01,$E3,$00,$00,$FE,$00,$00
  DEFB $3C,$00,$FF,$C3,$FF,$FF,$80,$FF
  DEFB $7F,$80,$FF,$FF,$00,$FF,$7F,$00
  DEFB $FE,$3F,$00,$E4,$1F,$00,$C0,$0F
  DEFB $00,$C0,$0F,$00,$C0,$0F,$00,$E0
  DEFB $0F,$00,$F0,$0F,$00,$F8,$0F,$00
  DEFB $FC,$0F,$00,$FC,$0F,$00,$FC,$0F
  DEFB $00,$FC,$0F,$00,$FC,$1F,$00,$FC
  DEFB $1F,$00,$FC,$1F,$00,$FC,$1F,$00
  DEFB $FE,$1F,$00,$FE,$1F,$00,$FE,$1F
  DEFB $00,$FE,$1F,$00,$FC,$1F,$00,$FC
  DEFB $1F,$00,$FC,$3F,$00,$FC,$3F,$00
  DEFB $FC,$3F,$00,$FC,$3F,$00,$FE,$3F
  DEFB $00,$FE,$3F,$00,$FE,$3F,$00,$FE
  DEFB $3F,$00,$FE,$3F,$00,$FE,$3F,$00
  DEFB $FE,$3F,$00,$FE,$7F,$00,$FF,$FF
  DEFB $80,$FF,$82,$28,$01,$E0,$00,$07
  DEFB $E0,$00,$00,$F0,$00,$03,$20,$00
  DEFB $03,$FC,$38,$0F,$FC,$58,$1F,$FF
  DEFB $E8,$3F,$FF,$E0,$3F,$FF,$E0,$22
  DEFB $CF,$80,$2E,$3E,$00,$2E,$FC,$00
  DEFB $2E,$FC,$00,$4E,$FC,$00,$5D,$FC
  DEFB $00,$5D,$FC,$00,$3D,$C8,$00,$10
  DEFB $3C,$00,$1F,$FC,$00,$1F,$F8,$00
  DEFB $1D,$F8,$00,$1D,$F8,$00,$1D,$F8
  DEFB $00,$1D,$FC,$00,$1D,$FC,$00,$1D
  DEFB $FC,$00,$1D,$FC,$00,$15,$FC,$00
  DEFB $13,$FC,$00,$12,$7C,$00,$12,$10
  DEFB $00,$12,$10,$00,$12,$10,$00,$12
  DEFB $10,$00,$12,$10,$00,$12,$10,$00
  DEFB $12,$10,$00,$1E,$30,$00,$0F,$E0
  DEFB $00,$03,$C0,$00,$1F,$F0,$FF,$0F
  DEFB $F0,$FF,$1F,$E0,$FF,$1F,$C0,$E3
  DEFB $0F,$80,$C1,$07,$00,$C0,$03,$00
  DEFB $C0,$01,$00,$E0,$01,$00,$F0,$01
  DEFB $00,$F8,$01,$00,$FE,$01,$80,$FF
  DEFB $01,$80,$FF,$00,$80,$FF,$00,$80
  DEFB $FF,$00,$80,$FF,$01,$C0,$FF,$03
  DEFB $80,$FF,$03,$80,$FF,$03,$C0,$FF
  DEFB $03,$C0,$FF,$03,$C0,$FF,$03,$C0
  DEFB $FF,$03,$80,$FF,$03,$80,$FF,$03
  DEFB $80,$FF,$03,$80,$FF,$03,$80,$FF
  DEFB $03,$80,$FF,$03,$80,$FF,$03,$C0
  DEFB $FF,$03,$E0,$FF,$03,$E0,$FF,$03
  DEFB $E0,$FF,$03,$E0,$FF,$03,$E0,$FF
  DEFB $03,$E0,$FF,$03,$E0,$FF,$07,$F0
  DEFB $FF,$0F,$F8,$FF,$82,$28,$00,$00
  DEFB $00,$00,$3C,$00,$00,$7C,$00,$00
  DEFB $2F,$00,$00,$0A,$00,$01,$F6,$80
  DEFB $02,$75,$C0,$07,$F1,$C0,$06,$FB
  DEFB $40,$0E,$38,$C0,$1E,$C3,$80,$3D
  DEFB $FB,$80,$39,$FB,$80,$3D,$FB,$80
  DEFB $1E,$FB,$00,$0F,$18,$80,$07,$53
  DEFB $80,$03,$5B,$80,$01,$5B,$C0,$02
  DEFB $9B,$40,$03,$FB,$40,$03,$8B,$40
  DEFB $02,$6B,$40,$02,$EB,$80,$02,$EB
  DEFB $80,$02,$DB,$80,$03,$3B,$00,$03
  DEFB $F9,$00,$03,$F9,$00,$03,$C9,$00
  DEFB $01,$09,$00,$01,$09,$00,$01,$09
  DEFB $00,$01,$09,$00,$01,$09,$00,$01
  DEFB $09,$00,$01,$09,$00,$01,$0F,$00
  DEFB $01,$FE,$00,$00,$78,$00,$FF,$C3
  DEFB $FF,$FF,$81,$FF,$FF,$00,$FF,$FF
  DEFB $01,$FE,$7F,$00,$FE,$3F,$00,$FC
  DEFB $1F,$00,$F8,$0F,$00,$F8,$0F,$00
  DEFB $F8,$07,$00,$F8,$03,$00,$FC,$01
  DEFB $00,$FC,$01,$00,$FC,$01,$00,$FC
  DEFB $03,$00,$FE,$07,$00,$FC,$0F,$00
  DEFB $FC,$1F,$00,$FC,$3F,$00,$F8,$1F
  DEFB $00,$F8,$1F,$00,$F8,$1F,$00,$F8
  DEFB $1F,$00,$F8,$1F,$00,$FC,$1F,$00
  DEFB $FC,$1F,$00,$FC,$1F,$00,$FE,$1F
  DEFB $00,$FE,$1F,$00,$FE,$1F,$00,$FE
  DEFB $3F,$00,$FE,$3F,$00,$FE,$3F,$00
  DEFB $FE,$3F,$00,$FE,$3F,$00,$FE,$3F
  DEFB $00,$FE,$3F,$00,$FE,$3F,$00,$FE
  DEFB $3F,$00,$FF,$7F,$80,$FF,$81,$28
  DEFB $00,$00,$03,$C0,$07,$C0,$02,$F0
  DEFB $00,$A0,$0F,$68,$0F,$5C,$1F,$1C
  DEFB $37,$B4,$3B,$8C,$3C,$B8,$3F,$38
  DEFB $1F,$C8,$23,$F0,$3C,$FC,$7F,$3D
  DEFB $79,$8A,$07,$B5,$7F,$BA,$7F,$A8
  DEFB $7F,$A8,$79,$68,$45,$68,$5D,$70
  DEFB $5D,$70,$5B,$70,$67,$60,$7F,$20
  DEFB $7F,$20,$39,$20,$21,$20,$21,$20
  DEFB $21,$20,$21,$20,$21,$20,$21,$20
  DEFB $21,$20,$21,$E0,$3F,$C0,$0F,$00
  DEFB $3F,$FC,$1F,$F8,$0F,$F0,$1F,$E0
  DEFB $0F,$E0,$07,$C0,$07,$80,$03,$80
  DEFB $01,$80,$01,$80,$01,$C0,$01,$C0
  DEFB $03,$C0,$01,$C0,$01,$80,$00,$00
  DEFB $00,$00,$01,$00,$00,$00,$00,$80
  DEFB $00,$C0,$00,$C0,$00,$C0,$00,$E0
  DEFB $00,$E0,$00,$E0,$00,$F0,$00,$F0
  DEFB $00,$F0,$01,$F0,$01,$F0,$01,$F0
  DEFB $01,$F0,$01,$F0,$01,$F0,$01,$F0
  DEFB $01,$F0,$01,$F0,$01,$F8,$03,$FC
  DEFB $82,$28,$01,$E0,$00,$07,$E0,$00
  DEFB $00,$F0,$00,$03,$20,$00,$03,$FC
  DEFB $00,$0F,$F4,$00,$1F,$FA,$00,$3F
  DEFB $FF,$80,$2F,$FF,$80,$29,$FF,$C0
  DEFB $2E,$3F,$C0,$2E,$CD,$E0,$2E,$FC
  DEFB $E1,$4E,$FC,$F3,$5E,$FC,$7B,$58
  DEFB $FC,$45,$3E,$3C,$24,$1F,$CC,$18
  DEFB $1F,$FC,$00,$1F,$F8,$00,$1D,$F8
  DEFB $00,$1D,$F8,$00,$1D,$F8,$00,$1D
  DEFB $FC,$00,$1D,$FC,$00,$1D,$FC,$00
  DEFB $1D,$FC,$00,$15,$FC,$00,$13,$FC
  DEFB $00,$12,$7C,$00,$12,$10,$00,$12
  DEFB $10,$00,$12,$10,$00,$12,$10,$00
  DEFB $12,$10,$00,$12,$10,$00,$12,$10
  DEFB $00,$1E,$30,$00,$0F,$E0,$00,$01
  DEFB $C0,$00,$1F,$F0,$FF,$0F,$F0,$FF
  DEFB $1F,$E0,$FF,$1F,$C0,$FF,$0F,$80
  DEFB $FF,$07,$80,$FF,$03,$00,$FE,$01
  DEFB $00,$FC,$01,$00,$FC,$01,$00,$F8
  DEFB $01,$00,$F8,$01,$00,$F0,$01,$40
  DEFB $70,$00,$C0,$00,$00,$80,$00,$00
  DEFB $80,$01,$01,$80,$81,$03,$80,$C3
  DEFB $03,$80,$FF,$03,$C0,$FF,$03,$C0
  DEFB $FF,$03,$C0,$FF,$03,$C0,$FF,$03
  DEFB $80,$FF,$03,$80,$FF,$03,$80,$FF
  DEFB $03,$80,$FF,$03,$80,$FF,$03,$80
  DEFB $FF,$03,$80,$FF,$03,$C0,$FF,$03
  DEFB $E0,$FF,$03,$E0,$FF,$03,$E0,$FF
  DEFB $03,$E0,$FF,$03,$E0,$FF,$03,$E0
  DEFB $FF,$03,$E0,$FF,$07,$F0,$FF,$0F
  DEFB $F8,$FF,$00,$00,$00,$00,$3C,$00
  DEFB $00,$7C,$00,$00,$2F,$00,$00,$0A
  DEFB $00,$01,$EE,$80,$03,$E5,$C0,$06
  DEFB $F1,$C0,$09,$FB,$40,$1F,$F0,$C0
  DEFB $3D,$8B,$80,$71,$FB,$80,$7E,$1B
  DEFB $80,$7E,$CB,$80,$1E,$EB,$00,$03
  DEFB $68,$80,$00,$03,$80,$03,$FB,$80
  DEFB $03,$7B,$C0,$02,$BB,$40,$02,$CB
  DEFB $40,$02,$EB,$40,$02,$EB,$40,$02
  DEFB $6B,$80,$03,$8B,$80,$03,$FB,$80
  DEFB $03,$FB,$00,$01,$F9,$00,$01,$C9
  DEFB $00,$01,$09,$00,$81,$09,$00,$00
  DEFB $01,$80,$06,$60,$18,$18,$7E,$7E
  DEFB $04,$20,$08,$10,$10,$08,$1F,$F8
  DEFB $7F,$FE,$1F,$F8,$07,$E0,$01,$80
  DEFB $00,$00,$01,$80,$07,$E0,$03,$C0
  DEFB $03,$C0,$00,$00,$00,$60,$00,$00
  DEFB $66,$00,$00,$66,$60,$00,$66,$66
  DEFB $00,$66,$66,$60,$66,$66,$66,$1F
  DEFB $9F,$0C,$F8,$9F,$04,$F8,$1F,$03
  DEFB $F8,$1F,$01,$FC,$9F,$06,$FC,$9F
  DEFB $04,$FC,$1F,$03,$FE,$7F,$00,$FE
  DEFB $7F,$0C,$FE,$7F,$03,$FE,$F9,$DC
  DEFB $FE,$58,$3F,$84,$0D,$DC,$14,$DC
  DEFB $19,$1E,$1F,$DA,$1F,$DA,$1E,$5A
  DEFB $11,$5A,$17,$5C,$81,$16,$00,$04
  DEFB $00,$1C,$00,$74,$01,$F4,$01,$74
  DEFB $01,$74,$01,$74,$05,$74,$1D,$74
  DEFB $7D,$68,$7D,$98,$5C,$68,$47,$88
  DEFB $62,$18,$5A,$68,$47,$88,$42,$08
  DEFB $42,$08,$42,$08,$42,$00,$02,$00
  DEFB $02,$00,$FF,$87,$FF,$81,$7F,$80
  DEFB $3F,$80,$3F,$80,$3F,$80,$1F,$80
  DEFB $07,$80,$01,$80,$00,$C0,$00,$C0
  DEFB $00,$C0,$04,$C8,$18,$C4,$00,$C0
  DEFB $08,$C4,$18,$C6,$18,$C7,$18,$C7
  DEFB $18,$EF,$1D,$FF,$1F,$FF,$80,$06
  DEFB $00,$30,$78,$78,$30,$00,$F3,$E1
  DEFB $C0,$C0,$E1,$F3,$00,$00,$00,$00
  DEFB $1E,$00,$00,$3E,$00,$00,$17,$80
  DEFB $00,$05,$00,$00,$7B,$40,$00,$7A
  DEFB $E0,$00,$F8,$E0,$01,$BD,$A0,$01
  DEFB $DC,$60,$01,$E5,$C0,$01,$F9,$C0
  DEFB $00,$FE,$40,$01,$1F,$80,$01,$E7
  DEFB $E0,$03,$F9,$FC,$03,$CC,$6C,$00
  DEFB $3D,$9C,$03,$FD,$C0,$03,$FD,$40
  DEFB $03,$FD,$40,$03,$CB,$40,$02,$2B
  DEFB $40,$FF,$87,$FF,$FF,$03,$FF,$FF
  DEFB $01,$FE,$FF,$03,$FC,$FF,$01,$FC
  DEFB $FF,$00,$F8,$FF,$00,$F0,$7F,$00
  DEFB $F0,$3F,$00,$F0,$3F,$00,$F0,$3F
  DEFB $00,$F8,$3F,$00,$F8,$7F,$00,$F8
  DEFB $3F,$00,$F8,$3F,$00,$C0,$1F,$00
  DEFB $80,$1F,$00,$80,$1F,$00,$80,$1F
  DEFB $00,$C0,$1F,$00,$F8,$1F,$00,$F8
  DEFB $1F,$00,$F8,$1F,$00,$F8,$00,$00
  DEFB $01,$E0,$03,$E0,$01,$78,$00,$50
  DEFB $07,$B4,$07,$AE,$09,$8E,$1F,$DA
  DEFB $1D,$C6,$1D,$9C,$3D,$5C,$3B,$DC
  DEFB $39,$DC,$3E,$58,$1F,$9C,$0F,$84
  DEFB $13,$B4,$1C,$F6,$1F,$32,$1F,$C2
  DEFB $7F,$F8,$3F,$F0,$1F,$E0,$3F,$C0
  DEFB $1F,$C0,$0F,$80,$0F,$00,$07,$00
  DEFB $03,$00,$03,$00,$03,$80,$01,$80
  DEFB $01,$80,$01,$80,$01,$C0,$03,$80
  DEFB $17,$80,$43,$80,$03,$01,$03,$00
  DEFB $03,$00,$00,$00,$00,$00,$3C,$00
  DEFB $00,$7C,$00,$00,$2F,$00,$00,$0A
  DEFB $00,$01,$F6,$80,$02,$75,$C0,$07
  DEFB $F1,$C0,$06,$FB,$40,$0E,$38,$C0
  DEFB $1E,$C3,$80,$3D,$FB,$80,$39,$FB
  DEFB $80,$3D,$FB,$80,$1E,$FB,$00,$0F
  DEFB $38,$80,$06,$C3,$80,$02,$EB,$80
  DEFB $01,$6B,$C0,$03,$8B,$40,$03,$FB
  DEFB $40,$03,$CB,$40,$02,$2B,$40,$81
  DEFB $0F,$00,$00,$03,$80,$04,$E0,$0B
  DEFB $E0,$1F,$20,$3C,$10,$30,$10,$31
  DEFB $B0,$71,$E0,$73,$10,$5C,$10,$50
  DEFB $60,$79,$80,$7E,$00,$08,$00,$3F
  DEFB $FE,$1F,$F8,$0F,$F0,$07,$F0,$03
  DEFB $F0,$01,$E0,$01,$E0,$01,$E0,$00
  DEFB $F0,$00,$E0,$00,$E0,$00,$F0,$00
  DEFB $F8,$00,$FE,$81,$FF,$00,$06,$06
  DEFB $81,$DC,$8D,$DC,$00,$00,$03,$C0
  DEFB $0F,$C0,$03,$E0,$0C,$C0,$1F,$F0
  DEFB $3F,$F8,$7F,$FC,$5F,$FC,$57,$5C
  DEFB $58,$98,$5B,$B8,$5B,$B8,$5B,$B8
  DEFB $5B,$B8,$53,$B8,$79,$1C,$3E,$DC
  DEFB $3F,$C0,$3F,$DC,$3B,$EC,$3B,$E0
  DEFB $3B,$F4,$3B,$F4,$3B,$F8,$3B,$F8
  DEFB $3B,$F8,$1B,$F8,$13,$F0,$12,$70
  DEFB $3F,$FC,$0F,$F8,$07,$F8,$0F,$F0
  DEFB $07,$F0,$03,$E0,$01,$C0,$00,$80
  DEFB $00,$80,$00,$80,$00,$C0,$00,$C0
  DEFB $00,$C0,$00,$C0,$00,$C0,$00,$C0
  DEFB $00,$80,$01,$80,$01,$C0,$01,$80
  DEFB $01,$80,$01,$C0,$01,$80,$01,$80
  DEFB $01,$C0,$01,$C0,$01,$C0,$03,$C0
  DEFB $03,$E0,$03,$E0,$1F,$FE,$EF,$FD
  DEFB $D7,$FB,$6B,$FA,$AB,$FB,$55,$FD
  DEFB $D5,$F9,$9D,$F4,$12,$F6,$2A,$EF
  DEFB $E6,$EF,$F6,$F1,$D1,$F5,$25,$F6
  DEFB $E6,$D7,$EA,$A5,$2A,$54,$12,$A8
  DEFB $12,$A8,$12,$6C,$12,$ED,$F6,$ED
  DEFB $F5,$EB,$E5,$EB,$DB,$EB,$BF,$F7
  DEFB $7F,$F6,$FF,$F6,$7F,$F7,$7F,$F7
  DEFB $BF,$F7,$BF,$F7,$9F,$F6,$6F,$F5
  DEFB $6F,$F5,$5F,$F6,$DF,$F6,$3F,$FF
  DEFB $C3,$FF,$FF,$80,$FF,$7F,$80,$FF
  DEFB $FF,$00,$FF,$7F,$00,$FF,$3F,$00
  DEFB $FE,$1F,$00,$FE,$0F,$00,$FC,$0F
  DEFB $00,$F8,$0F,$00,$F8,$0F,$00,$F8
  DEFB $0F,$00,$F8,$0F,$00,$F0,$0F,$00
  DEFB $F0,$0F,$00,$D0,$0F,$00,$80,$0F
  DEFB $00,$C0,$1F,$00,$C0,$1F,$00,$E0
  DEFB $1F,$00,$F0,$1F,$00,$F8,$1F,$00
  DEFB $F8,$1F,$00,$F8,$1F,$00,$F8,$1F
  DEFB $00,$F8,$00,$00,$00,$00,$3C,$00
  DEFB $00,$FC,$00,$00,$3E,$00,$00,$CC
  DEFB $00,$01,$FF,$00,$03,$FD,$00,$07
  DEFB $FE,$80,$05,$FF,$C0,$05,$7F,$C0
  DEFB $05,$9F,$C0,$05,$A6,$E0,$05,$BA
  DEFB $E0,$05,$BE,$E1,$05,$BE,$E6,$05
  DEFB $3E,$FA,$07,$9F,$7E,$03,$E7,$7C
  DEFB $03,$F9,$30,$03,$FF,$40,$03,$BF
  DEFB $00,$03,$BF,$40,$03,$BF,$40,$03
  DEFB $BF,$40,$03,$BF,$40,$81,$11,$06
  DEFB $30,$0F,$78,$0B,$8C,$11,$AC,$16
  DEFB $54,$1A,$F8,$0D,$F8,$23,$C0,$6F
  DEFB $80,$6F,$40,$77,$40,$78,$C0,$3F
  DEFB $C0,$1F,$80,$0F,$00,$06,$00,$00
  DEFB $00,$0F,$E1,$07,$C0,$07,$80,$03
  DEFB $80,$03,$80,$03,$C0,$03,$C0,$01
  DEFB $E0,$00,$FC,$00,$F8,$00,$F8,$00
  DEFB $F8,$01,$F8,$03,$FC,$07,$FE,$0F
  DEFB $FF,$9F,$FF,$F3,$F9,$51,$B9,$02
  DEFB $02,$CB,$40,$02,$EB,$40,$02,$EB
  DEFB $40,$02,$6B,$80,$03,$8B,$80,$03
  DEFB $FB,$80,$03,$FB,$00,$01,$F9,$00
  DEFB $01,$C9,$00,$01,$09,$00,$00,$70
  DEFB $00,$00,$00,$00,$07,$AE,$00,$1F
  DEFB $27,$80,$3F,$DF,$C0,$7F,$8F,$E0
  DEFB $3F,$FF,$C0,$1F,$FF,$80,$07,$FE
  DEFB $00,$00,$D0,$00,$00,$60,$00,$00
  DEFB $60,$00,$00,$60,$00,$00,$60,$00
  DEFB $00,$60,$00,$00,$60,$00,$00,$60
  DEFB $00,$00,$60,$00,$00,$60,$00,$01
  DEFB $F8,$00,$03,$9C,$00,$01,$F8,$00
  DEFB $FF,$E0,$FF,$1F,$80,$FF,$07,$00
  DEFB $FE,$03,$00,$FC,$01,$00,$F8,$00
  DEFB $00,$F0,$01,$00,$F8,$03,$00,$FC
  DEFB $07,$00,$FE,$1F,$80,$FF,$FF,$F0
  DEFB $FF,$FF,$F0,$FF,$FF,$F0,$FF,$FF
  DEFB $F0,$FF,$FF,$F0,$FF,$FF,$F0,$FF
  DEFB $FF,$F0,$FF,$FF,$F0,$FF,$7F,$E0
  DEFB $FF,$3F,$C0,$FF,$1F,$80,$FF,$3F
  DEFB $C0,$FF,$00,$00,$01,$E0,$03,$E0
  DEFB $01,$78,$00,$50,$07,$B4,$0D,$AE
  DEFB $1B,$8E,$3F,$DA,$3B,$C6,$73,$9C
  DEFB $74,$5C,$E3,$DC,$F8,$04,$7E,$F4
  DEFB $3E,$0C,$0E,$EC,$13,$CC,$18,$1E
  DEFB $1F,$DA,$1F,$DA,$1E,$5A,$11,$5A
  DEFB $17,$5C,$7F,$F8,$3F,$F0,$1F,$E0
  DEFB $3F,$C0,$1F,$C0,$0F,$80,$07,$00
  DEFB $03,$00,$01,$00,$01,$00,$00,$80
  DEFB $00,$80,$00,$80,$00,$80,$00,$80
  DEFB $01,$80,$03,$80,$03,$80,$03,$00
  DEFB $03,$00,$03,$00,$03,$00,$03,$00
  DEFB $03,$80,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$80,$01,$C0
  DEFB $01,$C0,$01,$C0,$01,$C0,$01,$E0
  DEFB $01,$E0,$01,$E0,$01,$E0,$01,$C0
  DEFB $00,$00,$01,$E0,$03,$E0,$01,$78
  DEFB $00,$50,$07,$B4,$07,$AE,$09,$8E
  DEFB $1F,$DA,$1D,$C6,$1D,$9C,$3D,$5C
  DEFB $3B,$DC,$39,$DC,$3E,$50,$1F,$8C
  DEFB $07,$E3,$11,$E7,$1C,$7C,$1F,$82
  DEFB $1F,$DA,$7F,$F8,$3F,$F0,$1F,$E0
  DEFB $3F,$C0,$1F,$C0,$0F,$80,$0F,$00
  DEFB $07,$00,$03,$00,$03,$00,$03,$80
  DEFB $01,$80,$01,$80,$01,$80,$01,$C0
  DEFB $03,$00,$03,$00,$03,$00,$03,$00
  DEFB $03,$00,$03,$00,$00,$00,$00,$00
  DEFB $3C,$00,$00,$7C,$00,$00,$2F,$00
  DEFB $00,$0A,$00,$00,$F6,$80,$00,$F5
  DEFB $C0,$00,$B1,$C0,$01,$7B,$40,$01
  DEFB $F8,$C0,$03,$D3,$80,$03,$DB,$80
  DEFB $02,$EB,$80,$02,$E3,$80,$02,$F9
  DEFB $80,$02,$7E,$40,$03,$1F,$B0,$00
  DEFB $C7,$CE,$03,$F1,$AC,$03,$F8,$70
  DEFB $03,$FA,$00,$03,$CB,$40,$FF,$C3
  DEFB $FF,$FF,$81,$FF,$FF,$00,$FF,$FF
  DEFB $01,$FE,$FF,$00,$FE,$7F,$00,$FC
  DEFB $7F,$00,$F8,$7F,$00,$F8,$3F,$00
  DEFB $F8,$3F,$00,$F8,$1F,$00,$FC,$1F
  DEFB $00,$FC,$1F,$00,$FC,$1F,$00,$FC
  DEFB $1F,$00,$FC,$1F,$00,$F0,$1F,$00
  DEFB $80,$3F,$00,$00,$1F,$00,$80,$1F
  DEFB $00,$C0,$1F,$00,$F0,$1F,$00,$F8
  DEFB $00,$00,$01,$E0,$03,$E0,$01,$78
  DEFB $00,$50,$07,$B4,$07,$AE,$07,$8E
  DEFB $0D,$DA,$13,$C6,$3F,$DC,$3B,$9C
  DEFB $3A,$5C,$3B,$DC,$3B,$D8,$3B,$C4
  DEFB $3B,$DC,$3B,$9E,$3C,$5A,$3D,$DA
  DEFB $1E,$DA,$1F,$5A,$1C,$5C,$13,$5C
  DEFB $17,$5C,$17,$58,$16,$C8,$19,$C8
  DEFB $1F,$C8,$0F,$C8,$0E,$48,$7F,$F8
  DEFB $3F,$F0,$1F,$E0,$3F,$C0,$1F,$C0
  DEFB $0F,$80,$0F,$00,$0F,$00,$07,$00
  DEFB $03,$00,$01,$80,$01,$80,$01,$80
  DEFB $01,$80,$01,$C0,$01,$80,$01,$80
  DEFB $01,$00,$01,$00,$01,$00,$03,$00
  DEFB $03,$00,$03,$80,$03,$80,$03,$80
  DEFB $03,$C0,$03,$C0,$03,$C0,$03,$C0
  DEFB $07,$C0,$07,$C0,$00,$00,$03,$C0
  DEFB $0F,$C0,$03,$E0,$0C,$C0,$1F,$F0
  DEFB $3F,$B0,$7F,$D8,$5F,$F8,$57,$F8
  DEFB $50,$70,$57,$70,$57,$70,$5B,$76
  DEFB $5B,$7B,$5B,$7F,$7A,$7A,$3D,$B8
  DEFB $3F,$C0,$3F,$F8,$3B,$F8,$3B,$F0
  DEFB $3B,$F0,$3B,$F0,$3B,$F0,$3B,$F8
  DEFB $3F,$FC,$0F,$F8,$07,$F8,$0F,$F0
  DEFB $07,$F0,$03,$E0,$01,$E0,$00,$C0
  DEFB $00,$C0,$00,$C0,$00,$E0,$00,$E0
  DEFB $00,$C0,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$01,$80,$01,$E0,$01,$C0
  DEFB $01,$C0,$01,$E0,$01,$E0,$01,$E0
  DEFB $01,$E0,$01,$C0,$00,$00,$03,$C0
  DEFB $0F,$C0,$03,$E0,$0C,$C0,$1F,$C0
  DEFB $3F,$F0,$7F,$B0,$5F,$D8,$57,$F8
  DEFB $51,$B8,$56,$70,$57,$70,$5B,$70
  DEFB $5B,$60,$5A,$E8,$7A,$E8,$3C,$E8
  DEFB $3E,$E8,$3E,$E8,$3A,$E0,$3A,$C8
  DEFB $3A,$28,$3B,$48,$3B,$10,$3B,$F8
  DEFB $3F,$FC,$0F,$F8,$07,$F8,$0F,$F0
  DEFB $07,$F8,$03,$F0,$01,$E0,$00,$E0
  DEFB $00,$C0,$00,$C0,$00,$C0,$00,$E0
  DEFB $00,$E0,$00,$E0,$00,$E0,$00,$C0
  DEFB $00,$C0,$01,$C0,$01,$C0,$01,$C0
  DEFB $01,$E0,$01,$C0,$01,$C0,$01,$C0
  DEFB $01,$E0,$01,$C0,$3F,$FC,$DF,$FB
  DEFB $AF,$F7,$F7,$F4,$57,$F7,$8B,$FA
  DEFB $BB,$F3,$35,$E9,$2D,$EC,$55,$DE
  DEFB $CD,$DF,$EE,$E3,$B6,$EB,$81,$EC
  DEFB $DB,$DF,$DB,$D3,$4B,$D0,$57,$A0
  DEFB $57,$A0,$2F,$A0,$2F,$B8,$6F,$BE
  DEFB $5F,$BB,$2F,$DB,$DF,$DB,$DF,$DB
  DEFB $DF,$EB,$BF,$EB,$BF,$EB,$BF,$ED
  DEFB $DF,$ED,$DF,$F5,$DF,$F5,$BF,$F9
  DEFB $7F,$F9,$7F,$F9,$BF,$F5,$BF,$F5
  DEFB $7F,$F9,$E3,$08,$0D,$08,$06,$08
  DEFB $20,$08,$A0,$01,$A8,$04,$46,$03
  DEFB $86,$01,$9A,$06,$4D,$03,$C6,$08
  DEFB $C3,$00,$86,$06,$60,$03,$51,$04
  DEFB $00,$00,$00,$00,$3C,$00,$00,$FC
  DEFB $00,$00,$3E,$00,$00,$CC,$00,$01
  DEFB $FF,$00,$03,$FE,$80,$07,$FF,$40
  DEFB $05,$FF,$CE,$05,$7F,$EA,$05,$9F
  DEFB $FC,$05,$A7,$FC,$05,$BF,$7C,$05
  DEFB $BF,$98,$05,$BF,$80,$05,$3F,$80
  DEFB $07,$9F,$80,$03,$E7,$80,$FF,$C3
  DEFB $FF,$FF,$80,$FF,$7F,$80,$FF,$FF
  DEFB $00,$FF,$7F,$00,$FF,$3F,$00,$FE
  DEFB $1F,$00,$FC,$0F,$00,$88,$0F,$00
  DEFB $00,$0F,$00,$00,$0F,$00,$80,$0F
  DEFB $00,$80,$0F,$00,$80,$0F,$00,$C0
  DEFB $0F,$00,$E4,$0F,$00,$FC,$0F,$00
  DEFB $FC,$1F,$00,$FC,$79,$DD,$3E,$5E
  DEFB $3F,$DE,$3F,$EE,$3B,$E0,$3B,$F4
  DEFB $3B,$F4,$00,$00,$01,$00,$01,$00
  DEFB $01,$00,$01,$80,$01,$80,$01,$80
  DEFB $0F,$FB,$40,$1F,$F8,$C0,$3E,$F3
  DEFB $80,$3D,$8B,$80,$39,$FB,$80,$39
  DEFB $FB,$80,$39,$FB,$00,$39,$F8,$80
  DEFB $39,$F3,$80,$39,$8B,$80,$39,$FB
  DEFB $C0,$21,$FB,$40,$2D,$FB,$40,$3F
  DEFB $CB,$40,$3A,$2B,$40,$0C,$EB,$80
  DEFB $07,$00,$F8,$03,$00,$F8,$01,$00
  DEFB $FC,$01,$00,$FC,$41,$00,$FC,$61
  DEFB $00,$FC,$61,$00,$FE,$61,$00,$FC
  DEFB $61,$00,$FC,$61,$00,$FC,$61,$00
  DEFB $F8,$01,$00,$F8,$01,$00,$F8,$01
  DEFB $00,$F8,$01,$00,$F8,$03,$00,$FC
  DEFB $3D,$9C,$3D,$5C,$1E,$DE,$1F,$1A
  DEFB $17,$6A,$1A,$F2,$14,$F2,$17,$6C
  DEFB $17,$9C,$5B,$DD,$53,$DF,$79,$DD
  DEFB $3E,$5F,$3F,$CC,$3F,$F0,$3B,$F0
  DEFB $3B,$F0,$3B,$F0,$3B,$F0,$3B,$F8
  DEFB $3B,$F8,$00,$00,$00,$00,$00,$00
  DEFB $01,$00,$01,$00,$01,$C0,$01,$E0
  DEFB $01,$E0,$01,$E0,$01,$E0,$01,$C0
  DEFB $01,$C0,$5A,$5E,$5B,$DD,$5B,$DD
  DEFB $5B,$DE,$53,$DE,$79,$EC,$3E,$60
  DEFB $3F,$F8,$3F,$F8,$3B,$F8,$3B,$F0
  DEFB $3B,$F0,$3B,$F0,$3B,$F0,$3B,$F8
  DEFB $03,$F3,$11,$00,$5B,$21,$E0,$5D
  DEFB $01,$21,$27,$ED,$B0,$11,$00,$84
  DEFB $21,$00,$85,$01,$00,$11,$ED,$B0
  DEFB $C3,$00,$E0,$FF,$FF,$DE,$80,$04
  DEFB $00,$18,$18,$00,$E7,$C3,$C3,$E7
  DEFB $3B,$F0,$31,$28,$0E,$A4,$A4,$F6
  DEFB $A4,$05,$EC,$B9,$BC,$B5,$07,$9E
  DEFB $B9,$C6,$B5,$0E,$D8,$A4,$2A,$A5
  DEFB $5B,$DE,$53,$DE,$79,$EE,$3E,$6C
  DEFB $3F,$F0,$1F,$E0,$3F,$F0,$7F,$D0
  DEFB $5F,$E8,$3F,$EC,$3B,$EC,$3B,$FC
  DEFB $3B,$F4,$3B,$F4,$3B,$F4,$3B,$F8
  DEFB $3B,$F8,$1B,$F8,$13,$F8,$12,$78
  DEFB $00,$00,$03,$C0,$0F,$C0,$03,$E0
  DEFB $0C,$E0,$1F,$D0,$3F,$E8,$7F,$FC
  DEFB $5F,$FC,$57,$DC,$59,$DC,$5A,$5C
  DEFB $5B,$DC,$5B,$DC,$5B,$DC,$53,$DC
  DEFB $79,$EC,$3E,$6A,$3F,$EE,$3F,$EE
  DEFB $3B,$F0,$3B,$FC,$3B,$F4,$00,$00
  DEFB $00,$01,$E0,$00,$07,$E0,$00,$01
  DEFB $F0,$00,$06,$60,$00,$0F,$F8,$00
  DEFB $1F,$E8,$00,$3F,$F4,$00,$2F,$FE
  DEFB $00,$2B,$FE,$00,$2C,$F6,$00,$2D
  DEFB $37,$00,$2D,$F7,$00,$2D,$FB,$00
  DEFB $2D,$FB,$80,$29,$FB,$C0,$3C,$FD
  DEFB $F0,$1F,$3C,$F0,$1F,$C4,$30,$1F
  DEFB $FC,$00,$1D,$FC,$00,$1D,$FA,$00
  DEFB $1D,$FA,$00,$1D,$FA,$00,$1D,$FA
  DEFB $00,$1D,$FA,$00,$7F,$F8,$FF,$1F
  DEFB $F0,$FF,$0F,$F0,$FF,$1F,$E0,$FF
  DEFB $0F,$E0,$FF,$07,$C0,$FF,$03,$C0
  DEFB $FF,$01,$80,$FF,$01,$00,$FF,$01
  DEFB $00,$FF,$01,$00,$FF,$01,$00,$FE
  DEFB $01,$00,$FE,$01,$00,$FE,$01,$00
  DEFB $FC,$01,$00,$F0,$01,$00,$E0,$03
  DEFB $00,$E0,$03,$80,$E0,$03,$80,$F3
  DEFB $03,$80,$FF,$03,$00,$FF,$03,$00
  DEFB $FF,$03,$00,$FF,$03,$00,$FF,$03
  DEFB $00,$FF,$00,$00,$00,$01,$E0,$00
  DEFB $07,$E0,$00,$01,$F0,$00,$04,$E0
  DEFB $00,$0F,$F0,$00,$3F,$F0,$00,$3F
  DEFB $E8,$00,$5F,$F4,$00,$57,$FE,$00
  DEFB $59,$FF,$00,$BC,$77,$80,$BD,$B7
  DEFB $C0,$BD,$F9,$F0,$BD,$FC,$EC,$B5
  DEFB $FC,$3C,$B9,$FC,$0C,$7E,$7C,$00
  DEFB $3F,$84,$00,$3F,$FC,$00,$3D,$FC
  DEFB $00,$3D,$FA,$00,$3D,$FA,$00,$3D
  DEFB $FA,$00,$3D,$FA,$00,$3D,$FA,$00
  DEFB $3D,$FC,$00,$7F,$F8,$FF,$1F,$F0
  DEFB $FF,$0F,$F0,$FF,$1F,$E0,$FF,$0F
  DEFB $F0,$FF,$03,$E0,$FF,$01,$E0,$FF
  DEFB $01,$C0,$FF,$00,$80,$FF,$00,$00
  DEFB $FF,$00,$00,$FE,$00,$00,$FC,$00
  DEFB $00,$F0,$00,$00,$C0,$00,$00,$80
  DEFB $00,$80,$80,$00,$80,$83,$00,$80
  DEFB $CF,$01,$80,$FF,$01,$80,$FF,$01
  DEFB $80,$FF,$01,$00,$FF,$01,$00,$FF
  DEFB $01,$00,$FF,$01,$00,$FF,$01,$00
  DEFB $FF,$01,$80,$FF,$00,$00,$01,$E0
  DEFB $03,$E0,$01,$78,$07,$50,$0B,$B4
  DEFB $17,$AE,$3F,$8E,$3F,$DA,$3B,$C6
  DEFB $3A,$1C,$3B,$DC,$3B,$DC,$3B,$DE
  DEFB $3D,$DA,$3D,$C6,$1C,$1E,$1D,$DE
  DEFB $1E,$DE,$1D,$52,$17,$56,$17,$56
  DEFB $10,$54,$1F,$C6,$1D,$9C,$1C,$5C
  DEFB $1D,$DC,$1D,$DE,$1D,$DA,$1D,$C6
  DEFB $1E,$5E,$0F,$8E,$17,$F6,$19,$B6
  DEFB $1E,$76,$1F,$86,$10,$54,$00,$00
  DEFB $00,$F0,$01,$F0,$00,$BC,$00,$28
  DEFB $03,$DA,$03,$D7,$05,$C7,$0B,$ED
  DEFB $0F,$E1,$0F,$8E,$0E,$6E,$0F,$6E
  DEFB $07,$AC,$0B,$CA,$0D,$E6,$1E,$F6
  DEFB $1F,$78,$00,$BB,$0F,$D7,$1F,$C5
  DEFB $1F,$D8,$10,$5C,$00,$00,$0F,$80
  DEFB $3F,$80,$11,$C0,$0A,$80,$3D,$00
  DEFB $37,$00,$3F,$80,$7F,$80,$5B,$80
  DEFB $1C,$00,$5D,$80,$5D,$80,$5D,$80
  DEFB $5D,$80,$5D,$80,$5D,$80,$5D,$80
  DEFB $1C,$00,$5E,$80,$6E,$80,$60,$80
  DEFB $6E,$80,$6E,$80,$6E,$80,$71,$80
  DEFB $7F,$80,$7F,$80,$7F,$80,$7F,$80
  DEFB $20,$80,$00,$00,$03,$E0,$03,$E0
  DEFB $06,$B0,$03,$E0,$0F,$F8,$0F,$F8
  DEFB $3F,$FE,$7F,$FF,$5F,$FD,$50,$05
  DEFB $5F,$7D,$5F,$7D,$5F,$7D,$5F,$7D
  DEFB $5F,$7D,$5F,$7D,$5F,$7D,$50,$05
  DEFB $5F,$FD,$5F,$FD,$3F,$7E,$3F,$7E
  DEFB $3F,$7E,$3F,$7E,$3F,$7E,$3F,$7E
  DEFB $3F,$7E,$3F,$7E,$3F,$7E,$00,$00
  DEFB $03,$E0,$03,$E0,$04,$70,$01,$40
  DEFB $0E,$B8,$0E,$38,$3F,$7E,$7F,$7F
  DEFB $6F,$7B,$68,$0B,$6F,$7B,$6F,$7B
  DEFB $6F,$7B,$6F,$7B,$6F,$7B,$6F,$7B
  DEFB $6F,$7B,$70,$07,$7B,$6F,$3B,$6E
  DEFB $03,$60,$3B,$6E,$3B,$6E,$3B,$6E
  DEFB $07,$70,$3F,$7E,$3F,$7E,$3F,$7E
  DEFB $3F,$7E,$81,$28,$00,$00,$1F,$00
  DEFB $3F,$00,$10,$80,$05,$00,$37,$00
  DEFB $0A,$00,$34,$00,$7A,$00,$7D,$00
  DEFB $75,$00,$76,$80,$75,$00,$77,$80
  DEFB $77,$80,$77,$80,$75,$80,$76,$80
  DEFB $77,$80,$7B,$80,$7D,$80,$39,$80
  DEFB $51,$80,$61,$80,$20,$80,$21,$80
  DEFB $21,$80,$21,$80,$21,$80,$21,$80
  DEFB $21,$80,$21,$80,$21,$80,$21,$80
  DEFB $21,$80,$21,$80,$21,$80,$21,$80
  DEFB $3F,$80,$1F,$00,$07,$FF,$03,$FE
  DEFB $01,$FE,$03,$FC,$03,$FE,$01,$FE
  DEFB $03,$FF,$81,$FF,$00,$FF,$00,$FE
  DEFB $00,$FE,$00,$FC,$00,$FE,$00,$FC
  DEFB $00,$FC,$00,$FC,$00,$FC,$00,$FC
  DEFB $00,$FC,$00,$FC,$00,$FC,$01,$FC
  DEFB $00,$FC,$00,$FC,$00,$FC,$00,$FC
  DEFB $00,$FC,$00,$FC,$00,$FC,$01,$FC
  DEFB $01,$FC,$01,$FC,$01,$FC,$01,$FC
  DEFB $01,$FC,$01,$FC,$01,$FC,$01,$FC
  DEFB $01,$FC,$03,$FE,$81,$28,$00,$00
  DEFB $03,$E0,$02,$20,$07,$F0,$01,$40
  DEFB $07,$F0,$0F,$F8,$3F,$FE,$7F,$FF
  DEFB $5F,$FD,$5F,$FD,$5F,$FD,$5F,$FD
  DEFB $5F,$FD,$5F,$FD,$5F,$FD,$5F,$FD
  DEFB $5F,$7D,$5F,$7D,$5F,$7D,$5F,$7D
  DEFB $3F,$7E,$3F,$7E,$3F,$7E,$10,$80
  DEFB $10,$84,$10,$84,$10,$84,$10,$84
  DEFB $10,$84,$10,$84,$10,$84,$10,$84
  DEFB $10,$84,$10,$84,$10,$84,$10,$84
  DEFB $10,$FC,$1F,$FC,$1F,$80,$3F,$F8
  DEFB $1F,$F0,$1F,$F0,$0F,$E0,$1F,$F0
  DEFB $0F,$E0,$03,$80,$01,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $01,$00,$01,$00,$01,$00,$03,$80
  DEFB $03,$80,$03,$80,$03,$80,$03,$80
  DEFB $03,$80,$03,$80,$03,$80,$03,$80
  DEFB $03,$80,$03,$80,$03,$80,$03,$80
  DEFB $03,$80,$03,$80,$03,$C0,$00,$00
  DEFB $03,$E0,$02,$E0,$07,$F0,$01,$40
  DEFB $04,$50,$0C,$98,$36,$36,$7A,$2F
  DEFB $6D,$5B,$6D,$5B,$6E,$3B,$6B,$7B
  DEFB $6F,$7B,$6F,$7B,$6F,$7B,$6B,$6B
  DEFB $6D,$5B,$77,$77,$7B,$6F,$7D,$5F
  DEFB $39,$4E,$31,$46,$31,$46,$10,$84
  DEFB $12,$28,$1E,$76,$B0,$42,$C1,$0A
  DEFB $4C,$AE,$C4,$AE,$21,$28,$0D,$56
  DEFB $B5,$86,$B5,$0B,$2A,$B1,$9C,$B5
  DEFB $10,$3E,$A7,$90,$A7,$12,$28,$17
  DEFB $A8,$B1,$ED,$B1,$11,$37,$AE,$AF
  DEFB $AE,$11,$28,$15,$32,$B2,$5C,$B2
  DEFB $13,$38,$A7,$8A,$A7,$12,$28,$17
  DEFB $86,$B2,$42,$C1,$11,$37,$AE,$AF
  DEFB $AE,$11,$28,$1E,$10,$B3,$4C,$B3
  DEFB $0A,$E0,$A4,$32,$A5,$12,$28,$19
  DEFB $23,$D7,$4C,$90,$0F,$31,$D9,$A9
  DEFB $D9,$12,$28,$19,$1E,$B4,$D3,$B3
  DEFB $0F,$59,$AC,$D1,$AC,$22,$28,$14
  DEFB $F2,$AD,$6A,$AE,$0A,$B4,$B4,$A6
  DEFB $AE,$0A,$4C,$AE,$C4,$AE,$11,$28
  DEFB $18,$56,$B5,$86,$B5,$10,$3E,$A7
  DEFB $90,$A7,$11,$28,$15,$D4,$B5,$FE
  DEFB $B5,$13,$38,$A7,$8A,$A7,$12,$28
  DEFB $16,$28,$B6,$6A,$B6,$12,$34,$AE
  DEFB $AC,$AE,$11,$28,$1F,$AC,$B6,$EA
  DEFB $B6,$09,$4C,$A7,$9E,$A7,$11,$28
  DEFB $1A,$28,$B7,$5C,$B7,$0E,$D8,$A4
  DEFB $2A,$A5,$11,$28,$1A,$90,$B7,$C4
  DEFB $B7,$0E,$D8,$A4,$2A,$A5,$12,$28
  DEFB $19,$23,$D8,$07,$93,$0F,$13,$D6
  DEFB $8B,$D6,$12,$28,$12,$64,$B8,$9A
  DEFB $B8,$16,$44,$AC,$BC,$AC,$21,$28
  DEFB $10,$A4,$A4,$F6,$A4,$07,$D0,$B8
  DEFB $DE,$B8,$11,$D2,$A4,$24,$A5,$22
  DEFB $28,$08,$F2,$AD,$6A,$AE,$10,$EC
  DEFB $B8,$1C,$B9,$10,$3A,$AE,$B2,$AE
  DEFB $21,$28,$10,$0E,$A7,$60,$A7,$09
  DEFB $4C,$B9,$7E,$A7,$0F,$40,$A7,$92
  DEFB $A7,$21,$28,$0E,$A4,$A4,$F6,$A4
  DEFB $0C,$5E,$B9,$76,$B9,$0E,$D8,$A4
  DEFB $2A,$A5,$21,$28,$0B,$A4,$A4,$F6
  DEFB $A4,$0F,$8E,$B9,$B6,$B5,$0E,$D8
  DEFB $A4,$2A,$A5,$21,$14,$03,$4B,$98
  DEFB $73,$98,$0A,$A0,$CB,$79,$98,$07
  DEFB $65,$98,$8D,$98,$39,$28,$05,$A4
  DEFB $A4,$F6,$A4,$04,$F6,$B9,$00,$A5
  DEFB $0B,$B6,$A4,$08,$A5,$0B,$FE,$B9
  DEFB $1E,$A5,$09,$E2,$A4,$34,$A5,$11
  DEFB $28,$17,$14,$BA,$F6,$A4,$11,$D2
  DEFB $A4,$24,$A5,$12,$28,$1A,$42,$BA
  DEFB $90,$BA,$0E,$D4,$AF,$4C,$B0,$12
  DEFB $28,$1B,$DE,$BA,$2F,$BB,$0D,$D7
  DEFB $AF,$4F,$B0,$11,$28,$17,$80,$BB
  DEFB $60,$A7,$11,$3C,$A7,$8E,$A7,$21
  DEFB $28,$09,$0E,$A7,$60,$A7,$0E,$AE
  DEFB $BB,$70,$A7,$11,$3C,$A7,$8E,$A7
  DEFB $11,$28,$17,$CA,$BB,$00,$96,$11
  DEFB $3C,$A7,$8E,$A7,$11,$28,$1F,$F8
  DEFB $BB,$00,$BD,$09,$EE,$BC,$3E,$BD
  DEFB $11,$28,$1E,$36,$BC,$A2,$BD,$0A
  DEFB $8E,$BD,$DE,$BD,$11,$28,$1E,$72
  DEFB $BC,$A2,$BD,$0A,$8E,$BD,$DE,$BD
  DEFB $11,$28,$19,$F2,$BD,$A2,$BD,$0F
  DEFB $84,$BD,$D4,$BD,$81,$13,$00,$28
  DEFB $00,$28,$00,$50,$00,$50,$00,$A0
  DEFB $00,$A0,$01,$40,$05,$40,$02,$40
  DEFB $06,$A0,$18,$10,$60,$30,$60,$C0
  DEFB $61,$00,$73,$00,$3E,$00,$1E,$00
  DEFB $0C,$00,$00,$00,$FF,$C1,$FF,$C1
  DEFB $FF,$E0,$FF,$E0,$7F,$F0,$7F,$F0
  DEFB $1F,$F8,$0F,$F8,$1F,$F8,$07,$F0
  DEFB $01,$E0,$00,$E0,$00,$F0,$00,$FC
  DEFB $00,$FE,$00,$FF,$03,$FF,$87,$FF
  DEFB $CF,$FF,$81,$16,$00,$00,$00,$C0
  DEFB $03,$30,$0C,$CC,$33,$32,$4C,$CE
  DEFB $73,$32,$5C,$CA,$67,$BA,$5A,$5A
  DEFB $56,$3A,$56,$9A,$56,$CA,$56,$E6
  DEFB $56,$D2,$56,$DA,$76,$D6,$4E,$CC
  DEFB $32,$30,$0E,$C0,$03,$00,$00,$00
  DEFB $FF,$FC,$3F,$F0,$0F,$C0,$03,$80
  DEFB $01,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$80,$01,$C0,$03,$F0
  DEFB $0F,$FC,$3F,$FF,$81,$28,$00,$00
  DEFB $03,$C0,$06,$20,$07,$E0,$06,$20
  DEFB $03,$E8,$07,$9C,$18,$CC,$3E,$10
  DEFB $79,$D4,$7B,$D4,$03,$D0,$3B,$D4
  DEFB $3B,$D0,$03,$D4,$7B,$D0,$4B,$D4
  DEFB $7B,$D8,$00,$C8,$3B,$18,$3B,$D8
  DEFB $1B,$D8,$3B,$D0,$3B,$B0,$0B,$80
  DEFB $09,$70,$1F,$10,$11,$70,$1F,$00
  DEFB $00,$60,$0F,$60,$0F,$60,$0F,$20
  DEFB $05,$60,$07,$20,$05,$60,$07,$20
  DEFB $05,$70,$0F,$B8,$07,$C0,$3F,$F8
  DEFB $1F,$F0,$0F,$F0,$0F,$F0,$0F,$E0
  DEFB $1F,$C0,$07,$80,$03,$80,$01,$80
  DEFB $00,$80,$00,$80,$01,$80,$01,$80
  DEFB $01,$80,$01,$80,$00,$80,$00,$80
  DEFB $00,$C0,$01,$C0,$01,$C0,$01,$C0
  DEFB $03,$C0,$01,$E0,$01,$E0,$03,$F0
  DEFB $07,$E0,$03,$E0,$03,$E0,$03,$F0
  DEFB $07,$F0,$07,$F0,$07,$F0,$07,$F0
  DEFB $0F,$F0,$0F,$F0,$0F,$F0,$0F,$F0
  DEFB $0F,$E0,$07,$C0,$0F,$E0,$FF,$C3
  DEFB $FF,$FF,$81,$FF,$FF,$00,$FF,$FF
  DEFB $01,$FE,$7F,$00,$FE,$3F,$00,$FC
  DEFB $1F,$00,$F8,$0F,$00,$F8,$07,$00
  DEFB $F8,$03,$00,$F8,$01,$00,$FC,$00
  DEFB $00,$FC,$00,$00,$FC,$00,$00,$FC
  DEFB $01,$00,$FE,$07,$00,$FC,$3F,$00
  DEFB $FC,$1F,$00,$FC,$1F,$00,$F8,$1F
  DEFB $00,$F8,$1F,$00,$F8,$1F,$00,$F8
  DEFB $1F,$00,$F8,$1F,$00,$FC,$1F,$00
  DEFB $FC,$1F,$00,$FC,$1F,$00,$FE,$3F
  DEFB $00,$FE,$3F,$00,$FE,$3F,$00,$FE
  DEFB $83,$20,$00,$00,$00,$00,$00,$00
  DEFB $03,$C0,$00,$00,$0F,$F0,$00,$00
  DEFB $3F,$D0,$00,$00,$FF,$10,$00,$03
  DEFB $FC,$50,$00,$0F,$F2,$50,$00,$3F
  DEFB $C2,$D0,$00,$FF,$26,$D0,$03,$FC
  DEFB $14,$50,$0F,$F2,$62,$D0,$3F,$C1
  DEFB $56,$30,$6F,$13,$54,$D0,$70,$15
  DEFB $73,$10,$78,$B5,$4C,$50,$78,$B7
  DEFB $30,$50,$79,$94,$C0,$50,$79,$B3
  DEFB $04,$D0,$7A,$8C,$26,$10,$79,$31
  DEFB $2A,$D0,$78,$C1,$2A,$30,$7B,$11
  DEFB $6C,$C0,$7C,$19,$23,$00,$79,$1A
  DEFB $4C,$00,$79,$2B,$30,$00,$79,$28
  DEFB $C0,$00,$79,$B3,$00,$00,$7A,$8C
  DEFB $00,$00,$7B,$30,$00,$00,$78,$C0
  DEFB $00,$00,$3B,$00,$00,$00,$0C,$00
  DEFB $00,$00,$FF,$FF,$3F,$FC,$FF,$FF
  DEFB $0F,$F0,$FF,$FF,$03,$E0,$FF,$FF
  DEFB $00,$E0,$FF,$3F,$00,$E0,$FF,$0F
  DEFB $00,$E0,$FF,$03,$00,$E0,$FF,$00
  DEFB $00,$E0,$3F,$00,$00,$E0,$0F,$00
  DEFB $00,$E0,$03,$00,$00,$E0,$01,$00
  DEFB $00,$E0,$00,$00,$00,$E0,$00,$00
  DEFB $00,$E0,$00,$00,$00,$E0,$00,$00
  DEFB $00,$E0,$00,$00,$00,$E0,$00,$00
  DEFB $00,$E0,$00,$00,$00,$E0,$00,$00
  DEFB $00,$E0,$00,$00,$00,$E0,$00,$00
  DEFB $00,$E0,$00,$00,$00,$F8,$00,$00
  DEFB $00,$FE,$00,$00,$80,$FF,$00,$00
  DEFB $E0,$FF,$00,$00,$F8,$FF,$00,$00
  DEFB $FE,$FF,$00,$80,$FF,$FF,$00,$E0
  DEFB $FF,$FF,$01,$F8,$FF,$FF,$03,$FE
  DEFB $FF,$FF,$83,$2B,$00,$00,$00,$0C
  DEFB $00,$00,$00,$3C,$00,$00,$00,$F4
  DEFB $00,$00,$03,$DC,$00,$00,$0E,$D2
  DEFB $00,$00,$3D,$CE,$00,$00,$D6,$3A
  DEFB $00,$03,$D4,$D6,$00,$0F,$DA,$D6
  DEFB $00,$35,$4C,$96,$00,$F5,$30,$92
  DEFB $03,$F4,$C0,$B6,$06,$B3,$C0,$BE
  DEFB $3E,$8E,$C0,$DE,$F6,$32,$C0,$B2
  DEFB $D0,$82,$C0,$B6,$D3,$82,$C0,$D6
  DEFB $CE,$82,$C0,$D2,$7A,$82,$C0,$B6
  DEFB $6B,$82,$E0,$F2,$5F,$82,$E0,$BE
  DEFB $5A,$82,$E0,$F6,$5B,$82,$E0,$D2
  DEFB $6A,$82,$C0,$F6,$5B,$82,$C2,$D6
  DEFB $7F,$82,$CC,$F6,$6B,$82,$D2,$F6
  DEFB $6A,$82,$CC,$B2,$7B,$82,$D2,$B6
  DEFB $5A,$8C,$CE,$B6,$5A,$B3,$3C,$B8
  DEFB $7B,$8C,$F0,$B0,$6A,$B3,$C0,$60
  DEFB $6B,$8F,$00,$00,$6B,$BC,$00,$00
  DEFB $7A,$B0,$00,$00,$5B,$80,$00,$00
  DEFB $6A,$80,$00,$00,$5A,$80,$00,$00
  DEFB $6E,$80,$00,$00,$5B,$00,$00,$00
  DEFB $58,$00,$00,$00,$70,$00,$00,$00
  DEFB $FF,$FF,$FF,$83,$FF,$FF,$FF,$80
  DEFB $FF,$FF,$7F,$80,$FF,$FF,$0F,$80
  DEFB $FF,$FF,$03,$00,$FF,$FF,$00,$00
  DEFB $FF,$3F,$00,$00,$FF,$0F,$00,$00
  DEFB $FF,$03,$00,$00,$FF,$00,$00,$00
  DEFB $3F,$00,$00,$00,$0F,$00,$00,$00
  DEFB $03,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$80,$00,$00,$40,$E0
  DEFB $00,$00,$F0,$F0,$00,$00,$FC,$F9
  DEFB $00,$00,$FF,$FF,$00,$C0,$FF,$FF
  DEFB $00,$F0,$FF,$FF,$00,$FC,$FF,$FF
  DEFB $00,$FC,$FF,$FF,$00,$FC,$FF,$FF
  DEFB $00,$FE,$FF,$FF,$00,$FF,$FF,$FF
  DEFB $E0,$FF,$FF,$FF,$81,$2A,$80,$00
  DEFB $E0,$00,$F8,$00,$DE,$00,$EF,$80
  DEFB $D7,$E0,$EA,$78,$D6,$1E,$EA,$0E
  DEFB $D6,$0E,$EA,$0E,$D6,$7E,$EA,$8E
  DEFB $D6,$EE,$EA,$9E,$D6,$8E,$EA,$9E
  DEFB $D6,$CE,$EA,$FE,$D6,$FE,$EA,$EE
  DEFB $D6,$7E,$EA,$9E,$D6,$0E,$EA,$AE
  DEFB $D6,$0E,$EA,$AE,$D6,$4E,$EA,$0E
  DEFB $D6,$0E,$EA,$0E,$D6,$0E,$EA,$0E
  DEFB $D6,$0E,$EE,$0E,$D9,$8E,$60,$6E
  DEFB $00,$1E,$00,$0E,$00,$0E,$00,$0E
  DEFB $00,$06,$F8,$FF,$F0,$FF,$80,$FF
  DEFB $00,$FE,$00,$F8,$00,$E0,$00,$80
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$60,$00,$F9,$01,$FF,$07
  DEFB $FF,$07,$FF,$07,$FF,$0F,$84,$25
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $18,$00,$00,$00,$00,$66,$00,$00
  DEFB $00,$01,$81,$80,$00,$00,$06,$00
  DEFB $60,$00,$04,$18,$01,$E0,$00,$04
  DEFB $60,$07,$E0,$00,$1D,$80,$1F,$20
  DEFB $00,$16,$00,$7C,$20,$00,$14,$01
  DEFB $F0,$20,$00,$68,$07,$C0,$20,$01
  DEFB $88,$1F,$00,$20,$06,$1C,$7C,$07
  DEFB $20,$18,$C1,$F0,$08,$A0,$60,$67
  DEFB $C0,$07,$20,$78,$1F,$01,$C2,$20
  DEFB $7E,$7C,$02,$22,$20,$1F,$F0,$01
  DEFB $C2,$60,$67,$C0,$70,$83,$C0,$79
  DEFB $C0,$88,$85,$80,$7E,$40,$70,$9D
  DEFB $80,$7F,$40,$20,$F8,$80,$7F,$40
  DEFB $21,$75,$00,$7F,$40,$27,$78,$80
  DEFB $7F,$40,$3E,$3D,$80,$7F,$40,$5D
  DEFB $5C,$00,$7F,$41,$DE,$3A,$00,$7C
  DEFB $47,$8F,$67,$00,$7D,$DF,$57,$08
  DEFB $80,$7D,$3F,$8E,$87,$00,$7D,$7F
  DEFB $D9,$C0,$00,$1D,$7F,$C2,$20,$00
  DEFB $65,$7F,$A1,$C0,$00,$79,$7E,$70
  DEFB $00,$00,$1C,$78,$88,$00,$00,$05
  DEFB $60,$70,$00,$00,$01,$00,$00,$00
  DEFB $00,$FF,$FF,$FF,$E7,$FF,$FF,$FF
  DEFB $FF,$81,$FF,$FF,$FF,$7F,$00,$FE
  DEFB $FF,$FF,$1F,$00,$F8,$FF,$DF,$07
  DEFB $00,$F0,$FF,$8F,$01,$00,$F0,$FF
  DEFB $07,$00,$00,$F0,$FF,$03,$00,$00
  DEFB $F0,$FF,$03,$00,$00,$F0,$FF,$01
  DEFB $00,$00,$F0,$7F,$00,$00,$00,$F0
  DEFB $1F,$00,$00,$00,$F0,$07,$00,$00
  DEFB $00,$F0,$01,$00,$00,$00,$F0,$00
  DEFB $00,$00,$00,$F0,$00,$00,$00,$00
  DEFB $F0,$00,$00,$00,$00,$F0,$00,$00
  DEFB $00,$00,$F0,$00,$00,$00,$00,$F8
  DEFB $00,$00,$00,$00,$FC,$00,$00,$00
  DEFB $00,$FC,$00,$00,$00,$00,$FC,$00
  DEFB $00,$00,$00,$FC,$00,$00,$00,$00
  DEFB $FC,$00,$00,$00,$00,$FC,$00,$00
  DEFB $00,$00,$FE,$00,$00,$00,$00,$FF
  DEFB $00,$00,$00,$00,$FE,$00,$00,$00
  DEFB $00,$FC,$00,$00,$00,$0C,$FE,$00
  DEFB $00,$00,$18,$FF,$1A,$0B,$04,$17
  DEFB $03,$07,$0C,$07,$03,$1C,$12,$18
  DEFB $03,$10,$08,$04,$11,$03,$05,$1C
  DEFB $03,$E0,$E0,$FF,$FF,$1F,$F8,$F1
  DEFB $FF,$FF,$80,$0E,$00,$10,$10,$38
  DEFB $74,$7C,$44,$44,$7C,$44,$54,$7C
  DEFB $7C,$00,$F7,$E3,$E3,$C1,$80,$80
  DEFB $80,$80,$80,$80,$80,$80,$80,$C1
  DEFB $21,$28,$13,$9E,$D4,$60,$A7,$0C
  DEFB $5C,$D5,$88,$A7,$09,$4A,$A8,$30
  DEFB $A9,$00,$81,$19,$00,$00,$03,$00
  DEFB $0C,$E0,$73,$C0,$2E,$40,$2D,$40
  DEFB $2B,$40,$28,$C0,$29,$C0,$3F,$00
  DEFB $2C,$C0,$23,$40,$2C,$40,$28,$40
  DEFB $28,$40,$28,$40,$28,$40,$2C,$40
  DEFB $2E,$40,$2E,$40,$2C,$40,$68,$60
  DEFB $28,$C0,$1B,$00,$0C,$00,$3F,$FF
  DEFB $0F,$F8,$01,$F0,$00,$F8,$01,$F8
  DEFB $01,$F8,$01,$F8,$01,$F8,$01,$F8
  DEFB $01,$F8,$01,$F8,$01,$F8,$01,$F8
  DEFB $01,$F8,$01,$F8,$01,$F8,$01,$F8
  DEFB $01,$F8,$01,$F8,$01,$F8,$01,$F8
  DEFB $00,$F0,$01,$F8,$03,$FC,$07,$FF
  DEFB $84,$2B,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$60,$00,$00,$00,$01,$F8
  DEFB $00,$00,$00,$07,$FE,$00,$00,$00
  DEFB $1F,$FA,$00,$00,$00,$7F,$E6,$00
  DEFB $00,$01,$FF,$9A,$00,$00,$07,$FE
  DEFB $62,$00,$00,$1F,$F9,$86,$00,$00
  DEFB $7F,$E6,$12,$00,$01,$FF,$98,$0A
  DEFB $00,$07,$FE,$60,$13,$00,$1F,$F9
  DEFB $80,$0D,$00,$7F,$E6,$00,$31,$00
  DEFB $5F,$98,$06,$C1,$00,$66,$60,$1F
  DEFB $03,$00,$5B,$80,$7E,$0C,$C0,$46
  DEFB $11,$FE,$33,$70,$5A,$43,$FC,$CD
  DEFB $F0,$5A,$23,$F3,$3F,$C0,$5A,$4F
  DEFB $CC,$DF,$00,$5A,$33,$33,$7D,$00
  DEFB $5A,$C0,$CD,$F3,$00,$5B,$03,$3F
  DEFB $C5,$00,$5B,$0C,$DF,$2B,$00,$5B
  DEFB $33,$7C,$55,$00,$63,$CD,$F2,$AB
  DEFB $00,$5D,$37,$C5,$55,$00,$5B,$DF
  DEFB $2A,$AB,$00,$5A,$FC,$55,$55,$00
  DEFB $5A,$32,$AA,$AF,$C0,$5B,$05,$55
  DEFB $70,$C0,$5A,$AA,$AA,$C0,$00,$5B
  DEFB $55,$57,$00,$00,$5A,$AA,$AC,$00
  DEFB $00,$5B,$55,$73,$00,$00,$5A,$AA
  DEFB $CC,$00,$00,$5B,$57,$30,$00,$00
  DEFB $62,$AC,$00,$00,$00,$1B,$70,$00
  DEFB $00,$00,$06,$C0,$00,$00,$00,$01
  DEFB $80,$00,$00,$00,$01,$80,$00,$00
  DEFB $00,$FF,$FF,$FF,$F9,$FF,$FF,$FF
  DEFB $7F,$E0,$FF,$FF,$FF,$1F,$80,$FF
  DEFB $FF,$FF,$07,$00,$FF,$FF,$FF,$01
  DEFB $00,$FF,$FF,$7F,$00,$00,$FF,$FF
  DEFB $1F,$00,$00,$FF,$FF,$07,$00,$00
  DEFB $FF,$FF,$01,$00,$00,$FF,$7F,$00
  DEFB $00,$00,$FF,$1F,$00,$00,$00,$FF
  DEFB $07,$00,$00,$00,$FE,$01,$00,$00
  DEFB $00,$FE,$00,$00,$00,$00,$FE,$00
  DEFB $00,$00,$00,$FE,$00,$00,$00,$00
  DEFB $FC,$00,$00,$00,$00,$F0,$00,$00
  DEFB $00,$00,$E0,$00,$00,$00,$00,$E0
  DEFB $00,$00,$00,$00,$F0,$00,$00,$00
  DEFB $00,$FC,$00,$00,$00,$00,$FE,$00
  DEFB $00,$00,$00,$FE,$00,$00,$00,$00
  DEFB $FE,$00,$00,$00,$00,$FE,$00,$00
  DEFB $00,$00,$FE,$00,$00,$00,$00,$FE
  DEFB $00,$00,$00,$00,$FE,$00,$00,$00
  DEFB $00,$FE,$00,$00,$00,$00,$FC,$00
  DEFB $00,$00,$00,$F8,$00,$00,$00,$10
  DEFB $F8,$00,$00,$00,$E0,$FC,$00,$00
  DEFB $00,$FC,$FF,$00,$00,$00,$FF,$FF
  DEFB $00,$00,$00,$FE,$FF,$00,$00,$00
  DEFB $FF,$FF,$00,$00,$C0,$FF,$FF,$00
  DEFB $00,$F3,$FF,$FF,$01,$C0,$FF,$FF
  DEFB $FF,$07,$F0,$FF,$FF,$FF,$1F,$FC
  DEFB $FF,$FF,$FF,$3F,$FC,$FF,$FF,$FF
  DEFB $81,$16,$00,$00,$00,$06,$00,$1A
  DEFB $00,$62,$01,$92,$06,$7A,$19,$FA
  DEFB $67,$5A,$4F,$E2,$5E,$DA,$5A,$BA
  DEFB $5C,$5A,$5B,$6A,$46,$D2,$5D,$66
  DEFB $5B,$98,$5C,$60,$49,$80,$46,$00
  DEFB $58,$00,$60,$00,$00,$00,$FF,$9F
  DEFB $FF,$07,$FF,$01,$7F,$00,$1F,$00
  DEFB $07,$00,$01,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$80,$00,$E0
  DEFB $00,$F8,$00,$FE,$80,$FF,$E0,$FF
  DEFB $F9,$FF,$81,$15,$00,$00,$00,$60
  DEFB $01,$A0,$06,$20,$19,$20,$67,$A0
  DEFB $4C,$A0,$5A,$A0,$5A,$A0,$58,$A0
  DEFB $5A,$20,$41,$A0,$4F,$A0,$5E,$A0
  DEFB $5E,$A0,$56,$60,$51,$80,$46,$00
  DEFB $58,$00,$60,$00,$00,$00,$FF,$F9
  DEFB $7F,$F0,$1F,$F0,$07,$F0,$01,$F0
  DEFB $00,$F0,$00,$F0,$00,$F0,$00,$F0
  DEFB $00,$F0,$00,$F0,$00,$F0,$00,$F0
  DEFB $00,$F0,$00,$F0,$00,$F0,$00,$F8
  DEFB $00,$FE,$80,$FF,$E0,$FF,$F9,$FF
  DEFB $41,$15,$E2,$C8,$00,$00,$00,$60
  DEFB $01,$A0,$06,$20,$18,$20,$61,$A0
  DEFB $41,$A0,$4C,$20,$57,$20,$51,$20
  DEFB $44,$20,$52,$20,$45,$20,$4E,$20
  DEFB $46,$20,$46,$60,$41,$80,$46,$00
  DEFB $58,$00,$60,$00,$00,$00,$84,$20
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $C0,$00,$00,$00,$03,$30,$00,$00
  DEFB $00,$0C,$0C,$00,$00,$00,$30,$03
  DEFB $00,$00,$00,$C8,$00,$C0,$00,$03
  DEFB $3E,$10,$30,$00,$0C,$FF,$50,$E0
  DEFB $00,$33,$FC,$73,$E0,$00,$C7,$F0
  DEFB $CF,$20,$03,$03,$C3,$3C,$A0,$0C
  DEFB $3C,$8C,$F3,$A0,$70,$66,$33,$CF
  DEFB $A0,$38,$3C,$CF,$2F,$A0,$2E,$3C
  DEFB $3C,$EF,$A0,$37,$80,$F3,$EF,$A0
  DEFB $2B,$E3,$CF,$EF,$A0,$35,$7F,$2F
  DEFB $EF,$A0,$2A,$BC,$EF,$EF,$20,$35
  DEFB $5B,$EF,$EC,$E0,$2A,$AB,$EF,$E3
  DEFB $E0,$35,$5B,$EF,$CC,$E0,$2A,$AB
  DEFB $EF,$30,$60,$35,$5B,$EC,$C0,$00
  DEFB $2A,$AB,$E3,$00,$00,$3D,$5B,$CC
  DEFB $00,$00,$36,$AB,$30,$00,$00,$31
  DEFB $D8,$C0,$00,$00,$00,$6B,$00,$00
  DEFB $00,$00,$1C,$00,$00,$00,$00,$1C
  DEFB $00,$00,$00,$00,$1C,$00,$00,$00
  DEFB $FF,$FF,$FF,$FC,$FF,$FF,$FF,$3F
  DEFB $F0,$FF,$FF,$FF,$0F,$C0,$FF,$FF
  DEFB $FF,$03,$00,$FF,$FF,$FF,$00,$00
  DEFB $FC,$FF,$3F,$00,$00,$F0,$FF,$0F
  DEFB $00,$00,$E0,$FF,$03,$00,$00,$F0
  DEFB $FF,$00,$00,$00,$F0,$3F,$00,$00
  DEFB $00,$F0,$0F,$00,$00,$00,$F0,$01
  DEFB $00,$00,$00,$F0,$00,$00,$00,$00
  DEFB $F0,$01,$00,$00,$00,$F0,$01,$00
  DEFB $00,$00,$F0,$01,$00,$00,$00,$F0
  DEFB $01,$00,$00,$00,$F0,$01,$00,$00
  DEFB $00,$F0,$01,$00,$00,$00,$F0,$01
  DEFB $00,$00,$00,$F0,$01,$00,$00,$00
  DEFB $F0,$01,$00,$00,$00,$F0,$01,$00
  DEFB $00,$C0,$F0,$01,$00,$00,$F0,$F9
  DEFB $01,$00,$00,$FC,$FF,$01,$00,$00
  DEFB $FF,$FF,$01,$00,$C0,$FF,$FF,$01
  DEFB $00,$F0,$FF,$FF,$73,$00,$FC,$FF
  DEFB $FF,$FF,$01,$FF,$FF,$FF,$FF,$83
  DEFB $FF,$FF,$FF,$FF,$83,$FF,$FF,$FF
  DEFB $44,$20,$DC,$C9,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$C0,$00,$00,$00
  DEFB $03,$30,$00,$00,$00,$0C,$0C,$00
  DEFB $00,$00,$30,$F3,$00,$00,$00,$C1
  DEFB $98,$C0,$00,$13,$18,$60,$30,$00
  DEFB $5C,$62,$F0,$E0,$00,$71,$8F,$83
  DEFB $E0,$00,$D6,$3F,$CF,$20,$03,$58
  DEFB $FF,$3C,$A0,$0C,$63,$FC,$F3,$A0
  DEFB $70,$01,$F3,$CF,$20,$38,$00,$4F
  DEFB $2C,$A0,$2E,$00,$3E,$63,$A0,$37
  DEFB $80,$F2,$AF,$20,$2B,$E3,$C3,$6C
  DEFB $A0,$35,$7F,$2E,$A3,$A0,$2A,$BC
  DEFB $E3,$6F,$20,$35,$5B,$C0,$EC,$E0
  DEFB $2A,$AB,$20,$33,$E0,$35,$58,$E0
  DEFB $0C,$E0,$2A,$AB,$C0,$00,$60,$35
  DEFB $5B,$20,$00,$00,$2A,$A8,$E0,$00
  DEFB $00,$3D,$5B,$C0,$00,$00,$36,$AB
  DEFB $20,$00,$00,$31,$D8,$C0,$00,$00
  DEFB $00,$6B,$00,$00,$00,$00,$1C,$00
  DEFB $00,$00,$00,$1C,$00,$00,$00,$00
  DEFB $1C,$00,$00,$00,$82,$15,$00,$00
  DEFB $02,$00,$01,$8C,$00,$06,$F0,$00
  DEFB $1B,$58,$00,$6D,$40,$01,$B5,$40
  DEFB $06,$D5,$40,$1B,$55,$40,$6D,$55
  DEFB $40,$55,$55,$42,$75,$55,$4C,$75
  DEFB $55,$70,$75,$55,$C0,$75,$57,$40
  DEFB $75,$5D,$00,$75,$74,$00,$75,$D0
  DEFB $00,$77,$40,$00,$5D,$00,$00,$74
  DEFB $00,$00,$10,$00,$00,$FF,$7F,$0E
  DEFB $FF,$1F,$80,$FF,$07,$C0,$FF,$01
  DEFB $C0,$7F,$00,$E0,$1F,$00,$F8,$07
  DEFB $00,$F8,$01,$00,$F8,$00,$00,$B8
  DEFB $00,$00,$08,$00,$00,$80,$00,$00
  DEFB $C0,$00,$00,$F0,$00,$00,$F8,$00
  DEFB $00,$FC,$00,$00,$FF,$00,$C0,$FF
  DEFB $00,$F0,$FF,$00,$FC,$FF,$00,$FF
  DEFB $FF,$C1,$FF,$FF,$00,$44,$00,$44
  DEFB $00,$12,$03,$92,$07,$DA,$07,$DA
  DEFB $00,$92,$03,$12,$03,$44,$03,$44
  DEFB $22,$1E,$0F,$9D,$98,$F7,$98,$0A
  DEFB $C5,$CB,$24,$99,$05,$E8,$98,$42
  DEFB $99,$59,$D9,$18,$47,$64,$D8,$41
  DEFB $93,$58,$41,$4F,$D8,$41,$B0,$D8
  DEFB $41,$BF,$28,$41,$AC,$98,$41,$B2
  DEFB $78,$41,$89,$F8,$41,$A7,$E0,$21
  DEFB $15,$06,$53,$99,$7D,$99,$05,$F4
  DEFB $CB,$89,$99,$0A,$69,$99,$93,$99
  DEFB $DE,$32,$E9,$AA,$F3,$1A,$F2,$B2
  DEFB $F1,$82,$83,$26,$00,$00,$00,$00
  DEFB $00,$00,$00,$30,$00,$00,$00,$F0
  DEFB $00,$00,$03,$D0,$00,$00,$0F,$10
  DEFB $00,$00,$3C,$D0,$00,$00,$F3,$50
  DEFB $00,$03,$CD,$50,$00,$0F,$31,$50
  DEFB $00,$3C,$C1,$50,$00,$F3,$01,$50
  DEFB $03,$CF,$01,$50,$0F,$3B,$01,$50
  DEFB $3C,$CB,$01,$50,$73,$0B,$01,$50
  DEFB $6C,$0B,$01,$50,$68,$0B,$01,$50
  DEFB $68,$0B,$01,$50,$68,$0B,$81,$50
  DEFB $68,$0B,$81,$50,$68,$0B,$81,$50
  DEFB $68,$0B,$81,$50,$68,$0B,$03,$50
  DEFB $68,$0B,$0C,$D0,$68,$0B,$33,$30
  DEFB $68,$0B,$4C,$F0,$68,$0B,$33,$C0
  DEFB $68,$0B,$4F,$00,$68,$33,$3C,$00
  DEFB $68,$CC,$F0,$00,$6B,$33,$C0,$00
  DEFB $6C,$CF,$00,$00,$6B,$3C,$00,$00
  DEFB $6C,$F0,$00,$00,$63,$C0,$00,$00
  DEFB $6F,$00,$00,$00,$7C,$00,$00,$00
  DEFB $30,$00,$00,$00,$FF,$FF,$FF,$F3
  DEFB $FF,$FF,$FF,$E0,$FF,$FF,$3F,$E0
  DEFB $FF,$FF,$0F,$E0,$FF,$FF,$03,$E0
  DEFB $FF,$FF,$00,$E0,$FF,$3F,$00,$E0
  DEFB $FF,$0F,$00,$E0,$FF,$03,$00,$E0
  DEFB $FF,$00,$00,$E0,$3F,$00,$00,$E0
  DEFB $0F,$00,$00,$E0,$03,$00,$00,$E0
  DEFB $01,$00,$00,$E0,$00,$00,$00,$E0
  DEFB $00,$00,$00,$E0,$00,$00,$00,$E0
  DEFB $00,$00,$00,$E0,$00,$00,$00,$E0
  DEFB $00,$00,$00,$E0,$00,$00,$00,$E0
  DEFB $00,$00,$00,$E0,$00,$00,$00,$E0
  DEFB $00,$00,$00,$E0,$00,$00,$00,$E0
  DEFB $00,$00,$00,$E0,$00,$00,$00,$F0
  DEFB $00,$00,$00,$FC,$00,$00,$00,$FF
  DEFB $00,$00,$C0,$FF,$00,$00,$F0,$FF
  DEFB $00,$00,$FC,$FF,$00,$00,$FF,$FF
  DEFB $00,$C0,$FF,$FF,$00,$F0,$FF,$FF
  DEFB $00,$FC,$FF,$FF,$00,$FF,$FF,$FF
  DEFB $C1,$FF,$FF,$FF,$81,$14,$00,$00
  DEFB $00,$00,$02,$20,$00,$00,$22,$20
  DEFB $22,$20,$02,$20,$22,$20,$20,$00
  DEFB $27,$70,$22,$20,$02,$C0,$71,$00
  DEFB $2E,$00,$32,$00,$03,$00,$06,$80
  DEFB $0C,$80,$0E,$00,$00,$00,$FF,$FF
  DEFB $BF,$FB,$1F,$F1,$9B,$FB,$11,$F1
  DEFB $11,$F1,$1B,$F1,$11,$F1,$11,$F1
  DEFB $01,$E0,$11,$F0,$11,$F8,$00,$FC
  DEFB $01,$FF,$01,$FF,$13,$FE,$0F,$FC
  DEFB $07,$FC,$07,$FE,$8F,$FF,$11,$14
  DEFB $05,$8E,$CD,$98,$CD,$0F,$3C,$CD
  DEFB $64,$CD,$00,$00,$02,$20,$02,$20
  DEFB $00,$00,$02,$20,$BF,$FB,$1F,$F1
  DEFB $1F,$F1,$BF,$FB,$1B,$F1,$21,$23
  DEFB $15,$A7,$8E,$ED,$8E,$05,$B3,$CD
  DEFB $17,$8F,$09,$DB,$8E,$21,$8F,$6B
  DEFB $40,$6F,$C0,$6F,$40,$6E,$C0,$68
  DEFB $C0,$21,$19,$0F,$48,$C6,$7A,$C6
  DEFB $06,$CE,$CD,$98,$C6,$04,$72,$C6
  DEFB $A4,$C6,$29,$C0,$2B,$C0,$2B,$C0
  DEFB $2B,$C0,$29,$40,$28,$40,$81,$10
  DEFB $01,$00,$04,$00,$05,$80,$02,$46
  DEFB $00,$88,$54,$10,$49,$26,$39,$48
  DEFB $05,$74,$02,$A8,$09,$80,$05,$94
  DEFB $01,$80,$02,$40,$03,$C0,$01,$80
  DEFB $1F,$FE,$0F,$FE,$0F,$9C,$1F,$00
  DEFB $35,$84,$C0,$A2,$00,$12,$01,$80
  DEFB $03,$80,$0F,$C0,$07,$D4,$0F,$80
  DEFB $1F,$D4,$1F,$F8,$1F,$F8,$3F,$FC
  DEFB $83,$18,$00,$00,$0E,$00,$00,$00
  DEFB $3F,$80,$00,$00,$FF,$E0,$00,$03
  DEFB $FF,$C0,$00,$0F,$FE,$40,$00,$3F
  DEFB $F8,$40,$00,$FF,$F3,$40,$03,$FF
  DEFB $95,$40,$0F,$FE,$11,$40,$7F,$FC
  DEFB $D5,$40,$2F,$F5,$54,$40,$33,$C5
  DEFB $11,$C0,$3D,$14,$D6,$00,$3F,$65
  DEFB $19,$C0,$3F,$14,$66,$C0,$3F,$75
  DEFB $98,$C0,$3F,$46,$60,$00,$3F,$19
  DEFB $80,$00,$0F,$66,$00,$00,$33,$98
  DEFB $00,$00,$38,$60,$00,$00,$37,$80
  DEFB $00,$00,$03,$00,$00,$00,$03,$00
  DEFB $00,$00,$FF,$FF,$03,$FE,$FF,$FF
  DEFB $00,$F8,$FF,$3F,$00,$F0,$FF,$0F
  DEFB $00,$F8,$FF,$03,$00,$F8,$FF,$00
  DEFB $00,$F8,$3F,$00,$00,$F8,$0F,$00
  DEFB $00,$F8,$01,$00,$00,$F8,$00,$00
  DEFB $00,$F8,$01,$00,$00,$F8,$01,$00
  DEFB $00,$F8,$01,$00,$00,$F8,$01,$00
  DEFB $00,$F8,$01,$00,$00,$F8,$01,$00
  DEFB $00,$F8,$01,$00,$E0,$FC,$01,$00
  DEFB $F8,$FF,$01,$00,$FE,$FF,$01,$80
  DEFB $FF,$FF,$01,$E0,$FF,$FF,$01,$F8
  DEFB $FF,$FF,$DF,$8A,$8B,$CA,$0A,$4B
  DEFB $4A,$1F,$43,$18,$7E,$CE,$00,$00
  DEFB $0C,$00,$00,$00,$33,$00,$00,$00
  DEFB $C0,$C0,$00,$03,$01,$C0,$00,$0C
  DEFB $06,$40,$00,$30,$19,$C0,$00,$C0
  DEFB $76,$40,$03,$01,$99,$C0,$0C,$06
  DEFB $16,$40,$30,$1C,$19,$C0,$2C,$74
  DEFB $56,$40,$23,$D4,$19,$C0,$21,$54
  DEFB $16,$40,$21,$54,$18,$40,$21,$54
  DEFB $60,$40,$21,$55,$80,$40,$21,$56
  DEFB $00,$00,$31,$58,$00,$00,$2D,$60
  DEFB $00,$00,$23,$80,$00,$00,$21,$00
  DEFB $00,$00,$21,$00,$00,$00,$01,$00
  DEFB $00,$00,$01,$00,$00,$00,$81,$0C
  DEFB $00,$7F,$00,$7E,$00,$FE,$00,$FC
  DEFB $01,$F8,$01,$F0,$03,$E0,$07,$C0
  DEFB $0F,$80,$3E,$00,$F8,$00,$00,$00
  DEFB $FF,$00,$FF,$FE,$FF,$7E,$7F,$7F
  DEFB $7F,$BF,$BF,$DF,$BF,$EF,$DF,$F7
  DEFB $EF,$FB,$F3,$FD,$7C,$FE,$9F,$FF
  DEFB $0F,$CA,$F7,$AC,$BB,$54,$BD,$51
  DEFB $DD,$6B,$5D,$AB,$DD,$AA,$DD,$B2
  DEFB $1D,$A8,$FD,$77,$FD,$77,$FB,$77
  DEFB $03,$50,$FB,$5B,$FB,$BB,$3B,$7A
  DEFB $FB,$7B,$FB,$7B,$FB,$B3,$FB,$D3
  DEFB $17,$D2,$41,$26,$88,$B3,$00,$00
  DEFB $07,$80,$0B,$C0,$16,$40,$15,$C0
  DEFB $2A,$80,$2B,$80,$39,$20,$48,$60
  DEFB $54,$F0,$67,$F0,$6F,$80,$0B,$A0
  DEFB $24,$60,$67,$E0,$47,$A4,$44,$22
  DEFB $48,$11,$48,$11,$48,$30,$48,$B0
  DEFB $6F,$B0,$2F,$D0,$27,$D0,$03,$D0
  DEFB $01,$E0,$00,$60,$00,$60,$00,$E0
  DEFB $00,$E0,$01,$E0,$01,$E0,$01,$60
  DEFB $06,$20,$06,$20,$02,$60,$03,$60
  DEFB $00,$20,$21,$28,$17,$C8,$D3,$2F
  DEFB $DA,$07,$18,$D4,$5D,$DA,$0A,$4C
  DEFB $A5,$2E,$A6,$00

; Graphics address lookup window
;
; F07B indexes by twice an 8-bit ID. 208 entry-image slots decode in four
; formats; 48 are rejected. Runtime graphics may change.
GraphicsPointerWindow:
  DEFB $FA,$9C,$A0,$A4,$7C,$A9,$88,$A9
  DEFB $94,$A9,$A0,$A9,$AC,$A9,$B8,$A9
  DEFB $C4,$A9,$D0,$A9,$C8,$BF,$D4,$BF
  DEFB $0C,$AC,$FE,$AC,$65,$BE,$FA,$BE
  DEFB $FA,$BE,$7D,$BE,$30,$BE,$2D,$BF
  DEFB $CA,$BE,$D6,$BE,$84,$AF,$7D,$BE
  DEFB $EE,$BE,$3E,$BF,$D6,$B9,$60,$BF
  DEFB $7B,$BF,$87,$BF,$93,$BF,$E0,$BF
  DEFB $C2,$D3,$EE,$CF,$92,$D7,$A3,$D7
  DEFB $B4,$D7,$64,$79,$75,$79,$86,$79
  DEFB $DF,$97,$AE,$BC,$50,$BD,$1A,$89
  DEFB $C6,$D5,$1C,$D1,$97,$79,$1C,$D1
  DEFB $E2,$BE,$9F,$D0,$09,$89,$09,$89
  DEFB $00,$00,$00,$00,$A8,$79,$00,$00
  DEFB $00,$00,$09,$89,$B9,$79,$00,$00
  DEFB $00,$00,$00,$00,$EC,$BF,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$93,$DC
  DEFB $A7,$A0,$41,$A1,$DF,$A1,$7D,$A2
  DEFB $1B,$A3,$93,$DC,$31,$DD,$CF,$DD
  DEFB $6D,$DE,$93,$DC,$00,$00,$00,$21
  DEFB $28,$07,$9E,$D4,$60,$A7,$12,$6E
  DEFB $D7,$97,$90,$0F,$D0,$D4,$92,$A7
  DEFB $0A,$A7,$DC,$A9,$E8,$A9,$F4,$A9
  DEFB $00,$AA,$0C,$AA,$18,$AA,$24,$AA
  DEFB $30,$AA,$6D,$DE,$00,$00,$00,$00
  DEFB $24,$BE,$30,$BE,$41,$BE,$4D,$BE
  DEFB $59,$BE,$89,$BE,$9A,$BE,$A6,$BE
  DEFB $B2,$BE,$F0,$AD,$BE,$BE,$0B,$BF
  DEFB $1C,$BF,$E2,$AE,$9F,$BF,$AB,$BF
  DEFB $BC,$BF,$00,$00,$00,$00,$98,$D4
  DEFB $F0,$97,$01,$98,$12,$98,$23,$98
  DEFB $34,$98,$34,$C6,$E7,$88,$F8,$88
  DEFB $00,$00,$00,$00,$00,$00,$CA,$79
  DEFB $CA,$79,$71,$BE,$9F,$D0,$53,$79
  DEFB $CA,$79,$DB,$79,$E4,$D8,$EC,$79
  DEFB $FD,$79,$64,$79,$21,$28,$06,$C8
  DEFB $D3,$2F,$DA,$13,$C5,$D7,$BB,$90
  DEFB $0F,$FA,$D3,$28,$A5,$00,$00,$00
  DEFB $00,$00,$00,$00,$6D,$DE,$6D,$DE
  DEFB $BD,$DE,$5B,$DF,$20,$7C,$9E,$CF
  DEFB $BE,$7C,$5C,$7D,$FA,$7D,$00,$00
  DEFB $00,$00,$00,$00,$79,$DC,$9D,$9A
  DEFB $9A,$B1,$A0,$C0,$A3,$DA,$1D,$DB
  DEFB $A7,$DB,$CA,$B9,$76,$9F,$AC,$C6
  DEFB $5C,$C8,$B6,$C8,$0C,$C9,$3A,$C9
  DEFB $7C,$CA,$20,$CB,$4F,$BF,$B4,$CB
  DEFB $E3,$CB,$FE,$CB,$82,$CD,$A2,$CD
  DEFB $BD,$CD,$DA,$CD,$1C,$CE,$DE,$CE
  DEFB $35,$88,$00,$00,$E3,$89,$51,$8A
  DEFB $E9,$8A,$13,$8C,$A5,$8C,$EB,$8C
  DEFB $11,$8D,$37,$8D,$9D,$8D,$07,$8E
  DEFB $56,$8E,$A5,$8E,$33,$8F,$FA,$9C
  DEFB $E1,$90,$37,$91,$85,$91,$23,$92
  DEFB $75,$92,$BC,$87,$30,$CD,$5B,$94
  DEFB $46,$C6,$37,$96,$CD,$96,$DF,$97
  DEFB $49,$98,$9B,$98,$51,$99,$A7,$99
  DEFB $35,$9A,$9D,$9A,$03,$9B,$5D,$9C
  DEFB $69,$9C,$00,$A4,$00,$00,$00,$00
  DEFB $00,$00,$3C,$AA,$B0,$AA,$24,$AB
  DEFB $98,$AB,$02,$9F,$75,$9C,$E1,$94
  DEFB $40,$B1,$69,$B4,$F8,$BF,$E8,$94
  DEFB $CB,$B2,$9A,$B1,$82,$A4,$46,$C0
  DEFB $A0,$C0,$9C,$C1,$9E,$C2,$F8,$C3
  DEFB $A2,$C4,$16,$C6,$34,$C6,$00,$00
  DEFB $87,$1C,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$7F,$FF,$FF,$FF,$FF
  DEFB $FE,$00,$03,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$C0,$0F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$F0,$1F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$F8,$1F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$F8,$3F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$FC,$3F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$FC,$3F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$FC,$7F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$FE,$7F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$FE,$7F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$FE,$7F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$FE,$7F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$FE,$7F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$FE,$7F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$FE,$7F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$FE,$7F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$FE,$7F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$FE,$3F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$FC,$3F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$FC,$3F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$FC,$1F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$F8,$1F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$F8,$0F,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$F0,$03,$FF,$FF,$FF,$FF,$FF
  DEFB $FF,$C0,$00,$7F,$FF,$FF,$FF,$FF
  DEFB $FE,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$FF,$03,$00,$00,$00,$00
  DEFB $C0,$FF,$3F,$00,$00,$00,$00,$00
  DEFB $00,$FC,$0F,$00,$00,$00,$00,$00
  DEFB $00,$F0,$07,$00,$00,$00,$00,$00
  DEFB $00,$E0,$03,$00,$00,$00,$00,$00
  DEFB $00,$C0,$03,$00,$00,$00,$00,$00
  DEFB $00,$C0,$01,$00,$00,$00,$00,$00
  DEFB $00,$80,$01,$00,$00,$00,$00,$00
  DEFB $00,$80,$01,$00,$00,$00,$00,$00
  DEFB $00,$80,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$00,$00,$00,$00,$00,$00
  DEFB $00,$00,$01,$00,$00,$00,$00,$00
  DEFB $00,$80,$01,$00,$00,$00,$00,$00
  DEFB $00,$80,$01,$00,$00,$00,$00,$00
  DEFB $00,$80,$03,$00,$00,$00,$00,$00
  DEFB $00,$C0,$03,$00,$00,$00,$00,$00
  DEFB $00,$C0,$07,$00,$00,$00,$00,$00
  DEFB $00,$E0,$0F,$00,$00,$00,$00,$00
  DEFB $00,$F0,$3F,$00,$00,$00,$00,$00
  DEFB $00,$FC,$FF,$03,$00,$00,$00,$00
  DEFB $C0,$FF,$41,$29,$2D,$DA,$00,$00
  DEFB $00,$00,$03,$C0,$0F,$C0,$02,$E0
  DEFB $07,$C0,$18,$60,$3F,$80,$7F,$F0
  DEFB $5F,$F0,$5F,$F8,$5F,$E8,$5F,$D8
  DEFB $5F,$D8,$5F,$D8,$5F,$D8,$5F,$D8
  DEFB $7B,$D8,$3B,$D8,$3B,$D8,$3B,$D8
  DEFB $3B,$E8,$3B,$E8,$0B,$F0,$13,$F0
  DEFB $10,$F0,$12,$10,$12,$10,$12,$10
  DEFB $12,$10,$12,$10,$12,$10,$12,$10
  DEFB $12,$10,$12,$10,$12,$10,$12,$10
  DEFB $12,$10,$1E,$30,$0F,$E0,$03,$80
  DEFB $17,$F0,$14,$E0,$0C,$20,$0C,$20
  DEFB $04,$20,$04,$20,$04,$20,$0B,$F0
  DEFB $08,$F0,$0A,$10,$0A,$10,$0A,$10
  DEFB $0A,$10,$0A,$10,$0A,$10,$0A,$10
  DEFB $0C,$20,$04,$20,$13,$F8,$10,$F8
  DEFB $11,$08,$11,$08,$11,$08,$11,$08
  DEFB $11,$08,$3B,$E8,$3B,$E8,$0B,$F0
  DEFB $13,$F0,$10,$F0,$12,$08,$22,$08
  DEFB $21,$08,$21,$08,$23,$F0,$24,$F0
  DEFB $22,$08,$22,$08,$21,$08,$21,$08
  DEFB $21,$08,$03,$F0,$08,$F0,$09,$10
  DEFB $09,$08,$09,$08,$09,$08,$09,$08
  DEFB $03,$F0,$0A,$F0,$0A,$10,$0A,$10
  DEFB $0A,$10,$0A,$10,$0A,$10,$0C,$30
  DEFB $1B,$F0,$10,$F8,$18,$38,$18,$48
  DEFB $08,$48,$10,$88,$10,$88,$21,$04
  DEFB $41,$29,$5E,$A7,$00,$00,$00,$00
  DEFB $01,$E0,$03,$E0,$01,$78,$00,$D0
  DEFB $07,$74,$03,$2A,$0D,$8A,$1D,$96
  DEFB $3E,$D4,$3B,$54,$3B,$4C,$3B,$94
  DEFB $3B,$DC,$3B,$DE,$3B,$DE,$3B,$DA
  DEFB $3A,$5A,$39,$DC,$3D,$DE,$1D,$DE
  DEFB $1E,$DE,$0C,$CC,$08,$C8,$08,$C8
  DEFB $08,$48,$08,$48,$08,$48,$08,$48
  DEFB $08,$48,$08,$48,$08,$48,$08,$48
  DEFB $08,$48,$08,$48,$08,$48,$08,$48
  DEFB $08,$78,$0F,$F0,$03,$C0,$3D,$DE
  DEFB $1D,$CE,$1E,$CE,$0C,$CC,$08,$CC
  DEFB $08,$48,$08,$48,$08,$50,$10,$90
  DEFB $20,$90,$41,$10,$42,$10,$1C,$CE
  DEFB $1E,$EE,$1C,$EC,$10,$E0,$10,$90
  DEFB $10,$90,$10,$90,$10,$90,$10,$90
  DEFB $10,$90,$20,$A0,$20,$A0,$41,$20
  DEFB $41,$20,$0C,$D8,$08,$D8,$08,$50
  DEFB $04,$20,$04,$20,$04,$20,$04,$20
  DEFB $04,$20,$1D,$EE,$1E,$EE,$1C,$EC
  DEFB $18,$6C,$14,$68,$14,$20,$12,$10
  DEFB $12,$10,$12,$08,$11,$08,$11,$08
  DEFB $1D,$DE,$1E,$EE,$1C,$6C,$14,$2C
  DEFB $14,$10,$12,$10,$12,$10,$12,$08
  DEFB $11,$08,$21,$08,$3D,$CE,$1D,$EE
  DEFB $1E,$6E,$0C,$3C,$08,$38,$04,$28
  DEFB $04,$28,$04,$28,$04,$28,$04,$10
  DEFB $0A,$10,$12,$10,$1C,$CC,$10,$C8
  DEFB $10,$C8,$10,$48,$08,$44,$08,$44
  DEFB $08,$44,$08,$48,$1E,$EE,$0C,$6C
  DEFB $08,$68,$08,$48,$08,$48,$08,$48
  DEFB $08,$48,$08,$48,$10,$88,$10,$88
  DEFB $5F,$DF,$7B,$DD,$3B,$DF,$3B,$EE
  DEFB $3B,$F0,$3B,$F0,$3B,$F0,$03,$03
  DEFB $16,$06,$12,$15,$08,$03,$03,$03
  DEFB $03,$03,$03,$03,$03,$03,$03,$03
  DEFB $23,$1E,$23,$23,$03,$03,$23,$23
  DEFB $2D,$F0,$3B,$F0,$3B,$F0,$82,$28
  DEFB $01,$E0,$00,$07,$E0,$00,$00,$B0
  DEFB $00,$01,$E0,$00,$02,$18,$38,$0F
  DEFB $FC,$58,$1F,$FF,$E8,$1F,$FF,$E0
  DEFB $17,$FF,$E0,$17,$FF,$80,$2F,$FE
  DEFB $00,$2F,$FC,$00,$2F,$FC,$00,$5F
  DEFB $FC,$00,$5F,$FC,$00,$7F,$FC,$00
  DEFB $1D,$FC,$00,$1D,$FC,$00,$1D,$FC
  DEFB $00,$1D,$FC,$00,$1D,$FC,$00,$1D
  DEFB $FC,$00,$15,$FC,$00,$13,$F8,$00
  DEFB $12,$78,$00,$12,$10,$00,$12,$10
  DEFB $00,$12,$10,$00,$12,$10,$00,$12
  DEFB $10,$00,$12,$10,$00,$12,$10,$00
  DEFB $12,$10,$00,$12,$10,$00,$12,$10
  DEFB $00,$12,$10,$00,$12,$10,$00,$1E
  DEFB $30,$00,$0F,$E0,$00,$03,$C0,$00
  DEFB $1F,$F0,$FF,$0F,$F0,$FF,$1F,$E0
  DEFB $FF,$3F,$E0,$E3,$0F,$C0,$C1,$07
  DEFB $00,$C0,$03,$00,$C0,$03,$00,$E0
  DEFB $03,$00,$F0,$03,$00,$F8,$01,$00
  DEFB $FE,$01,$80,$FF,$01,$80,$FF,$00
  DEFB $80,$FF,$00,$80,$FF,$00,$80,$FF
  DEFB $01,$80,$FF,$03,$80,$FF,$03,$80
  DEFB $FF,$03,$80,$FF,$03,$80,$FF,$03
  DEFB $80,$FF,$03,$80,$FF,$03,$C0,$FF
  DEFB $03,$C0,$FF,$03,$E0,$FF,$03,$E0
  DEFB $FF,$03,$E0,$FF,$03,$E0,$FF,$03
  DEFB $E0,$FF,$03,$E0,$FF,$03,$E0,$FF
  DEFB $03,$E0,$FF,$03,$E0,$FF,$03,$E0
  DEFB $FF,$03,$E0,$FF,$03,$E0,$FF,$03
  DEFB $E0,$FF,$07,$F0,$FF,$0F,$F8,$FF
  DEFB $00,$00,$00,$03,$C0,$00,$0F,$C0
  DEFB $00,$02,$E0,$00,$07,$C0,$00,$18
  DEFB $70,$00,$3F,$F9,$80,$7F,$FF,$80
  DEFB $5F,$FF,$80,$5F,$FE,$00,$5F,$FE
  DEFB $00,$5F,$FC,$00,$5F,$F0,$00,$5F
  DEFB $F0,$00,$5F,$F0,$00,$5F,$F0,$00
  DEFB $7B,$F0,$00,$3B,$F0,$00,$3B,$F0
  DEFB $00,$3B,$F0,$00,$3B,$F0,$00,$3B
  DEFB $F0,$00,$1B,$F0,$00,$13,$F0,$00
  DEFB $12,$F0,$00,$3F,$90,$7F,$F8,$5F
  DEFB $FC,$5F,$FC,$5F,$FC,$5F,$EC,$5F
  DEFB $EC,$5F,$EC,$5F,$EE,$5F,$EE,$7B
  DEFB $EE,$3B,$EC,$3B,$E0,$3B,$F0,$3B
  DEFB $F0,$3B,$F0,$00,$00,$00,$00,$1E
  DEFB $00,$00,$3E,$00,$00,$17,$80,$00
  DEFB $05,$00,$00,$73,$40,$00,$12,$A0
  DEFB $00,$D8,$A0,$01,$AD,$60,$01,$D5
  DEFB $40,$01,$E5,$40,$01,$F8,$C0,$00
  DEFB $FE,$40,$01,$1F,$80,$01,$E7,$E0
  DEFB $01,$F9,$FC,$01,$FC,$6C,$01,$FD
  DEFB $9C,$01,$FD,$80,$03,$0F,$C0,$03
  DEFB $FF,$C0,$03,$FF,$C0,$03,$FD,$80
  DEFB $03,$F9,$00,$03,$F9,$00,$1D,$8A
  DEFB $3D,$96,$3A,$D4,$73,$54,$77,$4C
  DEFB $E3,$94,$F9,$DE,$FE,$5E,$3F,$9E
  DEFB $0D,$DA,$14,$DA,$19,$1C,$1F,$DE
  DEFB $1F,$DE,$1F,$DE,$1F,$CC,$1F,$C8
  DEFB $1F,$C8,$21,$28,$17,$C8,$D3,$2F
  DEFB $DA,$0B,$26,$D4,$5D,$DA,$06,$6C
  DEFB $A5,$4E,$A6,$21,$28,$17,$C8,$D3
  DEFB $2F,$DA,$07,$3C,$D4,$5D,$DA,$0A
  DEFB $80,$A5,$62,$A6,$21,$28,$16,$C6
  DEFB $D3,$2D,$DA,$09,$4A,$D4,$76,$A6
  DEFB $09,$A6,$A5,$88,$A6,$3F,$F8,$7F
  DEFB $FC,$5F,$FC,$5F,$DC,$5F,$98,$5F
  DEFB $B8,$5F,$B8,$5F,$B8,$5F,$B8,$5F
  DEFB $BC,$7B,$9C,$3B,$DC,$3B,$C0,$3B
  DEFB $F0,$3B,$F0,$3B,$F0,$0B,$F0,$13
  DEFB $F0,$10,$F0,$18,$70,$3F,$F8,$7F
  DEFB $F8,$5F,$F8,$5F,$E8,$5F,$C8,$5F
  DEFB $D8,$5F,$D8,$5F,$D8,$5F,$D8,$5F
  DEFB $D8,$7B,$D8,$3B,$E0,$3B,$F0,$3B
  DEFB $F0,$3B,$F0,$3B,$F0,$0B,$F0,$13
  DEFB $F0,$10,$F0,$07,$80,$07,$C0,$07
  DEFB $E0,$0F,$F0,$0F,$F0,$0F,$F0,$0F
  DEFB $F0,$0F,$F0,$00,$00,$00,$03,$C0
  DEFB $00,$0F,$C0,$00,$02,$E0,$00,$07
  DEFB $C0,$00,$18,$60,$00,$3F,$F0,$00
  DEFB $7F,$F8,$00,$5F,$FC,$00,$5F,$FC
  DEFB $00,$5F,$FC,$00,$5F,$EE,$00,$5F
  DEFB $EE,$00,$5F,$EE,$10,$5F,$EE,$60
  DEFB $5F,$EF,$A0,$7B,$F7,$E0,$3B,$F7
  DEFB $C0,$3B,$F3,$00,$3B,$F0,$00,$3B
  DEFB $F0,$00,$3B,$F0,$00,$0B,$F0,$00
  DEFB $13,$F0,$00,$10,$F0,$00,$18,$70
  DEFB $3F,$F8,$7F,$F8,$5F,$E8,$5F,$D8
  DEFB $5F,$D8,$5F,$D8,$5F,$D8,$5F,$D8
  DEFB $5F,$D8,$5F,$D8,$7B,$D8,$3B,$D8
  DEFB $3B,$D8,$3B,$D0,$3B,$D0,$3B,$E0
  DEFB $0B,$F0,$13,$90,$10,$10,$7E,$12
  DEFB $80,$7E,$CB,$C0,$1E,$EB,$C0,$03
  DEFB $6B,$C0,$03,$8B,$40,$03,$FB,$40
  DEFB $03,$FD,$80,$03,$BD,$C0,$03,$9D
  DEFB $C0,$03,$1D,$C0,$03,$1D,$80,$03
  DEFB $1D,$00,$00,$50,$0F,$34,$1D,$2A
  DEFB $3D,$8A,$3B,$D6,$3A,$D4,$3B,$54
  DEFB $3B,$4C,$38,$14,$3F,$EE,$3F,$EE
  DEFB $1F,$EE,$00,$0A,$1F,$DA,$1F,$DC
  DEFB $1C,$5E,$1F,$DE,$1F,$DE,$1F,$CC
  DEFB $1F,$C8,$08,$48,$82,$28,$00,$00
  DEFB $00,$00,$3C,$00,$00,$7C,$00,$00
  DEFB $2F,$00,$00,$0A,$00,$01,$E6,$80
  DEFB $03,$25,$40,$07,$B1,$40,$0F,$BA
  DEFB $C0,$1F,$DA,$80,$3D,$EA,$80,$71
  DEFB $E9,$80,$7E,$0A,$80,$7E,$F3,$C0
  DEFB $1E,$0B,$C0,$02,$EB,$C0,$00,$9B
  DEFB $40,$03,$7B,$40,$03,$FB,$80,$03
  DEFB $8B,$C0,$03,$FB,$C0,$03,$FB,$C0
  DEFB $03,$F9,$80,$03,$F9,$00,$01,$09
  DEFB $00,$01,$09,$00,$01,$09,$00,$01
  DEFB $09,$00,$01,$09,$00,$01,$09,$00
  DEFB $01,$09,$00,$01,$09,$00,$01,$09
  DEFB $00,$01,$09,$00,$01,$09,$00,$01
  DEFB $09,$00,$01,$09,$00,$01,$0F,$00
  DEFB $01,$FE,$00,$00,$78,$00,$FF,$C3
  DEFB $FF,$FF,$81,$FF,$FF,$00,$FF,$FF
  DEFB $01,$FE,$7F,$00,$FE,$3F,$00,$FC
  DEFB $1F,$00,$F8,$0F,$00,$F8,$07,$00
  DEFB $F8,$03,$00,$FC,$01,$00,$FC,$00
  DEFB $00,$FC,$00,$00,$FC,$00,$00,$F8
  DEFB $01,$00,$F8,$07,$00,$F8,$3F,$00
  DEFB $F8,$1F,$00,$F8,$1F,$00,$F8,$1F
  DEFB $00,$F8,$1F,$00,$F8,$1F,$00,$F8
  DEFB $1F,$00,$FC,$1F,$00,$FE,$3F,$00
  DEFB $FE,$3F,$00,$FE,$3F,$00,$FE,$3F
  DEFB $00,$FE,$3F,$00,$FE,$3F,$00,$FE
  DEFB $3F,$00,$FE,$3F,$00,$FE,$3F,$00
  DEFB $FE,$3F,$00,$FE,$3F,$00,$FE,$3F
  DEFB $00,$FE,$3F,$00,$FE,$3F,$00,$FE
  DEFB $3F,$00,$FF,$7F,$80,$FF,$39,$DA
  DEFB $3E,$5A,$1F,$8C,$07,$B6,$09,$B8
  DEFB $0E,$34,$0F,$C0,$0F,$C8,$0F,$C8
  DEFB $06,$B2,$C0,$0E,$DA,$80,$1E,$EA
  DEFB $80,$3D,$E9,$80,$39,$F2,$80,$3D
  DEFB $FB,$C0,$1E,$FB,$C0,$0F,$3B,$C0
  DEFB $06,$DB,$40,$02,$EB,$40,$01,$6B
  DEFB $80,$03,$9B,$C0,$03,$8B,$C0,$03
  DEFB $FB,$C0,$03,$F9,$80,$03,$F9,$00
  DEFB $03,$F9,$00,$3B,$DC,$38,$DE,$3B
  DEFB $DE,$3B,$DE,$3B,$CC,$03,$C8,$3B
  DEFB $C8,$38,$48,$00,$48,$FF,$FF,$3F
  DEFB $FC,$0F,$F8,$07,$F8,$0F,$F0,$07
  DEFB $F8,$03,$F0,$01,$F0,$00,$E0,$00
  DEFB $E0,$00,$C0,$00,$C0,$00,$C0,$00
  DEFB $C0,$00,$C0,$00,$C0,$00,$C0,$00
  DEFB $C0,$01,$C0,$01,$C0,$01,$C0,$01
  DEFB $C0,$01,$C0,$03,$E0,$03,$E0,$03
  DEFB $E0,$03,$E0,$03,$E0,$03,$E0,$03
  DEFB $E0,$03,$E0,$03,$E0,$03,$E0,$03
  DEFB $E0,$03,$E0,$03,$E0,$03,$E0,$03
  DEFB $E0,$03,$E0,$07,$F0,$0F,$F8,$3F
  DEFB $F0,$7F,$F8,$5F,$FC,$5F,$FC,$5F
  DEFB $EC,$5F,$DC,$5F,$DC,$5F,$DC,$5F
  DEFB $DC,$5F,$DC,$7B,$DD,$3B,$DE,$3B
  DEFB $DE,$3B,$EE,$3B,$E0,$3B,$F0,$0B
  DEFB $F0,$13,$F0,$83,$0F,$00,$00,$00
  DEFB $00,$00,$00,$00,$18,$00,$1C,$00
  DEFB $18,$00,$7E,$C1,$D8,$06,$76,$E3
  DEFB $D8,$3F,$66,$F7,$D8,$33,$66,$B6
  DEFB $D8,$33,$66,$BE,$D8,$36,$7D,$BC
  DEFB $C0,$3F,$39,$98,$C0,$19,$83,$98
  DEFB $18,$19,$80,$00,$18,$1B,$80,$00
  DEFB $00,$1F,$00,$00,$00,$00,$00,$00
  DEFB $00,$FF,$FF,$FF,$E7,$FF,$C7,$FF
  DEFB $DB,$FF,$B9,$7C,$D8,$9F,$7E,$BB
  DEFB $DB,$63,$6E,$D7,$DB,$FD,$66,$EF
  DEFB $DB,$CD,$66,$6D,$DB,$CD,$66,$7D
  DEFB $DB,$6D,$BE,$3D,$E3,$FD,$9C,$59
  DEFB $E3,$9B,$C1,$D9,$D8,$9B,$3D,$E6
  DEFB $DB,$DB,$FD,$FF,$E7,$FB,$FE,$FF
  DEFB $FF,$07,$FF,$FF,$FF,$83,$11,$00
  DEFB $00,$00,$00,$00,$00,$00,$1C,$00
  DEFB $1C,$00,$14,$00,$22,$C1,$D4,$07
  DEFB $41,$A2,$54,$79,$4D,$94,$54,$40
  DEFB $CD,$D5,$54,$5C,$CD,$C9,$54,$5C
  DEFB $CD,$A3,$5C,$41,$42,$A5,$40,$61
  DEFB $22,$95,$40,$2D,$BD,$99,$DC,$2C
  DEFB $80,$00,$14,$2E,$80,$00,$1C,$20
  DEFB $80,$00,$00,$3F,$00,$00,$00,$00
  DEFB $00,$00,$00,$FF,$FF,$FF,$C7,$FF
  DEFB $C7,$FF,$BB,$FF,$B9,$7C,$A8,$1F
  DEFB $45,$BB,$AB,$E1,$82,$55,$AA,$9E
  DEFB $B2,$29,$AA,$02,$B3,$AB,$AA,$3A
  DEFB $B3,$93,$AA,$3A,$B3,$C5,$BA,$82
  DEFB $42,$A5,$C2,$86,$44,$A9,$C2,$B5
  DEFB $BD,$99,$BB,$35,$41,$66,$A8,$75
  DEFB $FD,$FF,$BB,$05,$FD,$FF,$C7,$FD
  DEFB $FE,$FF,$FF,$03,$FF,$FF,$FF,$83
  DEFB $1A,$00,$00,$02,$00,$00,$44,$00
  DEFB $00,$00,$00,$28,$20,$04,$84,$80
  DEFB $00,$00,$08,$01,$00,$00,$00,$08
  DEFB $08,$44,$00,$00,$00,$00,$40,$00
  DEFB $10,$00,$00,$02,$02,$48,$00,$00
  DEFB $00,$00,$00,$00,$00,$22,$00,$00
  DEFB $20,$80,$00,$00,$04,$00,$00,$00
  DEFB $00,$20,$40,$00,$20,$02,$00,$00
  DEFB $01,$80,$00,$00,$00,$00,$00,$00
  DEFB $00,$40,$42,$0A,$40,$00,$00,$00
  DEFB $00,$00,$10,$81,$08,$10,$04,$12
  DEFB $00,$02,$40,$00,$00,$80,$00,$00
  DEFB $40,$12,$10,$00,$00,$00,$00,$90
  DEFB $00,$FF,$DD,$5F,$FF,$FF,$AA,$AB
  DEFB $FB,$DF,$DC,$D4,$F5,$2F,$2D,$69
  DEFB $FB,$DF,$D6,$AE,$EE,$DD,$EF,$57
  DEFB $D7,$AA,$FD,$EF,$E7,$DD,$FA,$BF
  DEFB $AB,$ED,$FD,$5F,$57,$D2,$FF,$BF
  DEFB $BF,$A9,$FF,$FF,$FB,$54,$FF,$FF
  DEFB $D5,$B9,$FF,$FF,$AB,$FA,$FD,$FF
  DEFB $DB,$B5,$FA,$FF,$75,$5A,$FD,$FF
  DEFB $BB,$BD,$FF,$FF,$7F,$FC,$BD,$AF
  DEFB $FD,$FA,$5A,$57,$FA,$FD,$B5,$2E
  DEFB $ED,$F7,$4B,$B5,$D6,$AB,$A5,$4A
  DEFB $EF,$56,$DA,$B7,$FD,$B5,$F5,$FF
  DEFB $FA,$4A,$EB,$F6,$FD,$B7,$77,$E9
  DEFB $FF,$80,$0C,$00,$10,$28,$10,$10
  DEFB $10,$38,$5C,$5C,$7C,$38,$00,$F7
  DEFB $EB,$D5,$EB,$EB,$EB,$DD,$BA,$BA
  DEFB $BE,$DD,$E3,$81,$27,$00,$00,$03
  DEFB $00,$07,$80,$0A,$C0,$0E,$C0,$15
  DEFB $80,$2A,$80,$25,$80,$55,$60,$2B
  DEFB $70,$56,$F0,$4D,$C0,$6B,$D0,$3B
  DEFB $D0,$0F,$D0,$19,$D0,$18,$68,$0C
  DEFB $08,$04,$08,$04,$08,$04,$04,$07
  DEFB $04,$07,$CC,$07,$70,$03,$78,$03
  DEFB $B8,$03,$B8,$03,$98,$01,$98,$01
  DEFB $98,$03,$38,$07,$30,$06,$30,$06
  DEFB $30,$02,$30,$04,$10,$04,$10,$0E
  DEFB $38,$07,$3C,$3F,$FF,$DF,$FE,$EF
  DEFB $FD,$57,$FB,$77,$FB,$AB,$FD,$55
  DEFB $FD,$A5,$F9,$AA,$F6,$D5,$EE,$6A
  DEFB $EF,$B2,$F3,$D6,$EB,$DD,$EB,$F3
  DEFB $EB,$9B,$EB,$1B,$D6,$37,$D0,$2F
  DEFB $D0,$2F,$D0,$2F,$A0,$EF,$A0,$EF
  DEFB $B3,$EF,$CE,$DF,$DE,$DF,$DD,$DF
  DEFB $DD,$DF,$D9,$BF,$D9,$BF,$D9,$DF
  DEFB $DC,$EF,$EC,$6F,$ED,$6F,$ED,$5F
  DEFB $ED,$AF,$EB,$AF,$EB,$77,$DD,$EF
  DEFB $B4,$81,$27,$00,$00,$01,$80,$02
  DEFB $C0,$06,$A0,$05,$60,$0D,$40,$0A
  DEFB $C0,$1B,$40,$35,$B0,$35,$B8,$2B
  DEFB $78,$56,$E0,$55,$E8,$7D,$E8,$27
  DEFB $E8,$0C,$E8,$0C,$34,$0C,$14,$04
  DEFB $14,$04,$0A,$04,$0A,$07,$8E,$07
  DEFB $E0,$03,$F8,$01,$B8,$01,$B8,$01
  DEFB $B8,$00,$D8,$00,$D8,$01,$D8,$01
  DEFB $F0,$01,$F0,$00,$F0,$00,$B0,$01
  DEFB $90,$01,$90,$03,$10,$03,$38,$01
  DEFB $BC,$7F,$FE,$BF,$FD,$5F,$FB,$6F
  DEFB $F5,$AF,$F6,$B7,$FA,$57,$FB,$DB
  DEFB $F2,$AD,$ED,$AD,$DD,$D5,$DE,$6A
  DEFB $E7,$AA,$D7,$BE,$D7,$E5,$D7,$33
  DEFB $D7,$37,$AC,$37,$A8,$2F,$A8,$2F
  DEFB $50,$2F,$50,$EF,$71,$EF,$87,$DF
  DEFB $DF,$BF,$DD,$BF,$DD,$BF,$DD,$7F
  DEFB $DB,$7F,$DB,$BF,$DB,$BF,$EF,$BF
  DEFB $EF,$7F,$EF,$7F,$ED,$BF,$E9,$BF
  DEFB $E9,$DF,$EA,$DF,$DC,$BF,$B5,$81
  DEFB $27,$00,$00,$03,$00,$05,$80,$0D
  DEFB $C0,$0B,$40,$1A,$80,$2A,$80,$25
  DEFB $80,$55,$60,$53,$70,$2A,$F0,$55
  DEFB $C0,$6B,$D0,$3B,$D0,$0F,$D0,$19
  DEFB $D0,$18,$68,$18,$28,$18,$28,$08
  DEFB $14,$0C,$1C,$07,$10,$07,$E0,$03
  DEFB $70,$03,$70,$01,$70,$01,$70,$00
  DEFB $B0,$00,$B0,$00,$B0,$01,$E0,$01
  DEFB $E0,$01,$E0,$01,$A0,$00,$A0,$00
  DEFB $C0,$01,$C0,$01,$C0,$00,$60,$3F
  DEFB $FF,$DF,$FE,$AF,$FD,$B7,$FB,$D7
  DEFB $FA,$5B,$FD,$55,$FD,$A5,$F9,$AA
  DEFB $F6,$CA,$EE,$55,$EF,$AA,$F3,$D6
  DEFB $EB,$DD,$EB,$F3,$EB,$9B,$EB,$1B
  DEFB $D6,$1B,$D4,$1B,$D4,$17,$A8,$37
  DEFB $B8,$EF,$C8,$EF,$F7,$DF,$EE,$DF
  DEFB $EE,$BF,$EE,$BF,$EE,$7F,$ED,$7F
  DEFB $ED,$7F,$ED,$BF,$F7,$BF,$F7,$BF
  DEFB $F7,$BF,$F5,$7F,$F5,$7F,$FB,$BF
  DEFB $FB,$BF,$FB,$7F,$F6,$41,$26,$B4
  DEFB $A3,$00,$00,$03,$C0,$07,$E0,$0B
  DEFB $20,$0A,$E0,$15,$40,$35,$C0,$2C
  DEFB $90,$5A,$30,$4C,$78,$5B,$F8,$77
  DEFB $C0,$0D,$D0,$01,$30,$0D,$F8,$0D
  DEFB $C4,$08,$04,$08,$02,$04,$02,$03
  DEFB $1C,$01,$7C,$02,$DC,$01,$DC,$03
  DEFB $D8,$03,$B8,$03,$B8,$03,$B0,$01
  DEFB $B0,$03,$30,$07,$60,$07,$60,$06
  DEFB $60,$02,$40,$02,$40,$06,$40,$06
  DEFB $C0,$02,$60,$00,$20,$81,$27,$00
  DEFB $00,$03,$C0,$07,$E0,$0F,$20,$0E
  DEFB $E0,$15,$40,$3D,$C0,$2E,$90,$5A
  DEFB $30,$4C,$78,$3B,$F8,$67,$C0,$0D
  DEFB $D0,$01,$30,$0D,$F0,$0D,$D0,$0A
  DEFB $08,$0A,$08,$0A,$04,$04,$04,$04
  DEFB $1C,$04,$7C,$02,$DC,$06,$D8,$01
  DEFB $D8,$01,$D8,$01,$D0,$00,$D0,$01
  DEFB $D0,$03,$A0,$03,$A0,$03,$60,$03
  DEFB $40,$02,$C0,$02,$40,$06,$40,$06
  DEFB $40,$02,$C0,$00,$60,$3F,$FC,$DF
  DEFB $FB,$EF,$F7,$F7,$F4,$77,$F7,$AB
  DEFB $FA,$BD,$F3,$75,$E9,$5A,$EC,$32
  DEFB $DE,$DD,$DF,$E6,$E3,$B1,$EB,$8F
  DEFB $EC,$B7,$EF,$B7,$EB,$57,$D0,$57
  DEFB $D0,$57,$A0,$2F,$A0,$2F,$B8,$2F
  DEFB $BE,$5F,$BB,$6F,$DB,$9F,$DB,$BF
  DEFB $DB,$BF,$EB,$7F,$EB,$BF,$EB,$DF
  DEFB $F5,$DF,$F5,$DF,$F6,$DF,$FA,$5F
  DEFB $FB,$5F,$FA,$6F,$FA,$6F,$FA,$5F
  DEFB $FB,$BF,$F6,$81,$27,$00,$00,$03
  DEFB $C0,$07,$E0,$0F,$20,$0A,$E0,$1D
  DEFB $40,$35,$C0,$2C,$90,$6C,$30,$5A
  DEFB $78,$63,$F8,$47,$C0,$0D,$D0,$01
  DEFB $30,$19,$F0,$19,$C8,$12,$08,$1A
  DEFB $06,$0A,$06,$0A,$04,$0A,$1C,$0E
  DEFB $6C,$07,$EC,$09,$E8,$01,$E8,$01
  DEFB $E8,$01,$D0,$01,$D0,$01,$D0,$00
  DEFB $D0,$01,$A0,$03,$A0,$03,$C0,$03
  DEFB $00,$01,$00,$01,$80,$03,$C0,$03
  DEFB $00,$01,$00,$3F,$FC,$DF,$FB,$EF
  DEFB $F7,$F7,$F4,$57,$F7,$BB,$FA,$AD
  DEFB $F3,$35,$E9,$36,$EC,$5A,$DE,$C6
  DEFB $DF,$EA,$E3,$B5,$EB,$85,$EC,$9B
  DEFB $EF,$9B,$D3,$4B,$90,$5B,$60,$57
  DEFB $60,$57,$A0,$57,$B8,$77,$B6,$EF
  DEFB $B7,$97,$D7,$AF,$D7,$BF,$D7,$BF
  DEFB $EB,$BF,$EB,$BF,$EB,$7F,$EB,$BF
  DEFB $F5,$DF,$F5,$DF,$FB,$DF,$FC,$BF
  DEFB $FE,$BF,$FD,$DF,$FB,$DF,$FC,$BF
  DEFB $FE,$00,$00,$00,$00,$00,$00,$00

; Original-tape game entry
;
; Reference snapshot stops here after the tape loader has unpacked the game.
GameEntry:
  JP InitialiseGame

; Unidentified data
  DEFB $82,$03,$04,$05,$86,$07,$08,$09
  DEFB $9C,$1D,$1E,$1E,$1E,$1D,$1C,$9C
  DEFB $1D,$1E,$1E,$1E,$1D,$1C,$1B,$93
  DEFB $14,$15,$16,$18,$18,$18,$19,$1A
  DEFB $1B,$93,$14,$0C,$0D,$0D,$0C,$1A
  DEFB $1A,$1B,$8E,$0F,$10,$17,$11,$11
  DEFB $11,$17,$10,$0F,$0E,$0E,$1B,$1B
  DEFB $D9,$5A,$5B,$5C,$DD,$5E,$5F,$60
  DEFB $F2,$73,$74,$74,$74,$73,$72,$F2
  DEFB $73,$74,$74,$74,$73,$72,$6E,$E8
  DEFB $6F,$70,$71,$71,$67,$65,$68,$E4
  DEFB $65,$66,$66,$66,$67,$12,$68,$6E
  DEFB $E9,$6A,$6B,$6C,$6C,$6C,$6C,$6B
  DEFB $6A,$6D,$6D,$6E,$6E,$80,$A9,$A8
  DEFB $F8,$E1,$F5,$FD,$F7,$CC,$D0

; Visit active object records
;
; Walks from 8140 in 16- or 32-byte increments according to flag bit 3;
; individual behaviours are not all named.
UpdateObjects:
  LD A,$CD
; This entry point is used by the routine at E6BB.
UpdateObjects_0:
  LD ($E096),A
  LD HL,$8140
UpdateObjects_1:
  LD A,(HL)
  OR A
  RET Z
  BIT 3,A
  JR Z,UpdateObjects_2
  PUSH HL
  INC L
  LD A,(HL)
  LD HL,$E071
  LD BC,$0009
  CPIR
  POP HL
  PUSH HL
  CALL $E0A5
  POP HL
UpdateObjects_2:
  BIT 3,(HL)
  LD DE,$0010
  ADD HL,DE
  JR Z,UpdateObjects_1
  ADD HL,DE
  JR UpdateObjects_1

; Code block (provisional classification)
;
; Used by the routine at UpdateObjects.
  PUSH HL
  POP IX
  LD A,(IX+$01)
  OR A
  RET Z
  CALL $F76C
  LD DE,$0017
  EX DE,HL
  ADD HL,DE
  LD A,(HL)
  CP $15
  JR C,$E0F3
  JR NZ,$E0DF
  CALL $E251
  SUB $15
  RET NZ
  LD (IX+$17),A
  LD C,$08
  LD HL,$5AFF
  LD A,(HL)
  XOR C
  LD (HL),A
  DEC HL
  BIT 3,H
  JR NZ,$E0CA
  RRCA
  RRCA
  RRCA
  OUT ($FE),A
  LD HL,$E13A
  LD A,(HL)
  XOR $04
  LD (HL),A
  RET
  CALL $E251
  RET Z
  LD (IX+$17),$00
  CP $16
  LD C,$10
  JR NZ,$E0C7
  LD (IX+$18),$11
  JR $E0D7
  OR A
  JR Z,$E13A
  SET 0,(IX+$00)
  DEC A
  JP Z,$E220
  CP $03
  JP C,$E193
  JP Z,$7084
  CP $06
  JP C,$7134
  PUSH HL
  LD HL,$F784
  CALL $E26D
  POP HL
  RET Z
  SUB $0D
  RET NC
  DEC L
  LD B,(HL)
  DEC L
  LD C,(HL)
  LD A,(BC)
  BIT 7,A
  JR NZ,$E193
; This entry point is used by the routine at E220.
  INC BC
  LD (HL),C
  INC L
  LD (HL),B
; This entry point is used by the routine at E1AE.
  LD HL,$001C
  ADD HL,DE
  ADD A,(HL)
  LD B,A
  LD A,(DE)
  RLCA
  RLCA
  RLCA
  EX DE,HL
  RES 1,(HL)
  JR C,$E135
  SET 1,(HL)
  SET 0,(HL)
  INC L
  LD (HL),B
  RET
  CALL $E251
  RET Z
  SET 0,(IX+$00)
  LD HL,$0017
  ADD HL,DE
  LD (HL),A
  CP $15
  JP Z,$E0C5
  CP $16
  LD C,$10
  JP Z,$E0C7
  DEC A
  JP Z,$E1F5
  CP $03
  JR C,$E1AE
  JP Z,$70E4
  CP $06
  JP Z,$F76F
  JP C,$70E4
  SUB $05
  LD HL,$F774
  PUSH AF
  CALL $E26D
  POP BC
  RET Z
  SUB $0D
  RET NC
; This entry point is used by the routine at E1D6.
  LD A,(DE)
  RLCA
  RLCA
  RLCA
  INC A
  AND $02
  LD A,B
  JR NZ,$E180
  ADD A,$07
  CALL $E260
  LD B,H
  LD C,L
  LD A,(BC)
  AND $7F
  LD HL,$0015
  ADD HL,DE
  JR $E120

; Unidentified data
  DEFB $68,$71,$2D,$3C,$77

; Code block (provisional classification)
;
; Used by the routines at E0A5 and E1D6.
  LD HL,$0017
  ADD HL,DE
  LD (HL),$00
  LD HL,$001C
  ADD HL,DE
  LD A,(DE)
  RLCA
  RLCA
  RLCA
  INC A
  AND $02
  LD A,$01
  JR NZ,$E1AA
  LD A,$58
  ADD A,(HL)
  INC E
  LD (DE),A
  RET

; Code block (provisional classification)
;
; Used by the routine at E0A5.
  LD C,A
  LD A,$24
  RLCA
  LD ($E1B0),A
  RET C
  LD A,(DE)
  RLCA
  RLCA
  RLCA
  RLCA
  AND $06
  DEC C
  ADD A,C
  LD HL,$CED6
  CALL $9CDF
  LD A,(HL)
  AND $C0
  RRCA
  LD C,A
  LD A,(DE)
  AND $9F
  OR C
  LD (DE),A
  LD A,(HL)
  AND $3F
  JP $E124

; Unidentified data
  DEFB $00

; Code block (provisional classification)
;
; Used by the routine at E220.
  INC L
  INC L
  INC L
  PUSH HL
  OR A
  LD HL,PlayerRecord
  SBC HL,DE
  POP HL
  CALL Z,$F772
  LD A,(HL)
  CP $02
  JR NC,$E193
  CALL $E252
  JR Z,$E193
  DEC A
  JR NZ,$E193
  INC A
  LD (IX+$17),A
; This entry point is used by the routine at E0A5.
  XOR A
  LD ($E1FC),A
  EX DE,HL
  PUSH HL
  LD A,$00
  LD B,(HL)
  PUSH BC
  XOR B
  LD (HL),A
  CALL $E2ED
  CALL NZ,$E4A0
  POP BC
  LD A,B
  POP DE
  LD (DE),A
  JR Z,$E193
  LD HL,$001E
  ADD HL,DE
  LD A,(HL)
  XOR $01
  LD (HL),A
  RRCA
  LD B,$00
  JP C,$E174
  LD B,$01
  JP $E174

; Code block (provisional classification)
;
; Used by the routine at E0A5.
  XOR A
  LD ($E1FC),A
  PUSH IX
  POP HL
  LD BC,$0016
  ADD HL,BC
  LD B,(HL)
  DEC L
  LD C,(HL)
  LD A,(BC)
  BIT 7,A
  JR NZ,$E1D6
  CALL $E120
  DEC L
  PUSH HL
  LD A,($E1FC)
  LD B,(HL)
  PUSH BC
  XOR B
  LD (HL),A
  CALL $E2ED
  CALL NZ,$E4A0
  POP BC
  POP IX
  LD (IX+$00),B
  RET Z
  RES 2,(IX+$1E)
  RET

; Code block (provisional classification)
;
; Used by the routine at E0A5.
  INC L
; This entry point is used by the routine at E1D6.
  INC L
  LD C,(HL)
  XOR A
  LD (HL),A
  DEC L
  OR (HL)
  LD (HL),C
  RET NZ
  INC L
  INC L
  OR (HL)
  LD (HL),$00
  RET

; Code block (provisional classification)
;
; Used by the routine at E0A5.
  LD HL,$E002
  LD B,A
  INC B
  INC HL
  BIT 7,(HL)
  JR Z,$E265
  DJNZ $E265
  RET

; Code block (provisional classification)
;
; Used by the routine at E0A5.
  ADD A,A
  CALL $9CDF
  LD A,(HL)
  INC HL
  LD H,(HL)
  LD L,A
  PUSH DE
  PUSH DE
  CALL $006F
  POP IX
  POP DE
  LD A,(IX+$17)
  OR A
  RET

; Code block (provisional classification)
;
; Used by the routine at E3DE.
  SRL A
  ADC A,$00
; This entry point is used by the routine at E3DE.
  DEC IYl
  JP Z,$E49B
  DEC A
  DEC A
  LD IYl,$01
  LD A,(HL)
  CPL
  LD B,A
  LD A,$01
  JR $E308

; Code block (provisional classification)
;
; Used by the routine at E2ED.
  EXX
  POP HL
  POP BC
  POP DE
  PUSH DE
  PUSH BC
  PUSH HL
  INC E
  LD A,(DE)
  DEC E
  CP $A1
  JR NC,$E2B7
  LD HL,$E071
  LD BC,$0005
  LD A,IXl
  CPIR
  JR NZ,$E2B7
  LD HL,$0018
  ADD HL,DE
  LD (HL),$11
  LD A,IXh
  EXX
  OR A
  JR Z,$E2C6
; This entry point is used by the routine at E2ED.
  POP BC
  POP HL
  ADD HL,BC
  EX DE,HL
  POP HL
  POP BC
  POP AF
  JR $E330
  CALL $E417
  POP BC
  POP HL
  PUSH IX
  PUSH HL
  POP IX
  BIT 3,(IX+$1E)
  RES 3,(IX+$1E)
  JR Z,$E2DB
  XOR A
  OR $80
  POP IX
  LD IXh,A
  LD ($E462),HL
  JR $E2BF

; Code block (provisional classification)
;
; Used by the routine at E2ED.
  LD HL,$0020
  ADD HL,DE
  EX DE,HL
  JR $E331

; Code block (provisional classification)
;
; Used by the routines at E1D6, E220 and F9F9.
  LD ($E49D),SP
  LD IYl,$00
  LD A,(HL)
  AND $40
  RLCA
  RLCA
  LD IYh,A
; This entry point is used by the routine at E454.
  LD DE,$001F
  LD ($E4A1),HL
  EX DE,HL
  ADD HL,DE
  EX DE,HL
  LD A,(DE)
  LD B,(HL)
  BIT 5,B
; This entry point is used by the routine at E282.
  LD IXh,$00
  EXX
  LD E,$D2
  JR NZ,$E314
  NEG
  LD E,$DA
  LD D,A
  LD A,E
  LD ($E359),A
  LD A,D
  EXX
  BIT 6,B
  LD BC,$0004
  LD DE,$0001
  JR Z,$E329
  LD C,$02
  LD E,$03
  LD ($E36F),DE
  LD DE,$8140
; This entry point is used by the routine at E297.
  EX AF,AF'
; This entry point is used by the routine at E2E6.
  LD A,(DE)
  OR A
  JP Z,$E454
  SBC HL,DE
  ADD HL,DE
  JR Z,$E2E6
  PUSH AF
  INC E
  LD A,(DE)
  DEC E
  LD IXl,A
  POP AF
  EX AF,AF'
  PUSH AF
  PUSH BC
  PUSH HL
  PUSH DE
  ADD HL,BC
  ADD A,(HL)
  EX DE,HL
  ADD HL,BC
  EX AF,AF'
  LD I,A
  LD C,$10
  AND $08
  JR Z,$E356
  LD C,$20
  PUSH BC
  LD A,(DE)
  CP (HL)
  JP C,$E2BD
  JP Z,$E2BD
  EX AF,AF'
  SUB (HL)
  JR NC,$E365
  NEG
  LD C,A
  INC E
  INC L
  LD A,(DE)
  ADD A,(HL)
  SUB C
  JP C,$E2BD
  LD BC,$0000
  ADD HL,BC
  EX DE,HL
  ADD HL,BC
  CALL $E48B
  JP NC,$E2BD
  LD A,C
  XOR $02
  LD C,A
  SCF
  SBC HL,BC
  EX DE,HL
  SCF
  SBC HL,BC
  LD A,(DE)
  SUB (HL)
  JR NC,$E38D
  NEG
  LD B,$02
  INC E
  INC L
  LD C,A
  LD A,(DE)
  ADD A,(HL)
  SUB C
  JP C,$E2BD
  EX AF,AF'
  LD A,IXl
  CP $A0
  JR NC,$E3A4
  POP AF
  EX (SP),HL
  LD ($F7AC),HL
  EX (SP),HL
  PUSH AF
  LD A,I
  BIT 4,A
  JP NZ,$E297
  CALL $E417
  JR NZ,$E3BB
  POP AF
  POP AF
  POP IX
  SET 7,(IX+$14)
  JP $E49B
  LD B,A
  LD A,IXh
  OR A
  JP P,$E3C3
  XOR A
  LD IXh,B
  JP Z,$E2BD
  XOR B
  JR NZ,$E3CE
  LD A,B
  JR $E3D9
  CP $03
  JR Z,$E3D7
  CP $07
  JP NZ,$E49B
  SRL A
  POP HL
  LD SP,($E49D)

; Code block (provisional classification)
;
; Used by the routine at E454.
  DEC IYl
  JP Z,$E49B
  DEC IYl
  JP Z,$E282
  RRCA
  JP NC,$E286
  RRCA
  BIT 6,(HL)
  JR NZ,$E3F2
  CCF
  BIT 5,(HL)
  JR NZ,$E3F7
  CCF
  LD A,$03
  JR C,$E3FD
  LD A,$02
  PUSH HL
  POP IX
  LD C,$01
  BIT 2,(IX+$1E)
  JR Z,$E40A
  XOR A
  RET
  SET 2,(IX+$1E)
  LD (IX+$18),A
  LD (IX+$19),$01
  XOR A
  RET

; Code block (provisional classification)
;
; Used by the routines at E297 and E2ED.
  XOR A
  NOP
  LD A,IXl
  SUB $E2
  CP $07
  JR C,$E432
  EX AF,AF'
  LD C,A
  LD A,(DE)
  ADD A,A
  SUB C
  RET Z
  JR NC,$E42B
  XOR A
  RET
  CP $04
  CCF
  LD A,B
  ADC A,$01
  RET
  XOR IYh
  EXX
  LD HL,$E44A
  RRCA
  JR NC,$E43E
  LD HL,$E44F
  EXX
  CALL $E421
  EXX
  CALL $9CDF
  LD A,(HL)
  EXX
  OR A
  RET

; Unidentified data
  DEFB $01,$02,$02,$01,$00,$03,$03,$00
  DEFB $04,$04

; Code block (provisional classification)
;
; Used by the routine at E2ED.
  LD A,IXh
  OR A
  JR Z,$E484
  JP P,$E3DE
  LD B,(HL)
  EX DE,HL
  LD IYl,$02
  LD HL,$0000
  CP $80
  JR Z,$E477
  RRCA
  JR C,$E477
  DEC IYl
  CP $41
  RES 5,B
  JR Z,$E475
  SET 5,B
  XOR B
  LD B,A
  LD A,B
  AND $60
  INC A
  LD B,A
  LD A,(HL)
  AND $9F
  OR B
  LD (HL),A
  JP $E2FB
  ADD HL,BC
  EX AF,AF'
  ADD A,(HL)
  LD (HL),A
  SBC HL,BC
  RET

; Code block (provisional classification)
;
; Used by the routines at E2ED and FACC.
  LD A,(DE)
  SUB (HL)
  JR NC,$E497
  NEG
  EX DE,HL
  INC L
  SUB (HL)
  DEC L
  EX DE,HL
  RET
  INC L
  SUB (HL)
  DEC L
  RET

; Code block (provisional classification)
;
; Used by the routines at E282, E2ED and E3DE.
  XOR A
  LD SP,$0000
  RET

; Code block (provisional classification)
;
; Used by the routines at E1D6, E220 and F9F9.
  LD HL,$0000
  SET 0,(HL)
; This entry point is used by the routines at F941 and FE03.
  LD A,($F1B5)
  OR $20
  LD E,A
  PUSH HL
  POP IX
  LD D,$05
  LD B,$02
  LD A,($6B9A)
  INC HL
  INC HL
  LD C,(HL)
  INC HL
  SUB (HL)
  SUB $03
  CP C
  JR C,$E4DC
  RRC E
  DEC D
  DEC D
  DEC D
  LD A,$43
  ADD A,(HL)
  INC C
  CP C
  JR NC,$E4DA
  LD A,E
  RLCA
  RLCA
  RLCA
  AND $8F
  LD E,A
  LD D,$0B
  LD A,($6BAE)
  DJNZ $E4B6
  RET
  RES 7,E
  DEC HL
  BIT 1,(IX+$1E)
  JR NZ,$E4E9
  LD (HL),A
  SET 3,(IX+$1E)
  RET
  PUSH HL
  LD B,A
  LD C,E
  PUSH BC
  BIT 2,E
  LD C,$00
  LD A,$F9
  LD B,$FF
  JR Z,$E526
  EX DE,HL
  LD A,H
  LD HL,$8430
  CALL $9CDF
  LD L,(HL)
  LD A,E
  XOR $06
  LD E,A
  LD A,(DE)
  SUB $30
  RRCA
  RRCA
  RRCA
  RRCA
  AND $0F
  LD B,A
  LD C,A
  LD A,$80
  RLCA
  DJNZ $E511
  AND L
  EX AF,AF'
  LD B,C
  LD A,$FF
  SRL L
  JR C,$E51E
  INC A
  DJNZ $E519
  LD B,A
  EX AF,AF'
  LD C,$0C
  LD A,$04
  POP DE
  POP HL
  JR Z,$E52D
  LD (HL),D
  XOR A
  RET
  EX AF,AF'
  LD A,D
  SUB (HL)
  JR NC,$E534
  NEG
  CP C
  RET C
  LD A,(IX+$1E)
  XOR E
  AND $0F
  XOR E
  LD (IX+$1E),A
  LD A,L
  AND $F0
  SUB $AB
  JR NC,$E548
  DEC H
  LD L,A
  EX AF,AF'
  LD (HL),A
  INC L
  LD (HL),B
  RET

; Self-modifying pseudo-random generator
;
; seed = 21*(seed+1) modulo 256; returns seed high nibble. Seed is the operand
; at E54F.
NextRandomNibble:
  LD C,$77
  INC C
  LD A,C
  ADD A,A
  ADD A,A
  ADD A,C
  ADD A,A
  ADD A,A
  ADD A,C
  LD ($E54F),A
  RLCA
  RLCA
  RLCA
  RLCA
  AND $0F
  RET

; Initialise game and room
;
; Disables interrupts, sets SP=940C and seeds the generator from R. Enters
; title/options then room setup.
InitialiseGame:
  DI
  LD SP,$940C
  LD A,R
  LD ($E54F),A
  CALL TitleAndOptions
  CALL InitialiseRoomState
  CALL $F760
; This entry point is used by the routine at GameLoop.
InitialiseGame_0:
  CALL LoadRoom
  CALL $F763
  CALL $E5F2
  CALL $E6BB
  LD A,$01
  LD ($F010),A
  LD ($71B6),A
  CALL ProjectObjects
  XOR A
  LD ($F010),A
  CALL $71B5
  CALL $7060
  CALL $6EDA
  CALL $F766

; Main gameplay loop
;
; Polls input, updates projection, redraws, updates actors, delays and checks
; transitions. Not every call is fully decoded.
GameLoop:
  CALL PollControls
  CALL ProjectObjects
  CALL RedrawChangedObjects
  CALL PollControls
  CALL $F7B4
  CALL UpdateObjects
  CALL PollControls
  CALL $72F5
  CALL $E77F
  CALL PollControls
  CALL $71B5
  CALL PollControls
  CALL FrameDelay
  CALL $E691
  CALL CheckRoomTransition
  JR NC,GameLoop
  CALL $E764
  CALL $6FCB
  CALL $F769
  JR InitialiseGame_0

; CPU delay adjusted by workload
;
; Subtracts F262 from a mutable target operand at E5DA/E5DB; clamps underflow
; to zero, then busy-waits.
FrameDelay:
  LD DE,($F262)
  LD HL,$0320
  OR A
  SBC HL,DE
  JR NC,FrameDelay_0
  LD HL,$0000
FrameDelay_0:
  INC HL
FrameDelay_1:
  LD B,$13
FrameDelay_2:
  DJNZ FrameDelay_2
  DEC HL
  LD A,H
  OR L
  JR NZ,FrameDelay_1
  LD ($F262),HL
  RET

; Code block (provisional classification)
;
; Used by the routine at InitialiseGame.
  LD IX,$81C0
; This entry point is used by the routine at E6E0.
  PUSH IX
  POP HL
  LD BC,$0042
  ADD HL,BC
  LD A,(IX+$5E)
  AND $F0
  RET Z
  LD C,A
  XOR (IX+$5E)
  LD (IX+$5E),A
  LD A,C
  AND $30
  LD A,($6B9A)
  LD D,$05
  JR NZ,$E61B
  INC L
  INC L
  LD A,($6BAE)
  LD D,$0B
  LD B,A
  LD A,C
  AND $A0
  LD A,(IX-$6B)
  JR Z,$E62B
  LD B,$40
  NEG
  DEC D
  DEC D
  DEC D
  ADD A,B
  LD (HL),A
  LD B,(IX-$6A)
  INC B
  RET Z
  LD A,L
  XOR $06
  LD L,A
  EX DE,HL
  LD A,H
  LD HL,$8430
  CALL $9CDF
  LD A,(DE)
  AND $0F
  LD C,A
  LD A,$30
  LD H,(HL)
  ADD A,$10
  SRL H
  JR C,$E645
  DJNZ $E645
  OR C
  LD (DE),A
  RET

; Apply player room transition
;
; Reads high four bits of 821E. Adds +16, -16, +1 or -1 to room ID, then
; applies A01C remaps.
CheckRoomTransition:
  LD IX,$81C0
  LD A,($E6C9)
  DEC A
  JR Z,CheckRoomTransition_0
  LD ($E6C9),A
; This entry point is used by the routine at E691.
CheckRoomTransition_0:
  LD A,(IX+$5E)
  LD B,$10
  RLCA
  JR C,CheckRoomTransition_1
  LD B,$F0
  RLCA
  JR C,CheckRoomTransition_1
  LD B,$01
  RLCA
  JR C,CheckRoomTransition_1
  LD B,$FF
  RLCA
  RET NC
CheckRoomTransition_1:
  LD A,(IX-$6C)
  LD D,A
  ADD A,B
  LD E,A
  LD HL,$A01B
CheckRoomTransition_2:
  INC HL
  LD A,(HL)
  OR A
  JR Z,CheckRoomTransition_4
  INC HL
  CP D
  JR NZ,CheckRoomTransition_3
  LD A,(HL)
  CP E
CheckRoomTransition_3:
  INC HL
  JR NZ,CheckRoomTransition_2
  LD E,(HL)
CheckRoomTransition_4:
  LD A,E
  LD (IX-$6C),A
  SCF
  RET

; Code block (provisional classification)
;
; Used by the routine at GameLoop.
  LD IX,$8180
  CALL $E69C
  LD IX,$81A0
  LD A,(IX+$41)
  OR A
  RET Z
  CALL CheckRoomTransition_0
  RET NC
; This entry point is used by the routine at E764.
  LD A,(IX+$41)
  LD (IX-$65),A
  XOR A
  LD (IX+$41),A
  LD (IX+$46),$1E
  LD (IX+$47),A
  SET 0,(IX+$40)
  RET

; Code block (provisional classification)
;
; Used by the routine at InitialiseGame.
  CALL $E6E0
  LD HL,$8201
  LD A,(HL)
  PUSH AF
  LD (HL),$00
  PUSH HL
  LD A,$29
  SUB $00
  LD B,A
  LD A,$28
  LD ($E6C9),A
  PUSH BC
  LD A,$C4
  CALL UpdateObjects_0
  POP BC
  DJNZ $E6D0
  POP IX
  POP AF
  LD (IX+$00),A
  RET

; Code block (provisional classification)
;
; Used by the routine at E6BB.
  LD IX,$81A0
  LD HL,$9392
  CALL $E6F1
  LD IX,$8180
  LD HL,$9352
  LD A,(CurrentRoomId)
  CP (IX-$6C)
  RET NZ
  PUSH HL
  CALL $E5F6
  POP HL
  LD A,(IX-$65)
  LD (IX+$41),A
  LD (IX+$46),$20
  LD (IX+$47),$24
  RES 1,(IX+$5E)
  LD A,$01
  LD (IX+$58),A
  LD (IX+$59),A
  LD (IX+$5A),A
  LD (IX+$5B),A
  LD (IX+$54),$40
  LD A,(CurrentRoomId)
  LD D,A
  SRL A
  SRL A
  CALL $9CDF
  LD A,D
  AND $03
  ADD A,$03
  LD B,A
  LD A,(HL)
  RLCA
  RLCA
  DJNZ $E733
  AND $30
  LD D,A
  ADD A,D
  ADD A,D
  LD HL,$8222
  CALL $9CDF
  LD B,(HL)
  INC L
  INC L
  LD C,(HL)
  LD A,($F1B5)
  CP $0F
  JR Z,$E75D
  LD BC,$3260
  BIT 4,D
  JR Z,$E756
  LD B,$C8
  BIT 5,D
  JR Z,$E75D
  LD C,B
  LD B,$60
  LD (IX-$6B),B
  LD (IX-$6A),C
  RET

; Code block (provisional classification)
;
; Used by the routine at GameLoop.
  LD IX,$8180
  CALL $E76F
  LD IX,$81A0
  LD A,D
  CP (IX-$6C)
  RET NZ
  LD A,(IX+$41)
  OR A
  JP NZ,$E6A5
  LD (IX-$6C),A
  RET

; Code block (provisional classification)
;
; Used by the routine at GameLoop.
  LD HL,($9634)
  LD A,H
  AND L
  INC A
  JR NZ,$E7BB
  LD IX,$8220
  LD D,A
  LD A,(IX+$00)
  OR A
  RET Z
  BIT 3,A
  JR Z,$E7B5
  LD A,(IX+$01)
  CP $DF
  LD E,$20
  JR NZ,$E7B7
  LD A,$05
  LD (IX+$18),A
  LD (IX+$19),A
  LD (IX+$1A),A
  CALL NextRandomNibble
  LD L,$2B
  CP $04
  CALL C,$EA0B
  JR $E7BB
  LD E,$10
  ADD IX,DE
  JR $E78C
  LD HL,$81C0
  LD A,(HL)
  OR A
  RET Z
  BIT 3,A
  JR Z,$E7D9
  INC HL
  LD A,(HL)
  DEC A
  DEC HL
  CP $A4
  JR NC,$E7D9
  PUSH HL
  OR A
  LD BC,PlayerRecord
  SBC HL,BC
  ADD HL,BC
  CALL NZ,$E7F2
  POP HL
  LD DE,$0010
  BIT 3,(HL)
  ADD HL,DE
  JR Z,$E7BE
  ADD HL,DE
  JR $E7BE

; Code block (provisional classification)
;
; Used by the routines at E891, E8BD and E954.
  POP HL
  CALL $E7E9
  JP (HL)

; Code block (provisional classification)
;
; Used by the routine at E7E4.
  ADD A,A
  CALL $9CDF
  LD A,(HL)
  INC HL
  LD H,(HL)
  LD L,A
  RET

; Code block (provisional classification)
;
; Used by the routine at E77F.
  PUSH HL
  POP IX
  LD A,(IX+$18)
  CP $11
  RET Z
  LD IY,PlayerRecord
  LD A,(IX+$14)
  BIT 5,A
  RES 5,(IX+$14)
  JP NZ,$E8F3
  BIT 7,A
  JR NZ,$E86B
  BIT 6,A
  JR Z,$E817
  LD (IX+$19),$01
  DEC (IX+$1B)
  RET NZ
  INC (IX+$1B)
  LD A,(IX+$17)
  OR A
  RET NZ
  RES 6,(IX+$14)
  LD A,(IX+$1E)
  BIT 3,A
  JR NZ,$E867
  LD A,(IY+$01)
  DEC A
  CP $A4
  JP NC,$E8EF
  CALL NextRandomNibble
  EX AF,AF'
  PUSH HL
  LD DE,$81C0
  OR A
  SBC HL,DE
  JR NZ,$E84A
  LD IY,$8113
  JR $E89F
  LD DE,$0020
  OR A
  SBC HL,DE
  JR NZ,$E858
  LD IY,$8133
  JR $E89F
  LD A,(IX+$1D)
  POP HL
  AND $07
  DEC A
  JP Z,$E8D9
  DEC A
  JR Z,$E891
  JR $E8BD
  RES 3,(IX+$1E)
  LD (IX+$1B),$08
  RES 7,(IX+$14)
  LD (IX+$18),$02
  LD (IX+$19),$02
  JR $E881

; Code block (provisional classification)
;
; Used by the routines at E900 and E948.
  LD (IX+$19),$01
; This entry point is used by the routine at E7F2.
  LD (IX+$1A),$01
  RET

; Code block (provisional classification)
;
; Used by the routine at E89F.
  LD L,A
  LD IY,PlayerRecord
  LD A,R
  RRCA
  JP C,$EA0B

; Code block (provisional classification)
;
; Used by the routine at E7F2.
  EX AF,AF'
  AND $03
  CALL $E7E4
  ADD HL,BC
  JP (HL)

; Unidentified data
  DEFB $09,$E9,$EF,$E9,$EF,$E9

; Code block (provisional classification)
;
; Used by the routine at E7F2.
  LD A,($94FE)
  OR A
  POP HL
  JR NZ,$E886
  CALL $E8B0
  PUSH IY
  CALL $E8BD
  POP IY
  LD B,(IY+$03)
  LD C,(IY+$04)
  LD (IY+$03),C
  LD (IY+$04),B
  RET

; Code block (provisional classification)
;
; Used by the routines at E7F2 and E89F.
  EX AF,AF'
  AND $03
  CALL $E7E4
  LD B,$E9
  RST $28
  JP (HL)

; Unidentified data
  DEFB $06,$E9,$06,$E9

; Code block (provisional classification)
;
; Used by the routine at E8D9.
  CALL $E9D0
  CP $0A
  RET C
; This entry point is used by the routine at E948.
  LD A,$01
  SET 6,(IX+$14)
  JR $E93E

; Code block (provisional classification)
;
; Used by the routine at E7F2.
  LD A,(IX+$1D)
  RRCA
  RRCA
  RRCA
  AND $07
  INC A
  CP $08
  JP Z,$E954
  CALL $E9AA
  JR C,$E8CB
  JP $E954

; Code block (provisional classification)
;
; Used by the routine at E7F2.
  SET 5,(IX+$14)
; This entry point is used by the routine at E7F2.
  LD HL,$E920
  LD (HL),$30
  PUSH HL
  CALL $E906
  POP HL
  LD (HL),$38
  RET

; Code block (provisional classification)
;
; Used by the routine at E954.
  LD A,R
  RRCA
  JP C,$E990
; This entry point is used by the routines at E8EF and E97E.
  CALL $E87D
; This entry point is used by the routines at E954 and E97E.
  CALL $E9D0
  JR NC,$E918
  LD A,(IY+$02)
  CP (IX+$02)
  LD A,$02
  JR $E920
  LD A,(IY+$04)
  CP (IX+$04)
  LD A,$00
  JR C,$E923
  INC A
; This entry point is used by the routine at E948.
  LD C,A
  LD A,(IX+$00)
  AND $60
  RRCA
  RRCA
  RRCA
  OR C
  LD HL,$EA96
  CALL $9CDF
  LD A,(HL)
  OR A
  RET Z
  CP $04
  JR C,$E93E
  DEC A
  LD (IX+$19),A
; This entry point is used by the routine at E8CB.
  LD (IX+$18),A
  LD A,$07
  LD (IX+$1B),A
  OR A
  RET

; Code block (provisional classification)
;
; Used by the routine at E9EF.
  CALL NextRandomNibble
  RRA
  CALL $E87D
  JP C,$E8D1
  JR $E923

; Code block (provisional classification)
;
; Used by the routine at E8D9.
  CALL $E909
  RET NZ
  CALL $E9D0
  CP $24
  JR NC,$E97E
  CP $09
  JR NC,$E900
  LD A,(IY+$17)
  SUB $09
  JR C,$E977
  AND $03
  CALL $E7E4
  DI
  RET PE
  AND D
  JP (HL)

; Unidentified data
  DEFB $F3,$E8,$A2,$E9,$CD,$4E,$E5,$FE
  DEFB $0C,$38,$12

; Code block (provisional classification)
;
; Used by the routine at E954.
  LD E,$0B
  CALL $E9B7
  JP C,$E906
  LD A,$0C
  BIT 6,(IX+$1D)
  LD B,$15
  JR NZ,$E99B
; This entry point is used by the routine at E900.
  LD A,$0B
  BIT 7,(IX+$1D)
  JP Z,$E909
  LD B,$01
  LD (IX+$1A),A
  LD (IX+$1B),B
  RET

; Unidentified data
  DEFB $DD,$CB,$14,$EE,$3E,$10,$18,$EF

; Code block (provisional classification)
;
; Used by the routine at E8D9.
  CALL $E9B5
  RET C
  LD A,(IY+$17)
  CP $01
  CCF
  RET

; Code block (provisional classification)
;
; Used by the routine at E9AA.
  LD E,$08
; This entry point is used by the routine at E97E.
  CALL $E9D0
  RRC D
  BIT 6,(IX+$00)
  JR NZ,$E9C5
  RRC D
  LD C,B
  BIT 5,(IX+$00)
  JR Z,$E9CC
  CCF
  RET C
  LD A,E
  CP C
  RET

; Code block (provisional classification)
;
; Used by the routines at E8CB, E900, E954 and E9B5.
  LD A,(IX+$02)
  LD D,$00
  SUB (IY+$02)
  JR NC,$E9DD
  INC D
  NEG
  LD B,A
  LD A,(IX+$04)
  SUB (IY+$04)
  JR NC,$E9EA
  INC D
  INC D
  NEG
  CP B
  LD C,A
  RET NC
  LD A,B
  RET

; Code block (provisional classification)
  LD A,($71B6)
  DEC A
  JP NZ,$E948
  LD HL,($9634)
  LD A,H
  INC A
  JP Z,$EA8A
  DEC A
  JR Z,$EA12
  CALL NextRandomNibble
  INC H
  AND $07
  CP H
  JP NC,$E948
; This entry point is used by the routines at E77F and E886.
  LD A,L
  CALL $72EF
  EX DE,HL
  JR $EA53
  CALL NextRandomNibble
  DEC A
  JP NZ,$E948
  LD A,(CurrentRoomId)
  LD L,$16
  CP $1B
  JR Z,$EA0B
  CP $41
  JR Z,$EA0B
  CALL NextRandomNibble
  AND $07
  LD HL,$EA34
  CALL $9CDF
  LD L,(HL)
  JR $EA0B

; Unidentified data
  DEFB $00,$2C,$2D,$2E,$09,$23,$0E,$29

; Code block (provisional classification)
;
; Used by the routine at EA53.
  EXX
  LD HL,$7A0D
  CALL $72F2
  LD A,(HL)
  INC HL
  AND $7F
  EXX
  LD (HL),A
  INC HL
  EXX
  BIT 7,(HL)
  JR Z,$EA43
  EXX
  INC HL
  JR $EA5D

; Code block (provisional classification)
;
; Used by the routine at E9EF.
  LD HL,$B9C8
  LD BC,$1B03
  DEC HL
  LD (HL),C
  DJNZ $EA59
; This entry point is used by the routine at EA3C.
  LD A,(DE)
  INC DE
  BIT 7,A
  JR Z,$EA3C
  BIT 6,A
  JR NZ,$EA78
  BIT 5,A
  JR Z,$EA6E
  LD (HL),$1F
  INC HL
  AND $1F
  JR NZ,$EA73
  DEC HL
  CALL $9CDF
  JR $EA5D
  AND $07
  JR Z,$EA88
  LD DE,$EA92
  EX DE,HL
  CALL $9CDF
  LD A,(HL)
  EX DE,HL
  DEC HL
  LD (HL),A
  INC HL
  LD (HL),$FF
; This entry point is used by the routine at E9EF.
  LD (IX+$1A),$05
  LD (IX+$1B),$29
  RET

; Unidentified data
  DEFB $1E,$20,$21,$00,$04,$03,$02,$04
  DEFB $00,$02,$03,$02,$03,$00,$04,$03
  DEFB $02,$04,$00,$00,$64,$03,$64,$03
  DEFB $1E,$00,$01,$0D,$11,$21,$36,$D2
  DEFB $0B,$70,$82,$C3,$41,$CE,$9E,$EE

; Title animation and option selection
;
; Temporarily changes ED4D from CALL to RET. Runtime self-modification here is
; intentional.
TitleAndOptions:
  CALL $F7AE
  LD IX,$81C0
  LD A,$10
  LD ($F049),A
  LD A,$30
  LD ($F058),A
  LD A,$C9
  LD (PollControls),A
  LD A,$02
  LD ($821F),A
  XOR A
  LD ($F1B5),A
  LD HL,$588B
  LD (PlayerRecord),HL
  LD (IX+$42),$78
  LD (IX+$44),$D2
  LD HL,$2420
  LD ($8206),HL
  LD (IX+$60),A
  LD (IX+$54),A
  LD (IX-$6C),$96
  LD HL,$EAA6
  LD B,$07
TitleAndOptions_0:
  LD C,(HL)
  INC HL
  LD (IX+$01),C
  LD (IX+$21),C
  INC IX
  DJNZ TitleAndOptions_0
  LD B,$17
TitleAndOptions_1:
  LD (IX+$01),A
  INC IX
  DJNZ TitleAndOptions_1
  LD (IX-$1C),$6E
  LD HL,$4201
  LD ($81DB),HL
  LD ($81FB),HL
  LD B,$02
  LD HL,$EAAD
  LD DE,$8114
TitleAndOptions_2:
  CALL NextRandomNibble
  AND $07
  CALL $9CDF
  LD A,(HL)
  LD (DE),A
  LD HL,$EAB3
  LD DE,$8134
  DJNZ TitleAndOptions_2
  CALL $F769
  CALL ProjectObjects
  CALL $7060
  LD A,$01
  CALL $EC69
  JR $EB5E

; Code block (provisional classification)
  CALL $F7BA
  LD HL,$D5A6
  LD DE,$B9AD
  LD BC,$001B
  CALL $EC19
  CALL ReadTextKey
  OR A
  JR Z,$EB58
; This entry point is used by the routine at TitleAndOptions.
  XOR A
  LD ($EB48),A
  LD A,$12
  LD ($EC4C),A
  LD HL,$EB94
  LD DE,$EC55
  EXX
  LD HL,IntroText
  LD B,$03
  PUSH BC
  LD DE,$B9AD
  LD BC,$001B
  LDIR
  PUSH HL
  LD B,$24
  LD A,$05
  LD ($8218),A
  LD A,$09
  CALL $EC29
  CALL $EC44
  DJNZ $EB84
  POP HL
  POP BC
  DJNZ $EB73
  JR $EB6E

; Code block (provisional classification)
  LD HL,$ECDB
  LD BC,$0012
  LD DE,$B9AD
  LDIR
  XOR A
  LD ($8217),A
  INC A
  LD ($71B6),A
  LD A,$06
  LD ($EC4C),A
  LD HL,$EBED
  LD A,($EF16)
  LD DE,$EBB7
  JR $EBFF

; Code block (provisional classification)
  LD HL,$EBDB
  LD A,($EFD8)
  LD DE,$EBC2
  JR $EBE3

; Code block (provisional classification)
  LD A,($E418)
  LD HL,$EBCD
  LD DE,$EB5E
  JR $EBD5

; Unidentified data
  DEFB $3A,$18,$E4,$EE,$C9,$32,$18,$E4

; Code block (provisional classification)
;
; Used by the routine at EBC2.
  EXX
  LD HL,$ECE3
  JR $EBE9

; Code block (provisional classification)
  LD A,($EFD8)
  XOR $40
  LD ($EFD8),A
; This entry point is used by the routine at EBB7.
  RLCA
  RLCA
  EXX
  LD HL,$ED17
; This entry point is used by the routine at EBD5.
  AND $01
  JR $EC04

; Code block (provisional classification)
  LD A,($EF16)
  AND $03
  PUSH AF
  JR Z,$EBF7
  LD A,$14
  LD ($70A7),A
  POP AF
  INC A
  LD ($EF16),A
; This entry point is used by the routine at EB94.
  EXX
  DEC A
  LD HL,$ECF5
; This entry point is used by the routine at EBDB.
  LD DE,$B9BF
  LD BC,$0009
  INC A
  ADD HL,BC
  DEC A
  JR NZ,$EC0B
  CALL $EC19
  PUSH AF
  PUSH DE
  CALL $EC44
  JR $EC14

; Code block (provisional classification)
;
; Used by the routines at EB49 and EBED.
  LDIR
  LD B,$24
  LD A,$05
  LD ($8218),A
  XOR A
  CALL $EC29
  DJNZ $EC22
  RET

; Code block (provisional classification)
;
; Used by the routines at EB49, EC19 and EC69.
  LD ($E5DB),A
  PUSH BC
  EXX
  PUSH HL
  PUSH DE
  CALL UpdateObjects
  CALL ProjectObjects
  CALL RedrawChangedObjects
  CALL FrameDelay
  CALL $71B5
  POP DE
  POP HL
  EXX
  POP BC
  RET

; Code block (provisional classification)
;
; Used by the routines at EB49 and EBED.
  PUSH BC
  CALL ReadTextKey
  POP BC
  OR A
  RET Z
  CP $00
  EXX
  POP BC
  POP BC
  POP BC
  JR Z,$EC54
  EX DE,HL
  JP (HL)

; Code block (provisional classification)
  LD A,$03
  CALL $EC69
  LD A,$CD
  LD (PollControls),A
  LD A,$02
  LD ($821E),A
  LD A,$07
  JP $F7B1

; Code block (provisional classification)
;
; Used by the routines at TitleAndOptions and EC55.
  LD B,$24
  LD HL,$8217
  LD (HL),$00
  LD ($8218),A
  LD A,$07
  CALL $EC29
  LD A,B
  CP $0C
  LD A,$01
  LD ($71B6),A
  SBC A,$00
  DJNZ $EC70
  LD A,$03
  LD ($E5DB),A
  RET

; Encoded title text
;
; Nine-byte lines; 03=space and 04..1D=A..Z. The separate conversation
; dictionary and reply bank are exported in dialogue.json.
IntroText:
  DEFB $0C,$10,$04,$0A,$0C,$11,$08,$03
  DEFB $03,$13,$15,$08,$16,$08,$11,$17
  DEFB $16,$03,$10,$03,$12,$03,$19,$03
  DEFB $0C,$03,$08,$05,$1C,$03,$03,$03
  DEFB $03,$03,$03,$03,$03,$03,$03,$03
  DEFB $03,$07,$18,$0E,$08,$04,$11,$07
  DEFB $03,$10,$04,$15,$0C,$12,$12,$03
  DEFB $12,$13,$17,$0C,$12,$11,$16,$03
  DEFB $03,$04,$11,$1C,$03,$0E,$08,$1C
  DEFB $03,$17,$12,$03,$16,$17,$04,$15
  DEFB $17,$06,$03,$06,$0B,$04,$11,$0A
  DEFB $08,$03,$03,$03,$03,$03,$03,$03
  DEFB $03,$03,$03,$0C,$14,$03,$12,$11
  DEFB $03,$03,$03,$03,$0C,$14,$03,$12
  DEFB $09,$09,$03,$03,$1E,$0E,$08,$1C
  DEFB $05,$12,$04,$15,$07,$1E,$0E,$08
  DEFB $10,$13,$16,$17,$12,$11,$1E,$16
  DEFB $0C,$11,$06,$0F,$04,$0C,$15,$1E
  DEFB $06,$18,$15,$16,$12,$15,$03,$03
  DEFB $15,$12,$17,$04,$17,$1E,$03,$03
  DEFB $07,$0C,$15,$08,$06,$17,$1E,$03
  DEFB $1E,$03,$15,$08,$06,$17,$1E,$03
  DEFB $EF,$60,$C3,$D7,$EF,$CD,$33,$ED
  DEFB $06,$00,$16,$00,$B7,$4F,$20,$04
  DEFB $CB,$B8,$18

; Poll and dispatch player controls
;
; First opcode is changed to RET during the title sequence, then restored to
; CALL.
PollControls:
  CALL ReadControlDevice
  LD B,$00
  LD D,$00
  OR A
  LD C,A
  JR NZ,PollControls_0
  RES 7,B
  JR PollControls_3
PollControls_0:
  BIT 7,B
  JR NZ,PollControls_1
  AND $10
  JR Z,PollControls_4
  AND B
  JR NZ,PollControls_1
  EXX
  LD HL,$03E8
  LD C,$05
  CALL BeeperEffect
  EXX
  LD A,D
  CP $04
  JR NZ,PollControls_2
  LD A,$20
  XOR B
  LD B,A
PollControls_1:
  JP $EDFE
PollControls_2:
  LD HL,$8821
  CALL $9CDF
  BIT 7,(HL)
  JR NZ,$EDFE
  LD A,(HL)
  AND $1F
PollControls_3:
  JR $EDFF
PollControls_4:
  BIT 5,B
  JR Z,$EDE6
  BIT 6,B
  JR NZ,PollControls_8
  BIT 3,C
  JR Z,PollControls_6
PollControls_5:
  LD A,$01
  JR $EDFF
PollControls_6:
  LD A,C
  RRCA
  JR NC,PollControls_7
  LD A,$03
  JR $EDFF
PollControls_7:
  RRCA
  JR NC,$EDFE
  LD A,$02
  JR $EDFF
PollControls_8:
  LD A,C
  LD E,$03
  RRCA
  JR C,PollControls_9
  DEC E
  RRCA
  JR C,PollControls_9
  LD E,$00
  RRCA
  JR C,PollControls_9
  INC E
PollControls_9:
  LD A,(PlayerRecord)
  RLCA
  RLCA
  RLCA
  AND $03
  CP E
  JR Z,PollControls_5
  PUSH DE
  LD D,A
  LD A,E
  SRL A
  XOR E
  XOR D
  POP DE
  BIT 1,A
  JR NZ,$EDFF
  LD A,R
  AND $01
  OR $02
  JR $EDFF

; Code block (provisional classification)
;
; Used by the routine at EDE6.
  BIT 2,C
  JR Z,$EDFE
  LD D,$04
  SET 5,B
  SET 7,B
  JR $EDFE

; Code block (provisional classification)
;
; Used by the routine at PollControls.
  LD A,C
  AND $03
  JR Z,$EDDA
  SET 7,B
  RRCA
  JR C,$EDF6
  DEC D
  JP P,$EDFE
  LD D,$08
  INC D
  LD A,D
  CP $0A
  JR NZ,$EDFE
  LD D,$00
; This entry point is used by the routines at PollControls and EDDA.
  XOR A
; This entry point is used by the routine at PollControls.
  BIT 5,B
  JR NZ,$EE0B
  EX AF,AF'
  LD A,($821A)
  OR A
  JR NZ,$EE0E
  EX AF,AF'
  LD ($821A),A
  LD A,B
  XOR C
  AND $E0
  XOR C
  LD ($ED51),A
  LD A,D
  LD ($ED53),A
  LD HL,$882B
  CALL $9CDF
  LD D,(HL)
  LD C,D
  LD HL,$0000
  PUSH HL
  XOR A
  LD E,A
  SBC HL,DE
  SRA H
  RR L
  LD DE,$0000
  PUSH DE
  ADD HL,DE
  LD B,$04
  SRA H
  RR L
  DJNZ $EE35
  EX DE,HL
  POP HL
  SBC HL,DE
  LD A,H
  JP M,$EE4B
  CP $08
  JR C,$EE51
  LD A,$07
  JR $EE51
  CP $F8
  JR NC,$EE51
  LD A,$F8
  LD H,A
  POP DE
  PUSH DE
  LD A,D
  SUB C
  INC A
  CP $03
  JR NC,$EE6E
  LD A,C
  BIT 7,H
  PUSH HL
  LD C,$80
  JR Z,$EE65
  ADD HL,BC
  LD HL,$42ED
  POP HL
  JR NC,$EE6E
  LD H,B
  LD L,B
  LD D,A
  LD E,L
  LD ($EE2F),HL
  ADD HL,DE
  LD ($EE23),HL
  POP AF
  CP H
  RET Z
  LD A,H
  LD DE,$8761
  JP P,$EE82
  DEC DE
  SUB $08
  LD B,A
  LD A,H
  SUB $61
  CP $26
  LD HL,($5800)
  JR NC,$EE90
  LD HL,($5AA0)
  LD ($5AAF),HL
  LD A,B
  LD L,A
  AND $07
  LD B,A
  CPL
  ADD A,$08
  LD ($EED7),A
  LD ($EEE5),A
  INC B
  LD A,$FF
  SRL A
  DJNZ $EEA4
  RLA
  LD ($EEEE),A
  CPL
  LD ($EEE0),A
  LD A,L
  RRCA
  RRCA
  RRCA
  AND $1F
  ADD A,$60
  LD L,A
  LD H,$84
  EXX
  ADD A,$40
  LD L,A
  LD H,$50
  LD DE,$F820
  CALL $EECD
  EXX
  LD A,E
  SUB $1E
  LD E,A
  EXX
  LD BC,$0C1F
; This entry point is used by the routine at EEE6.
  PUSH HL
  EXX
  PUSH HL
  LD B,$05
; This entry point is used by the routine at EEE6.
  LD A,(DE)
  JR $EED6

; Code block (provisional classification)
  RRCA
  RRCA
  RRCA
  RRCA
  RRCA
  RRCA
  RRCA
  AND $00
  LD C,A
  INC E
  LD A,(DE)
  JR $EEE4

; Code block (provisional classification)
  RRCA
  RRCA
  RRCA
  RRCA
  RRCA
  RRCA
  RRCA
  AND $00
  OR C
  OR (HL)
  EXX
  LD (HL),A
  LD A,L
  INC A
  XOR L
  AND C
  XOR L
  LD L,A
  EXX
  LD A,L
  INC A
  XOR L
  AND $1F
  XOR L
  LD L,A
  DJNZ $EED5
  POP HL
  LD C,$20
  ADD HL,BC
  EXX
  POP HL
  INC H
  LD A,H
  AND $07
  JR NZ,$EF10
  ADD HL,DE
  DJNZ $EED0
  RET

; Read configured input device
;
; Mode operand EF16 selects keyboard, Kempston, Sinclair or cursor-key
; translation. Not all branches occurred in the replay.
ReadControlDevice:
  XOR A
  NOP
; This entry point is used by the routine at 7084.
ReadControlDevice_0:
  LD A,$01
  LD BC,$EFFE
  DEC A
  JR Z,ReadControlDevice_8
  DEC A
  JR Z,ReadControlDevice_5
  DEC A
  JR Z,ReadControlDevice_7
  IN D,(C)
  LD B,$F7
  LD A,D
  OR B
  BIT 0,D
  JR NZ,ReadControlDevice_1
  AND $EF
ReadControlDevice_1:
  BIT 2,D
  JR NZ,ReadControlDevice_2
  AND C
ReadControlDevice_2:
  BIT 4,D
  JR NZ,ReadControlDevice_3
  AND $FB
ReadControlDevice_3:
  IN D,(C)
  BIT 4,D
  JR NZ,ReadControlDevice_4
  AND $FD
ReadControlDevice_4:
  CPL
  AND $1F
  RET
ReadControlDevice_5:
  LD BC,$0500
ReadControlDevice_6:
  IN A,($1F)
  OR C
  LD C,A
  DJNZ ReadControlDevice_6
  AND $1F
  RET
ReadControlDevice_7:
  LD A,B
  IN C,(C)
  RRC C
  RLA
  RRC C
  RLA
  RRC C
  RLA
  RRC C
  RRC C
  RLA
  RLC C
  RLC C
  RLA
  CPL
  RET
ReadControlDevice_8:
  LD B,$FE
  LD DE,$150A
  IN A,(C)
  CPL
  LD H,A
  AND D
ReadControlDevice_9:
  LD A,$02
  RET NZ
  LD A,H
  AND E
ReadControlDevice_10:
  LD A,$01
  RET NZ
  LD B,$7F
  IN A,(C)
  CPL
  LD H,A
  AND E
  JR NZ,ReadControlDevice_9
  LD A,H
  AND D
  JR NZ,ReadControlDevice_10
  LD L,$1F
  LD B,$F7
  LD DE,$EF10
  CALL $EFA8
  RET NZ
  LD B,$FB
  LD DE,$DF08
  CALL $EFA8
  RET NZ
  LD B,$FD
  LD DE,$BF04
  CALL $EFA8
  RET NZ
  XOR A
  RET

; Code block (provisional classification)
;
; Used by the routine at ReadControlDevice.
  IN A,(C)
  CPL
  AND L
  LD H,A
  LD B,D
  IN A,(C)
  CPL
  AND L
  OR H
  LD A,E
  RET

; Code block (provisional classification)
;
; Used by the routine at 6F9D.
  LD HL,$8460
  LD E,$A0
  LD D,$50
  LD BC,$0020
  PUSH DE
  LDIR
  POP DE
  INC D
  LD A,D
  AND $07
  JR NZ,$EFBC
  LD A,E
  ADD A,$20
  LD E,A
  JR NC,$EFBA
  LD HL,$5AA0
  LD (HL),$06
  INC L
  JR NZ,$EFD2
  LD A,$20
  LD ($ED51),A
  LD A,$04
  LD ($ED53),A
  LD ($EE23),BC
  RET

; Beeper output loop
;
; Writes the Spectrum FE port. Sound effects are not yet catalogued.
BeeperEffect:
  LD A,($5800)
  RRCA
  RRCA
  RRCA
BeeperEffect_0:
  DEC B
  JR NZ,BeeperEffect_2
  OUT ($FE),A
  XOR $18
  LD B,C
BeeperEffect_1:
  DEC L
  JR NZ,BeeperEffect_0
  DEC H
  JR NZ,BeeperEffect_0
  RET
BeeperEffect_2:
  NOP
  NOP
  NOP
  JR BeeperEffect_1

; Project active objects into screen coordinates
;
; Uses object positions and bounds, room offsets and a graphics-address lookup.
; Full occlusion logic remains incomplete.
ProjectObjects:
  LD HL,$8140
; This entry point is used by the routine at F06D.
ProjectObjects_0:
  LD A,(HL)
  OR A
  RET Z
  BIT 3,A
  LD DE,$0010
  JR Z,ProjectObjects_1
  LD E,$20
ProjectObjects_1:
  OR $01
  RRCA
  JR NC,$F078
  PUSH DE
  PUSH HL
  RRCA
  INC L
  LD B,(HL)
  LD DE,$695F
  JR NC,ProjectObjects_2
  LD DE,$6997
ProjectObjects_2:
  LD C,$FE
ProjectObjects_3:
  INC DE
  LD A,(DE)
  OR A
  JR Z,ProjectObjects_5
  CP $FF
  JR NZ,ProjectObjects_4
  INC C
ProjectObjects_4:
  CP B
  JR NZ,ProjectObjects_3
  LD A,C
ProjectObjects_5:
  LD D,A
  LD A,(HL)
  CP $A4
  JR NC,ProjectObjects_6
  INC D
  INC D
ProjectObjects_6:
  EX AF,AF'
  INC L
  LD A,(HL)
  INC L
  SUB (HL)
  LD C,A
  ADD A,(HL)
  ADD A,(HL)
  LD B,A
  INC L
  LD A,(HL)
  INC L
  SUB (HL)
  LD E,A
  ADD A,C
  ADD A,$00
  SUB $80
  SUB D
  JR NZ,ProjectObjects_7
  INC A
ProjectObjects_7:
  LD C,A
  LD A,E
  SUB B
  SRA A
  INC L
  ADD A,(HL)
  ADD A,$50
  INC L
  INC L
  LD (HL),C
  INC L
  INC L
  LD (HL),A
; This entry point is used by the routine at FC36.
ProjectObjects_8:
  EX DE,HL
  CALL LookupGraphicsAddress
  LD A,(BC)
  AND $07
  INC A
  RLCA
  RLCA
  RLCA
  JP $F747

; Code block (provisional classification)
;
; Used by the routine at F747.
  INC BC
  LD A,(BC)
  INC L
  INC L
  LD (HL),A
  INC L
  LD (HL),C
  INC L
  LD (HL),B
  POP HL
  POP DE
; This entry point is used by the routine at ProjectObjects.
  ADD HL,DE
  JR ProjectObjects_0

; Look up graphics address
;
; Uses A from the alternate AF pair as an 8-bit index into the pointer window
; at D000; returns BC.
LookupGraphicsAddress:
  EX AF,AF'
  LD L,A
  LD H,$00
  ADD HL,HL
  LD BC,GraphicsPointerWindow
  ADD HL,BC
  LD C,(HL)
  INC L
  LD B,(HL)
  RET

; Redraw changed screen regions
;
; Walks records from 8100 and consumes their dirty flag. Sprite masks are
; decoded; full-scene occlusion remains unfinished.
RedrawChangedObjects:
  LD HL,$8100
RedrawChangedObjects_0:
  LD A,(HL)
  OR A
  RET Z
  RRCA
  JR C,RedrawChangedObjects_2
; This entry point is used by the routine at F700.
RedrawChangedObjects_1:
  LD DE,$0010
  ADD HL,DE
  BIT 2,A
  JR Z,RedrawChangedObjects_0
  ADD HL,DE
  JR RedrawChangedObjects_0
; This entry point is used by the routine at 6F89.
RedrawChangedObjects_2:
  RES 0,(HL)
  PUSH HL
  LD DE,$0008
  ADD HL,DE
  EX DE,HL
  ADD HL,DE
  LD A,(DE)
  CP (HL)
  LD C,A
  JR C,RedrawChangedObjects_3
  LD A,(HL)
RedrawChangedObjects_3:
  AND $F8
  LD ($F131),A
  LD ($F23D),A
  INC E
  LD A,(DE)
  ADD A,C
  LD C,A
  LD A,(HL)
  INC L
  ADD A,(HL)
  CP C
  JR NC,RedrawChangedObjects_4
  LD A,C
RedrawChangedObjects_4:
  ADD A,$07
  AND $F8
  LD ($F23E),A
  DEC A
  LD ($F125),A
  INC E
  INC L
  LD A,(DE)
  LD B,A
  CP (HL)
  JR C,RedrawChangedObjects_5
  LD A,(HL)
RedrawChangedObjects_5:
  LD ($F139),A
  LD ($F23F),A
  INC E
  LD A,(DE)
  ADD A,B
  LD B,A
  LD A,(HL)
  INC L
  ADD A,(HL)
  CP B
  JR NC,RedrawChangedObjects_6
  LD A,B
RedrawChangedObjects_6:
  LD ($F12A),A
  LD ($F240),A
  EX DE,HL
  LD BC,$0004
  LDDR
  LD A,L
  ADD A,$06
  LD L,A
  LDD
  LDD
  LD ($F14B),SP
  LD HL,$8401
  LD BC,$0000
  LD SP,$80FF
RedrawChangedObjects_7:
  POP AF
  OR A
  JR Z,RedrawChangedObjects_11
  LD D,C
  INC C
  BIT 3,A
  JP Z,RedrawChangedObjects_8
  INC C
  EXX
  LD L,$0F
  LD E,$0B
  JR RedrawChangedObjects_9
RedrawChangedObjects_8:
  EXX
  LD L,$07
  LD E,$03
RedrawChangedObjects_9:
  LD H,$00
  LD D,H
  ADD HL,SP
  LD SP,HL
  POP HL
  POP BC
  LD A,L
  DEC A
  CP $00
  JR NC,RedrawChangedObjects_10
  LD A,C
  CP $00
  JR NC,RedrawChangedObjects_10
  LD A,L
  ADD A,H
  LD H,A
  LD A,$00
  CP H
  JR NC,RedrawChangedObjects_10
  LD A,B
  ADD A,C
  LD H,A
  LD A,$00
  CP H
  JR NC,RedrawChangedObjects_10
  LD A,L
  EXX
  OR B
  LD B,A
  LD (HL),D
  INC HL
  EXX
RedrawChangedObjects_10:
  EX DE,HL
  ADD HL,SP
  LD SP,HL
  EXX
  JR RedrawChangedObjects_7
RedrawChangedObjects_11:
  LD SP,$0000
  LD (HL),$FF
  LD A,B
  AND $07
  LD HL,$F23D
  LD B,(HL)
  LD C,$00
  JR Z,RedrawChangedObjects_12
  LD A,B
  SUB $08
  LD (HL),A
  LD A,$2D
  INC C
RedrawChangedObjects_12:
  LD ($F71A),A
  INC HL
  LD A,(HL)
  SUB B
  RRCA
  RRCA
  RRCA
  AND $1F
  LD ($F716),A
  ADD A,C
  LD B,A
  INC HL
  LD C,(HL)
  INC HL
  LD A,(HL)
  CP $C1
  JR C,RedrawChangedObjects_13
  LD A,$C0
RedrawChangedObjects_13:
  SUB C
  LD ($F713),A
  LD A,(HL)
  SUB C
  LD L,A
  XOR A
RedrawChangedObjects_14:
  ADD A,L
  DJNZ RedrawChangedObjects_14
  DEC A
  LD ($F70D),A
  LD HL,$9500
  LD B,$10
  ADD A,B
  INC H
  JR C,RedrawChangedObjects_15
  DEC H
  AND $F0
  LD L,A
  RRCA
  RRCA
  RRCA
  RRCA
  LD B,A
RedrawChangedObjects_15:
  LD ($F1AF),SP
  LD SP,HL
  LD HL,$0000
RedrawChangedObjects_16:
  PUSH HL
  PUSH HL
  PUSH HL
  PUSH HL
  PUSH HL
  PUSH HL
  PUSH HL
  PUSH HL
  DJNZ RedrawChangedObjects_16
  LD SP,$0000
  LD DE,$843B
  LD BC,$040F
RedrawChangedObjects_17:
  RR C
  JR NC,RedrawChangedObjects_24
  PUSH DE
  PUSH BC
  LD A,B
  LD H,$02
  CP $03
  LD BC,$0800
  JR C,RedrawChangedObjects_18
  LD B,$F8
  LD C,H
RedrawChangedObjects_18:
  AND H
  LD A,C
  LD HL,$CCCC
  JR NZ,RedrawChangedObjects_19
  LD HL,$DDDD
  XOR $00
RedrawChangedObjects_19:
  LD ($F245),HL
  RRCA
  LD I,A
  LD A,$39
  JR C,RedrawChangedObjects_20
  LD A,$08
RedrawChangedObjects_20:
  LD ($F244),A
  EX DE,HL
  LD C,(HL)
  DEC HL
  LD D,(HL)
  DEC HL
  LD E,(HL)
  DEC HL
  LD H,B
  LD L,$10
  LD B,$08
RedrawChangedObjects_21:
  PUSH HL
  ADD HL,DE
  PUSH HL
  SRL C
  JR NC,RedrawChangedObjects_23
  LD HL,$F131
  PUSH AF
  PUSH BC
  LD C,A
  LD A,E
  ADD A,$0E
  CP (HL)
  JR C,RedrawChangedObjects_22
  LD HL,$F125
  LD A,E
  CP (HL)
  JR NC,RedrawChangedObjects_22
  LD HL,$F23F
  LD A,D
  ADD A,C
  DEC A
  CP (HL)
  JR C,RedrawChangedObjects_22
  INC HL
  LD A,D
  CP (HL)
  JR NC,RedrawChangedObjects_22
  LD HL,$F243
  LD (HL),D
  DEC HL
  DEC HL
  LD (HL),E
  LD BC,$F245
  CALL DrawSpriteToBuffer
  LD E,$01
  CALL $F25F
RedrawChangedObjects_22:
  POP BC
  POP AF
RedrawChangedObjects_23:
  POP DE
  POP HL
  DJNZ RedrawChangedObjects_21
  POP BC
  POP DE
RedrawChangedObjects_24:
  DEC DE
  DEC DE
  DEC DE
  DEC B
  JP NZ,RedrawChangedObjects_17
  JP $F632

; Unidentified data
  DEFB $00,$00,$00,$00,$00,$10,$00,$00
  DEFB $00,$00

; Code block (provisional classification)
;
; Used by the routine at F629.
  LD A,$00
  LD B,$05
  CP B
  JR C,$F24F
  LD A,B
  LD C,A
  LD A,($F409)
  OR A
  LD A,C
  JR Z,$F258
  ADD A,B
  LD HL,$F271
  CALL $9CDF
  LD E,(HL)
; This entry point is used by the routine at RedrawChangedObjects.
  LD D,$00
  LD HL,$0000
  LD B,$00
  SRL B
  SRL B
  INC B
  ADD HL,DE
  DJNZ $F26B
  LD ($F262),HL
  RET

; Unidentified data
  DEFB $03,$04,$05,$07,$0A,$06,$09,$0D
  DEFB $11,$18

; Code block (provisional classification)
;
; Used by the routine at F629.
  SET 7,(HL)
  LD HL,$8420
  LD (HL),$FF
  POP HL
  EX (SP),HL
  LD B,H
  LD A,$0C
  ADD A,L
  LD C,A
  LD A,(HL)
  BIT 3,A
  LD DE,$0008
  JR Z,$F296
  INC C
  INC C
  LD E,$10
  ADD HL,DE
  SCF
  RRA
  LD I,A

; Decode and composite a sprite into the redraw buffer
;
; Four header formats, shared masks and composite strips. 1248 aligned draws
; match Python across all 208 entry-image sprites, three backgrounds and
; horizontal reflection.
DrawSpriteToBuffer:
  LD ($F524),SP
  PUSH BC
  LD A,(HL)
  AND $07
  LD ($F409),A
  LD DE,$F23D
  LD A,(DE)
  CP $F8
  JR Z,DrawSpriteToBuffer_0
  CP (HL)
  JR NC,DrawSpriteToBuffer_1
DrawSpriteToBuffer_0:
  LD A,(HL)
  AND $F8
DrawSpriteToBuffer_1:
  LD B,A
  LD A,(DE)
  SUB B
  NEG
  LD IXh,A
  LD A,(HL)
  INC L
  ADD A,(HL)
  LD C,A
  INC DE
  LD A,(DE)
  JR C,DrawSpriteToBuffer_3
  OR A
  JR Z,DrawSpriteToBuffer_2
  CP C
  JR C,DrawSpriteToBuffer_3
DrawSpriteToBuffer_2:
  LD A,C
DrawSpriteToBuffer_3:
  SUB B
  AND $F8
  LD C,A
  EX DE,HL
  LD A,(HL)
  DEC HL
  SUB (HL)
  LD IXl,A
  SUB C
  EX AF,AF'
  PUSH BC
  INC HL
  INC HL
  INC E
  LD A,(DE)
  CP (HL)
  JR NC,DrawSpriteToBuffer_4
  LD A,(HL)
DrawSpriteToBuffer_4:
  LD B,A
  INC HL
  LD C,(HL)
  EX DE,HL
  LD A,(HL)
  INC L
  ADD A,(HL)
  CP C
  JR C,DrawSpriteToBuffer_5
  LD A,C
DrawSpriteToBuffer_5:
  LD D,A
  LD A,C
  SUB D
  LD E,A
  LD A,D
  SUB B
  LD C,A
  LD ($F265),A
  PUSH BC
  LD B,IXl
  SRL B
  SRL B
  SRL B
  XOR A
DrawSpriteToBuffer_6:
  ADD A,E
  DJNZ DrawSpriteToBuffer_6
  LD E,A
  LD A,IXh
  RRCA
  RRCA
  RRCA
  AND $1F
  ADD A,E
  LD IXl,A
  EX AF,AF'
  RRCA
  RRCA
  RRCA
  AND $1F
  LD IXh,A
  DEC L
  DEC L
  DEC L
  POP DE
  POP BC
  PUSH DE
  LD A,B
  SUB (HL)
  ADD A,$07
  AND $F8
  LD D,A
  INC L
  LD A,I
  RRCA
  LD E,A
  LD A,C
  JR NC,DrawSpriteToBuffer_7
  LD A,(HL)
  SUB $08
  SUB D
  LD D,A
  XOR A
  SUB C
DrawSpriteToBuffer_7:
  RR E
  LD IYh,$00
  LD E,A
  LD A,(HL)
  JR NC,DrawSpriteToBuffer_8
  NEG
DrawSpriteToBuffer_8:
  SUB E
  SRA A
  SRA A
  SRA A
  JP P,DrawSpriteToBuffer_9
  DEC IYh
DrawSpriteToBuffer_9:
  LD IYl,A
  LD A,D
  RRCA
  RRCA
  RRCA
  AND $1F
  LD ($F55C),A
  SRL C
  SRL C
  SRL C
  LD A,C
  LD ($F248),A
  INC L
  LD A,(HL)
  EX AF,AF'
  EXX
  POP BC
  POP HL
  LD A,(HL)
  INC L
  LD H,(HL)
  LD L,A
  DEC HL
  LD A,(HL)
  AND $07
  INC A
  LD ($F556),A
  LD A,(HL)
  RLCA
  RLCA
  AND $03
  JP Z,$F4C2
  LD DE,$F523
  LD ($F5E4),DE
  DEC A
  JP Z,DrawSpriteToBuffer_18
  DEC A
  JP Z,DrawSpriteToBuffer_19
  CALL $F527
  ADD HL,DE
  LD E,IXl
  LD D,$95
  LD B,C
  LD C,IXh
  LD A,I
  RRCA
  EXX
  DEC C
  EXX
  JR C,DrawSpriteToBuffer_13
  JR Z,DrawSpriteToBuffer_11
  INC HL
  LD SP,HL
  EX DE,HL
DrawSpriteToBuffer_10:
  POP DE
  LD (HL),E
  INC L
  LD (HL),D
  INC L
  LD A,C
  ADD A,L
  LD L,A
  DJNZ DrawSpriteToBuffer_10
  JR DrawSpriteToBuffer_15
DrawSpriteToBuffer_11:
  LD SP,HL
  EX DE,HL
  LD D,$00
  LD E,C
  INC E
DrawSpriteToBuffer_12:
  POP AF
  LD (HL),A
  ADD HL,DE
  DJNZ DrawSpriteToBuffer_12
  JR DrawSpriteToBuffer_15
DrawSpriteToBuffer_13:
  JR Z,DrawSpriteToBuffer_16
  PUSH BC
  EXX
  POP BC
  EXX
  LD SP,HL
  EX DE,HL
  LD D,$80
  EXX
  XOR A
DrawSpriteToBuffer_14:
  EXX
  ADD A,L
  LD L,A
  POP BC
  LD E,B
  LD A,(DE)
  LD (HL),A
  INC L
  LD E,C
  LD A,(DE)
  LD (HL),A
  INC L
  EXX
  LD A,C
  DJNZ DrawSpriteToBuffer_14
DrawSpriteToBuffer_15:
  JP $F523
DrawSpriteToBuffer_16:
  LD SP,HL
  EX DE,HL
  LD D,$80
DrawSpriteToBuffer_17:
  POP AF
  LD E,A
  LD A,(DE)
  LD (HL),A
  INC L
  LD A,C
  ADD A,L
  LD L,A
  DJNZ DrawSpriteToBuffer_17
  JR DrawSpriteToBuffer_15
DrawSpriteToBuffer_18:
  INC HL
  LD E,(HL)
  INC HL
  LD A,(HL)
  INC HL
  PUSH HL
  LD H,(HL)
  LD L,A
  EX (SP),HL
  INC HL
  JR DrawSpriteToBuffer_22
DrawSpriteToBuffer_19:
  LD A,($F556)
  INC HL
  LD E,(HL)
  LD D,$00
  INC HL
  PUSH HL
DrawSpriteToBuffer_20:
  ADD HL,DE
  DEC A
  JR NZ,DrawSpriteToBuffer_20
; This entry point is used by the routine at F4C2.
DrawSpriteToBuffer_21:
  EX (SP),HL
DrawSpriteToBuffer_22:
  CALL $F529
  JP M,$F510
  ADD HL,DE
  EX (SP),HL
  ADD HL,DE
  LD A,$00
  OR A
  JR NZ,$F43C
  LD D,$80
  LD B,C
  LD C,IXh
  EXX
  LD E,IXl
  LD D,$95
  LD B,C
  LD A,I
  RRA
  JR C,DrawSpriteToBuffer_23
  POP HL
  LD SP,IY
  EXX
  JP $F567
DrawSpriteToBuffer_23:
  EXX
  EX (SP),HL
  EXX
  POP HL
  EXX
  LD SP,IY
  JP $F582

; Unidentified data
  DEFB $0F,$00,$0F,$0F,$7E,$07,$7E,$00
  DEFB $7E,$0F,$07,$07,$07,$00

; Code block (provisional classification)
;
; Used by the routine at DrawSpriteToBuffer.
  LD B,A
  EX DE,HL
  LD HL,$F42C
  ADD A,A
  CALL $9CDF
  LD A,(HL)
  INC HL
  LD H,(HL)
  LD L,A
  LD ($F5A8),HL
  LD ($F5B7),HL
  CP $7E
  JR NZ,$F455
  LD L,$0A
  LD ($F5EC),HL
  LD ($F5FE),HL
  EX DE,HL
  LD A,$FF
  SRL A
  DJNZ $F45E
  LD ($F5B1),A
  LD ($F5BB),A
  LD ($F5F5),A
  LD ($F602),A
  CPL
  LD ($F5AC),A
  LD ($F5C0),A
  LD ($F5F0),A
  LD ($F607),A
  LD A,I
  RRA
  JR C,$F4A3
  LD A,IXh
  LD ($F5D8),A
  LD ($F5CA),IY
  LD ($F5D2),IY
  EXX
  LD A,C
  EXX
  LD B,A
  LD A,C
  LD C,B
  LD D,$80
  EXX
  EX AF,AF'
  LD H,$9D
  POP BC
  LD IXh,$95
  LD SP,IX
  EX AF,AF'
  JP $F5A0
  LD A,IXh
  LD ($F61C),A
  LD ($F611),IY
  LD ($F618),IY
  LD A,C
  EX AF,AF'
  LD B,$9D
  EXX
  POP HL
  LD B,C
  LD IXh,$95
  LD SP,IX
  EX AF,AF'
  LD D,$80
  JP $F5E6

; Code block (provisional classification)
;
; Used by the routine at DrawSpriteToBuffer.
  LD DE,$F509
  LD ($F5E4),DE
  LD D,(HL)
  INC HL
  EX AF,AF'
  ADD A,(HL)
  LD ($F4F4),A
  LD ($F518),BC
  EXX
  LD A,C
  LD ($F51C),A
  EXX
  LD A,IXh
  LD ($F50A),A
  LD A,D
  RRCA
  RRCA
  RRCA
  RRCA
  ADC A,$01
  AND $07
; This entry point is used by the routine at F509.
  LD ($F51F),A
  INC HL
  LD ($F511),HL
  LD SP,$842C
  LD E,(HL)
  LD A,$00
  SUB (HL)
  LD ($F4F4),A
  EX AF,AF'
  INC HL
  LD A,(HL)
  INC HL
  PUSH HL
  LD H,(HL)
  LD L,A
  EX (SP),HL
  INC HL
  LD A,(HL)
  INC HL
  LD H,(HL)
  LD L,A
  JP DrawSpriteToBuffer_21

; Code block (provisional classification)
  LD H,$00
  EX DE,HL
  LD IXh,D
  LD IXl,E
; This entry point is used by the routine at DrawSpriteToBuffer.
  LD HL,$0000
  INC HL
  INC HL
  INC HL
  INC HL
  LD BC,$0000
  EXX
  LD C,$00
  EXX
  LD A,$00
  DEC A
  JR NZ,$F4E8
; This entry point is used by the routine at DrawSpriteToBuffer.
  LD SP,$0000
  RET

; Code block (provisional classification)
;
; Used by the routine at DrawSpriteToBuffer.
  INC HL
  LD E,(HL)
; This entry point is used by the routine at DrawSpriteToBuffer.
  EX AF,AF'
  LD D,A
  LD A,B
  ADD A,C
  SUB D
  DEC A
  RET M
  LD A,D
  ADD A,E
  SUB B
  DEC A
  RET M
  PUSH HL
  LD A,D
  ADD A,E
  SUB B
  SUB C
  JP P,$F53E
  XOR A
  LD L,A
  LD H,A
  LD A,I
  RRCA
  RRCA
  JR NC,$F549
  LD A,E
  SBC A,L
  LD L,A
  LD A,E
  SUB H
  LD E,A
  LD A,B
  SUB D
  JR NC,$F551
  XOR A
  NEG
  ADD A,E
  LD C,A
  LD B,$00
  LD A,L
  LD E,A
  LD D,$00
  LD A,$00
  ADD A,E
  JR NC,$F561
  INC D
  DJNZ $F55D
  LD E,A
  POP HL
  XOR A
  RET

; Code block (provisional classification)
;
; Used by the routine at DrawSpriteToBuffer.
  XOR A
  EXX
  ADD A,E
  LD E,A
  LD A,(DE)
  EXX
  LD E,(HL)
  INC HL
  EX DE,HL
  AND (HL)
  EX DE,HL
  EXX
  OR (HL)
  INC HL
  LD (DE),A
  INC E
  DJNZ $F56B
  LD B,C
  ADD HL,SP
  EXX
  ADD HL,SP
  LD A,C
  DJNZ $F568
  JR $F59B

; Code block (provisional classification)
;
; Used by the routine at DrawSpriteToBuffer.
  XOR A
  EXX
  ADD A,E
  LD E,A
  LD A,(DE)
  AND (HL)
  DEC HL
  EXX
  LD E,(HL)
  DEC HL
  EX DE,HL
  OR (HL)
  EX DE,HL
  EXX
  LD (DE),A
  INC E
  DJNZ $F586
  LD B,C
  ADD HL,SP
  EXX
  ADD HL,SP
  LD A,C
  DJNZ $F583
; This entry point is used by the routine at F567.
  EXX
  ADD A,E
  LD L,A
  JR $F5E3

; Code block (provisional classification)
;
; Used by the routine at F43C.
  EXX
  EX AF,AF'
  LD E,(HL)
  LD A,(DE)
  INC HL
  EXX
  POP DE
  LD L,A
  NOP
  NOP
  LD L,A
  OR $02
  AND E
  LD E,A
  LD A,L
  OR $01
  AND D
  LD D,A
  LD A,(BC)
  INC BC
  LD L,A
  NOP
  NOP
  LD L,A
  AND $01
  OR E
  LD E,A
  LD A,L
  AND $02
  OR D
  LD D,A
  PUSH DE
  INC SP
  EXX
  DJNZ $F5A2
  LD A,C
  LD BC,$0000
  ADD HL,BC
  LD B,A
  LD C,A
  EXX
  EX DE,HL
  LD HL,$0000
  ADD HL,BC
  LD B,H
  LD C,L
  LD HL,$0000
  ADD HL,SP
  LD SP,HL
  EX DE,HL
  EX AF,AF'
  DEC A
  JR NZ,$F5A0
; This entry point is used by the routine at F5E6.
  LD L,A
  ADD HL,SP
; This entry point is used by the routine at F582.
  JP $0000

; Code block (provisional classification)
;
; Used by the routine at F43C.
  EX AF,AF'
  EXX
  POP DE
  LD A,(HL)
  DEC HL
  LD C,A
  NOP
  NOP
  LD C,A
  OR $02
  AND E
  LD E,A
  LD A,C
  OR $01
  AND D
  LD D,A
  EXX
  LD E,(HL)
  LD A,(DE)
  DEC HL
  EXX
  LD C,A
  NOP
  NOP
  LD C,A
  AND $01
  OR E
  LD E,A
  LD A,C
  AND $02
  OR D
  LD D,A
  PUSH DE
  INC SP
  EXX
  DJNZ $F5E7
  LD A,C
  LD BC,$0000
  ADD HL,BC
  LD B,A
  LD C,A
  EXX
  LD DE,$0000
  ADD HL,DE
  LD DE,$0000
  EX DE,HL
  ADD HL,SP
  LD SP,HL
  EX DE,HL
  EXX
  EX AF,AF'
  DEC A
  JR NZ,$F5E6
  JR $F5E1

; Code block (provisional classification)
  LD HL,$0000
; This entry point is used by the routine at F6EE.
  CALL $F27C
  CALL $F247
; This entry point is used by the routine at RedrawChangedObjects.
  LD DE,$8400
; This entry point is used by the routine at F6EE.
  INC DE
  LD A,(DE)
  INC A
  JP Z,$F700
  JP M,$F635
  LD ($F653),A
  CALL $F6CE
  PUSH HL
  LD ($F62A),DE
  DEC DE
  INC DE
; This entry point is used by the routine at F6D9.
  LD A,(DE)
  INC A
  JR Z,$F629
  JP M,$F64A
  CP $00
  JR Z,$F64A
  CALL $F6CE
  PUSH HL
  POP IX
  LD ($F6A6),DE
  POP DE
  PUSH DE
  LD C,$00
  INC E
  INC E
  INC L
  INC L
  LD A,$02
  EX AF,AF'
  LD A,(HL)
  INC L
  ADD A,(HL)
  LD B,A
  LD A,(DE)
  INC E
  EX DE,HL
  SUB (HL)
  SUB B
  EX DE,HL
  JR NC,$F687
  EX DE,HL
  DEC L
  LD A,(HL)
  INC L
  ADD A,(HL)
  EX DE,HL
  LD B,A
  DEC L
  LD A,(HL)
  INC L
  SUB (HL)
  SUB B
  JR C,$F686
  INC C
  INC C
  INC E
  INC L
  LD A,C
  ADD A,A
  ADD A,C
  LD C,A
  EX AF,AF'
  DEC A
  JR NZ,$F66A
  LD A,(HL)
  INC L
  ADD A,(HL)
  LD B,A
  LD A,(DE)
  SUB B
  JR NC,$F6A5
  LD A,(DE)
  INC E
  EX DE,HL
  ADD A,(HL)
  LD B,A
  DEC E
  LD A,(DE)
  SUB B
  JR C,$F6A4
  INC C
  INC C
  LD DE,$0000
  LD B,$FF
  LD HL,$F7BE
  ADD HL,BC
  LD A,(HL)
  DEC A
  JR NZ,$F64A
  LD A,(DE)
  LD C,A
  LD HL,$8420
  LD A,(HL)
  CP B
  JR Z,$F6D9
  CP C
  JR Z,$F6EE
  INC HL
  JR $F6B7

; Unidentified data
  DEFB $01,$01,$02,$01,$01

; Code block (provisional classification)
;
; Used by the routine at F6CE.
  ADD HL,HL
  ADD HL,HL
  ADD HL,BC
  RET

; Unidentified data
  DEFB $01,$02,$02,$01

; Code block (provisional classification)
;
; Used by the routine at F629.
  LD BC,$8100
  DEC A
  ADD A,A
  LD H,$00
  LD L,A
  ADD HL,HL
  JR $F6C6

; Code block (provisional classification)
;
; Used by the routine at F629.
  LD (HL),C
  INC HL
  LD (HL),B
  LD A,C
  INC A
  LD ($F653),A
  POP AF
  PUSH IX
  LD ($F62A),DE
  LD DE,$8401
  JP $F64B

; Code block (provisional classification)
;
; Used by the routine at F629.
  LD HL,$8400
  INC HL
  LD A,(HL)
  CP B
  JP Z,$F635
  CP C
  JR NZ,$F6F1
  POP AF
  PUSH IX
  JP $F62C

; Code block (provisional classification)
;
; Used by the routine at F629.
  LD BC,($F23E)
  DEC C
  LD A,$BF
  SUB B
  CALL $22B0
  EX DE,HL
  LD HL,$9500
  LD B,$00
  EXX
  LD B,$00
  EXX
  LD A,$00
  LD C,A
  LDDR
  NOP
  ADD A,E
  LD E,A
  JR C,$F720
  DEC D
  LD A,D
  CPL
  AND $07
  JR NZ,$F730
  LD A,E
  SUB $20
  LD E,A
  JR C,$F730
  LD A,D
  ADD A,$08
  LD D,A
  EXX
  DJNZ $F714
  POP HL
  LD BC,PlayerRecord
  OR A
  SBC HL,BC
  ADD HL,BC
  JR NZ,$F742
  PUSH HL
  CALL PollControls
  POP HL
  SET 2,A
  JP RedrawChangedObjects_1

; Code block (provisional classification)
;
; Used by the routine at ProjectObjects.
  EX DE,HL
  DEC L
  LD (HL),A
  EX (SP),IX
  ADD A,(IX+$08)
  JR NC,$F75B
  LD A,(IX+$10)
  LD (IX+$08),A
  LD A,(IX+$11)
  LD (HL),A
  EX (SP),IX
  JP $F06D

; Code block (provisional classification)
;
; Used by the routine at InitialiseGame.
  JP $FBEE

; Code block (provisional classification)
;
; Used by the routine at InitialiseGame.
  JP $FB48

; Code block (provisional classification)
;
; Used by the routine at InitialiseGame.
  JP $FC43

; Code block (provisional classification)
;
; Used by the routines at GameLoop and TitleAndOptions.
  JP $FBAD

; Code block (provisional classification)
;
; Used by the routine at E0A5.
  JP $FB09

; Code block (provisional classification)
;
; Used by the routine at E0A5.
  JP $FC36

; Code block (provisional classification)
;
; Used by the routine at E1D6.
  JP SampledBeeperEffect

; Unidentified data
  DEFB $C3,$CC,$FA,$41,$F9,$F0,$F7,$3C
  DEFB $F9,$7F,$FE,$AE,$FD,$C7,$F9,$D9
  DEFB $F9,$A2,$FC,$01,$FD,$0F,$FD,$03
  DEFB $FE,$33,$FB,$04,$FF,$CD,$F8,$7E
  DEFB $F8,$CD,$F8,$84,$FE,$C3,$FD,$55
  DEFB $FA,$58,$FA,$A2,$FC,$06,$FD,$48
  DEFB $FD,$03,$FE,$33,$FB,$15,$FF,$00
  DEFB $00

; Code block (provisional classification)
;
; Used by the routine at TitleAndOptions.
  JP $FF90

; Code block (provisional classification)
;
; Used by the routine at EC55.
  JP $FF92

; Code block (provisional classification)
;
; Used by the routine at GameLoop.
  JP $FE49

; Code block (provisional classification)
;
; Used by the routine at CheckProgressionConditions.
  JP $FE24

; Code block (provisional classification)
;
; Used by the routine at EB49.
  JP $FFCB

; Unidentified data
  DEFB $82,$0C,$05,$82,$08,$02,$82,$C7
  DEFB $C8,$CD,$BB,$D8,$BC,$DD,$B7,$DE
  DEFB $B8,$DC,$B6,$D6,$BA,$01,$58,$20
  DEFB $77,$43,$9A,$F4,$5E,$2D,$5E,$E3
  DEFB $B4,$A4,$A7,$DA,$A7,$DC,$A3,$A2
  DEFB $0C,$C6,$9C,$95,$71,$A4,$A7,$D3
  DEFB $D4,$DC,$DE

; Code block (provisional classification)
  LD IY,$8160
  LD A,$08
  CALL $F9AE
  LD B,$03
  LD A,(IY+$1D)
  OR A
  JR Z,$F820
  LD A,(IY+$02)
  SUB D
  JR NC,$F809
  NEG
  CP $05
  JR NC,$F820
  LD A,(IY+$04)
  SUB E
  JR NC,$F815
  NEG
  CP $05
  JR NC,$F820
  LD A,(IY+$06)
  CP $40
  JR C,$F82E
  EXX
  LD DE,$0020
  ADD IY,DE
  EXX
  DJNZ $F7FB
; This entry point is used by the routine at FD0F.
  LD (IX+$17),$00
  RET
  CALL $F9A2
  LD B,$05
  JR Z,$F842
  LD HL,$FC2E
  DEC B
  LD A,(HL)
  OR A
  JR Z,$F842
  INC HL
  DJNZ $F839
  JR $F829
  LD C,B
  LD A,(IY+$01)
  CP $F3
  JR NZ,$F85C
  LD B,$04
  EX AF,AF'
  LD DE,$FC2E
  LD A,(DE)
  CALL $FBE1
  EX AF,AF'
  CP (HL)
  JR Z,$F829
  EX AF,AF'
  INC DE
  DJNZ $F850
  LD A,$04
  SUB C
  JR C,$F864
  LD ($FC37),A
  LD A,$06
  LD ($F887),A
  LD A,$34
  SUB (IY+$06)
  SRA A
  SRA A
  LD (IX+$18),A
  LD A,IYl
  LD (IX+$19),A
  LD (IY+$17),$00
  LD C,(IX+$19)
  LD B,$81
  PUSH BC
  POP IY
  LD A,$01
  DEC A
  RET Z
  LD ($F887),A
  DEC A
  JR Z,$F8B2
  SET 0,(IY+$00)
  DEC A
  JR NZ,$F8A8
  LD A,(IY+$01)
  LD (IY+$01),$00
  CP $F3
  JR NZ,$F8A8
  LD A,(IY+$1D)
  CALL $FE46
  LD A,(IX+$18)
  ADD A,(IY+$06)
  LD (IY+$06),A
  RET
  CALL $F9A2
  LD A,(IY+$1D)
  LD (HL),A
  XOR A
  LD (IX+$18),A
  LD (IX+$19),A
  LD (IY+$06),A
  LD (IY+$00),$88
  LD (IY+$1D),A
  JP $FC43

; Code block (provisional classification)
  LD C,(IX+$19)
  LD B,$81
  PUSH BC
  POP IY
  LD A,$01
  DEC A
  RET Z
  LD ($F8D6),A
  DEC A
  RET NZ
  LD A,(IX+$00)
  AND $60
  OR $99
  LD (IY+$00),A
  CALL $F9A2
  LD (IY+$1D),A
  LD (HL),$00
  CALL $FBE1
  LD A,(HL)
  LD (IY+$01),A
  CP $F3
  CALL Z,$FE45
  CALL ProjectObjects
  PUSH IY
  POP HL
  LD DE,$0010
  ADD HL,DE
  EX DE,HL
  LD HL,$FFF8
  ADD HL,DE
  LD BC,$0004
  LDIR
  LD E,(HL)
  INC L
  LD D,(HL)
  INC L
  LD (HL),E
  INC L
  LD (HL),D
  LD A,(IX+$17)
  LD (IY+$1A),$0E
  CP $08
  JR Z,$F926
  LD (IY+$1A),$0D
  LD (IX+$19),$00
  LD HL,$FC37
  LD (HL),$03
  EX DE,HL
  CALL $F9A2
  JR NZ,$F939
  EX DE,HL
  DEC (HL)
  JR NZ,$F92F
  JP $FC43

; Unidentified data
  DEFB $3E,$0C,$08,$18,$03

; Code block (provisional classification)
  LD A,$08
  EX AF,AF'
  CALL $F9A2
  JR Z,$F95C
  LD B,$03
  LD IY,$8160
  LD A,(IY+$1D)
  OR A
  JR Z,$F961
  LD DE,$0020
  ADD IY,DE
  DJNZ $F94F
  LD (IX+$17),$00
  RET
  EX AF,AF'
  CALL $F9AE
  LD (IY+$02),D
  LD (IY+$04),E
  LD (IY+$06),$30
  PUSH IY
  EX (SP),IX
  LD A,(HL)
  CALL $FBE1
  LD A,(HL)
  CALL DecodeObjectDimensions_0
  LD (IX+$03),D
  LD (IX+$05),E
  CALL $FACC
  POP IY
  JR NC,$F990
  XOR A
  LD (IX+$06),A
  LD (IY+$17),A
  RET
  PUSH IX
  POP HL
  CALL $E4A5
  JR Z,$F988
  LD A,$04
  LD ($F8D6),A
  LD A,IXl
  LD (IY+$19),A
; This entry point is used by the routines at F7F0 and F8CD.
  LD HL,$FC2E
; This entry point is used by the routine at FC36.
  LD A,($FC37)
  CALL $9CDF
  LD A,(HL)
  OR A
  RET

; Code block (provisional classification)
;
; Used by the routines at F7F0, F941 and FDC3.
  LD D,(IX+$02)
  LD E,(IX+$04)
  LD B,(IX+$00)
  BIT 5,B
  JR NZ,$F9BD
  NEG
  BIT 6,B
  JR Z,$F9C4
  ADD A,D
  LD D,A
  RET
  ADD A,E
  LD E,A
  RET

; Unidentified data
  DEFB $0E,$EC,$DD,$7E,$01,$06,$01,$FE
  DEFB $F4,$28,$02,$06,$03,$DD,$70,$1F
  DEFB $18,$02

; Code block (provisional classification)
  LD C,$08
  LD (IX+$1C),$01
  XOR A
  LD (IX+$15),A
  LD (IX+$16),C
  INC (IX+$06)
  INC (IX+$06)
  RET

; Unidentified data
  DEFB $CD,$01,$FA,$C0,$21,$E8,$03,$0E
  DEFB $28,$CD,$E6,$EF

; Code block (provisional classification)
;
; Used by the routine at FB33.
  LD A,(IX+$00)
  XOR $20
  LD (IX+$00),A
; This entry point is used by the routine at FB33.
  PUSH IX
  LD HL,$E418
  LD A,(HL)
  LD (HL),$C9
  LD HL,$0000
  LD ($F7AC),HL
  POP HL
  PUSH HL
  PUSH AF
  CALL $E2ED
  POP BC
  LD HL,$E418
  LD (HL),B
  EX AF,AF'
  POP DE
  PUSH DE
  OR A
  LD HL,($E4A1)
  SBC HL,DE
  EX AF,AF'
  JR Z,$FA35
  EX AF,AF'
  JR Z,$FA2F
  CALL $E4A0
  XOR A
  JR $FA32
  CALL $E4A0
  POP IX
  RET
  EX AF,AF'
  JR NZ,$FA2C
  LD HL,($F7AC)
  LD A,H
  OR L
  JR Z,$FA32
  LD A,(DE)
  LD ($FEE3),A
  LD A,D
  CP $81
  JR Z,$FA50
  LD DE,$0018
  ADD HL,DE
  LD (HL),$11
  JR $FA2C
  CALL $FEBE
  JR $FA2C

; Unidentified data
  DEFB $CD,$ED,$F9

; Code block (provisional classification)
  CALL $FA94
  RET NC
  NEG
  LD (IX+$16),A
  LD HL,$03E8
  LD C,$78
  CALL BeeperEffect
  LD A,(IX+$1C)
  LD B,$03
  CP $01
  JR Z,$FA91
  LD B,$08
  CP $03
  JR Z,$FA91
  LD A,(IX+$17)
  LD (IX+$17),$00
  LD (IX+$1F),$02
  CP $0E
  RET Z
  LD A,(IX+$01)
  CP $A6
  RET NZ
  LD (IX+$18),$14
  RET
  LD (IX+$1C),B
; This entry point is used by the routine at FB33.
  LD A,(IX+$16)
  BIT 7,A
  LD H,$00
  JR Z,$FA9E
  DEC H
  LD L,A
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  EX DE,HL
  LD L,(IX+$15)
  LD H,(IX+$06)
  PUSH AF
  PUSH HL
  OR A
  SBC HL,DE
  ADD A,(IX+$1C)
  CALL $FAC2
  LD A,H
  CP $20
  JR C,$FABE
  CALL $FACC
  POP HL
  POP BC
  RET NC
  LD A,B
  LD (IX+$16),A
  LD (IX+$15),L
  LD (IX+$06),H
  RET

; Code block (provisional classification)
;
; Used by the routines at F941, FA58, FB09, FE03 and FE84.
  PUSH IX
  POP DE
  LD HL,$8160
  LD A,(HL)
  OR A
  RET Z
  SBC HL,DE
  ADD HL,DE
  JR Z,$FAFD
  EX AF,AF'
  PUSH DE
  PUSH HL
  INC E
  INC L
  LD B,$02
  INC E
  INC L
  LD A,(DE)
  SUB (HL)
  JR NC,$FAE9
  NEG
  LD C,A
  INC E
  INC L
  LD A,(DE)
  ADD A,(HL)
  SUB C
  CCF
  JR NC,$FAF9
  DJNZ $FAE1
  INC E
  INC L
  CALL $E48B
  POP HL
  POP DE
  RET C
; This entry point is used by the routine at FE84.
  EX AF,AF'
  LD BC,$0010
  BIT 3,A
  JR Z,$FB06
  LD C,$20
  ADD HL,BC
  JR $FAD2

; Code block (provisional classification)
;
; Used by the routine at F76C.
  LD A,(IX+$17)
  CP $0D
  RET Z
  CP $0E
  RET Z
  CP $13
  RET Z
  BIT 4,(IX+$00)
  RET Z
  LD A,(IX+$06)
  CP $21
  RET C
  DEC (IX+$06)
  PUSH HL
  CALL $FACC
  POP HL
  JR NC,$FB2E
  INC (IX+$06)
  RET
  SET 0,(IX+$00)
  RET

; Code block (provisional classification)
  CALL $FA01
  CALL Z,$F9F9
  CALL $FA94
  RET NC
  NEG
  ADD A,(IX+$1C)
  LD (IX+$16),A
  JP $FA94

; Code block (provisional classification)
;
; Used by the routine at F763.
  LD IX,$8160
  LD A,(CurrentRoomId)
  LD ($FBBE),A
  LD C,A
  LD B,$01
  LD HL,$6A01
  LD A,(HL)
  CP C
  LD A,$0B
  JR NZ,$FB9A
  LD A,B
  EXX
  LD HL,$FC2E
  LD BC,$0004
  CPIR
  EXX
  LD A,$0B
  JR Z,$FB9A
  DEC HL
  LD A,(HL)
  CALL DecodeObjectDimensions
  LD (IX+$03),D
  LD (IX+$05),E
  LD DE,$001A
  ADD IX,DE
  EXX
  INC HL
  LD D,$03
  INC HL
  INC IX
  INC IX
  LD A,(HL)
  LD (IX-$1A),A
  DEC D
  JR NZ,$FB81
  LD (IX-$03),B
  LD (IX-$01),$02
  LD (IX-$20),$98
  LD A,$08
  CALL $9CDF
  INC B
  LD A,B
  CP $18
  JR C,$FB58
  CALL $FFAE
  LD IX,$8140
  JP $FE24

; Code block (provisional classification)
;
; Used by the routines at F769 and FBEE.
  LD IX,$8160
  LD B,$03
  LD A,(IX+$1D)
  OR A
  JR Z,$FBCF
  CALL $FBE1
  INC HL
  LD A,$00
  LD (HL),A
  INC HL
  LD A,(IX+$02)
  LD (HL),A
  INC HL
  LD A,(IX+$04)
  LD (HL),A
  INC HL
  LD A,(IX+$06)
  LD (HL),A
  LD D,$20
  LD (IX+$00),$00
  INC IX
  DEC D
  JR NZ,$FBD1
  LD (IX-$20),$88
  DJNZ $FBB3
  RET

; Code block (provisional classification)
;
; Used by the routines at F7F0, F8CD, F941, FBAD, FC36, FD8E and FE45.
  DEC A
  LD H,A
  ADD A,A
  ADD A,A
  ADD A,H
  ADD A,A
  ADD A,H
  LD HL,$6A00
  JP $9CDF

; Code block (provisional classification)
;
; Used by the routine at F760.
  CALL $FBAD
  LD HL,$6A06
  LD DE,$6A01
  LD B,$17
  PUSH BC
  LD BC,$0005
  LDIR
  LD B,$06
  INC HL
  INC DE
  DJNZ $FC01
  POP BC
  DJNZ $FBF9
  LD H,B
  LD L,B
  LD ($FC2E),HL
  LD ($FC30),HL
  LD ($9CDB),HL
  XOR A
  LD ($FC37),A
  LD HL,$72F8
  INC HL
  RES 7,(HL)
  INC HL
  LD A,(HL)
  OR A
  JR NZ,$FC1A
  LD HL,$D703
  LD B,$20
  LD (HL),A
  INC HL
  DJNZ $FC27
  JP $FE45

; Unidentified data
  DEFB $01,$02,$02,$01,$01,$0D,$19,$25

; Code block (provisional classification)
;
; Used by the routine at F76F.
  LD A,$00
  LD (HL),$00
  INC A
  CP $04
  JR C,$FC40
  XOR A
  LD ($FC37),A
; This entry point is used by the routines at F766, F7F0 and F8CD.
  LD HL,$FC32
  CALL $F9A5
  LD ($9455),A
  LD HL,$9417
  EXX
  LD B,$04
  LD HL,$FC2E
  PUSH HL
  LD A,(HL)
  OR A
  JR Z,$FC5E
  CALL $FBE1
  LD A,(HL)
  EX AF,AF'
  LD HL,$F076
  LD (HL),$C9
  EXX
  CALL ProjectObjects_8
  LD BC,$000D
  ADD HL,BC
  EXX
  LD (HL),$E1
  POP HL
  INC HL
  DJNZ $FC55
  LD HL,$940D
  CALL $FC85
  LD HL,$3004
  LD DE,$141C
  CALL $6F89
  LD HL,$8100
  LD ($F089),HL
  LD ($F6CF),HL
  DEC HL
  LD ($F101),HL
  LD HL,$5A40
  LD A,$03
  LD B,$07
  LD (HL),$05
  INC L
  DJNZ $FC96
  LD C,$19
  ADD HL,BC
  DEC A
  JR NZ,$FC94
  RET

; Code block (provisional classification)
  DEC (IX+$15)
  JR Z,$FCAC
  RES 0,(IX+$00)
  RET
  LD B,(IX+$16)
  LD A,B
  SRL A
  LD HL,$F7BD
  CALL $9CDF
  LD A,(HL)
  AND $7F
  LD (IX+$15),A
  CALL NextRandomNibble
  AND $01
  BIT 7,(HL)
  JR NZ,$FCC9
  OR $01
  XOR B
  LD (IX+$16),A
  LD HL,$F7C4
  CALL $9CDF
  LD A,(HL)
  LD (IX+$01),A
  RET

; Beeper effect with a mutable read pointer
;
; Uses pointer operand FCDC and writes its advanced value back at FCFC. The
; compared TAP differs here by one byte at entry.
SampledBeeperEffect:
  EXX
  LD C,$FF
  LD HL,$0000
  LD A,($5800)
  RRCA
  RRCA
  RRCA
SampledBeeperEffect_0:
  LD E,$06
SampledBeeperEffect_1:
  EX AF,AF'
  LD A,(HL)
  AND C
  INC A
  LD B,A
  INC HL
  EX AF,AF'
  OUT ($FE),A
  XOR $18
SampledBeeperEffect_2:
  DJNZ SampledBeeperEffect_2
  DEC E
  JR NZ,SampledBeeperEffect_1
  SRL C
  JR NZ,SampledBeeperEffect_0
  RES 5,H
  LD ($FCDC),HL
  EXX
  RET

; Unidentified data
  DEFB $21,$F9,$E1,$18,$03,$21,$24,$E2
  DEFB $3E,$20,$32,$FC,$E1,$E9

; Code block (provisional classification)
  LD A,(IX+$1F)
  CP $04
  JP Z,$F829
  LD A,(IX+$01)
  LD BC,$0006
  LD HL,$F7D2
  CPIR
  DEC HL
  LD C,$06
  ADD HL,BC
  LD E,(HL)
  ADD HL,BC
  LD D,(HL)
  PUSH DE
  ADD HL,BC
  LD E,(HL)
  ADD HL,BC
  LD D,(HL)
  EX DE,HL
  LD DE,$9F78
  LD C,$52
  LDIR
  POP HL
  LD C,$52
  LDIR
  LD HL,$9CDB
  INC (HL)
  LD (IX+$01),$AE
  LD BC,$0706
  JR $FD77

; Code block (provisional classification)
  LD HL,$0000
  LD IY,$9F78
  LD D,$52
  LD BC,$0000
  PUSH BC
  XOR A
  INC HL
  OR (HL)
  DJNZ $FD56
  LD C,A
  AND (IY+$00)
  LD (IY+$00),A
  LD A,C
  CPL
  OR (IY+$52)
  LD (IY+$52),A
  INC IY
  POP BC
  DEC D
  JR NZ,$FD54
  RES 5,H
  LD ($FD49),HL
  DEC C
  JR Z,$FD7C
; This entry point is used by the routine at FD0F.
  LD ($FD52),BC
  RET
  LD C,$06
  DJNZ $FD77
  LD DE,PlayerRecord
  PUSH IX
  POP HL
  SBC HL,DE
  JP Z,GameEntry
  JP $FE24

; Code block (provisional classification)
;
; Used by the routine at FDAE.
  LD DE,PlayerRecord
  OR A
  PUSH IX
  POP HL
  SBC HL,DE
  JR NZ,$FDBA
  LD A,($94FF)
  OR A
  JR Z,$FDB5
  CALL $FBE1
  LD DE,$0005
  ADD HL,DE
  LD A,(HL)
  DEC A
  JP M,$FDB5
  LD (HL),A
  JR $FDBA

; Code block (provisional classification)
  LD HL,$815D
  LD A,(HL)
  OR A
  JR Z,$FD8E
; This entry point is used by the routine at FD8E.
  LD (IX+$17),$00
  RET

; Code block (provisional classification)
;
; Used by the routine at FD8E.
  LD (IX+$18),$05
  LD HL,$815D
  INC (HL)
  RET

; Code block (provisional classification)
  LD A,(IX+$18)
  DEC A
  RET M
  LD (IX+$18),A
  RET NZ
  CALL $FE49
  LD A,$0A
  CALL $F9AE
  LD A,(IX+$00)
  LD IX,$8140
  LD (IX+$02),D
  LD (IX+$04),E
  LD (IX+$06),$32
  LD (IX+$17),$12
  AND $F9
  LD (IX+$00),A
  LD (IX+$01),$AD
  CALL ProjectObjects
  LD A,(IX+$08)
  LD (IX+$10),A
  LD A,(IX+$0A)
  LD (IX+$12),A
  JR $FE18

; Code block (provisional classification)
  PUSH IX
  POP HL
  LD A,$08
  BIT 5,(HL)
  JR NZ,$FE0E
  NEG
  BIT 6,(HL)
  JR NZ,$FE14
  INC L
  INC L
  INC L
  INC L
  ADD A,(HL)
  LD (HL),A
; This entry point is used by the routine at FDC3.
  CALL $FACC
  JR C,$FE25
  PUSH IX
  POP HL
  CALL $E4A5
  RET NZ
; This entry point is used by the routines at F7B7, FB48 and FD48.
  OR A
  LD D,$00
  LD (IX+$01),D
  LD (IX+$06),$1E
  LD (IX+$07),$01
  LD (IX+$17),D
  LD (IX+$1D),D
  RET NC
  INC L
  LD A,(HL)
  DEC A
  CP $A4
  RET NC
  LD E,$17
  ADD HL,DE
  LD (HL),$11
  RET

; Code block (provisional classification)
;
; Used by the routines at F8CD and FBEE.
  XOR A
; This entry point is used by the routine at F7F0.
  LD ($94FF),A
; This entry point is used by the routines at F7B4 and FDC3.
  LD A,($94FF)
  OR A
  JR Z,$FE57
  CALL $FBE1
  LD BC,$0005
  ADD HL,BC
  LD A,(HL)
  LD L,A
  ADD A,L
  ADD A,L
  LD HL,$B0F6
  CALL $9CDF
  LD D,$53
  LD A,$03
  LD BC,$0003
  PUSH HL
  LD E,$89
  LDIR
  POP HL
  INC D
  DEC A
  JR NZ,$FE64
  LD A,($5800)
  OR $07
  LD H,A
  LD L,A
  LD ($5A89),HL
  LD ($5A8A),HL
  RET

; Code block (provisional classification)
  LD (IX+$19),$05
  RET

; Code block (provisional classification)
  LD A,(IX+$19)
  DEC A
  RET M
  LD (IX+$19),A
  RET NZ
  PUSH IX
  POP HL
  LD A,(HL)
  LD ($FEE3),A
  INC L
  INC L
  BIT 6,A
  JR NZ,$FE9C
  INC L
  INC L
  BIT 5,A
  LD A,$09
  JR NZ,$FEA4
  NEG
  LD B,(HL)
  ADD A,(HL)
  PUSH HL
  LD (HL),A
  PUSH BC
  CALL $FACC
  JR NC,$FEB9
  DEC SP
  DEC SP
  INC L
  LD A,(HL)
  DEC L
  CP $A4
  JP NC,$FAFC
  POP BC
  POP BC
  LD A,B
  POP BC
  LD (BC),A
  RET NC
; This entry point is used by the routine at F9F9.
  PUSH HL
  POP IX
  LD DE,PlayerRecord
  OR A
  SBC HL,DE
  LD A,(IX+$14)
  LD C,$E0
  JR Z,$FED0
  LD C,$F8
  LD B,A
  DEC B
  XOR B
  AND C
  XOR B
  LD (IX+$14),A
  JR NZ,$FEDF
  LD (IX+$18),$11
  RET
  LD A,(IX+$00)
  XOR $00
  RLCA
  RLCA
  JR C,$FEF3
  LD B,$10
  RLCA
  JR C,$FEEF
  LD B,$01
  LD (IX+$18),B
  RET
  RLCA
  LD A,$02
  JR NC,$FEF9
  INC A
  BIT 6,(IX+$00)
  JR Z,$FF01
  XOR $01
  LD B,A
  JR $FEEF

; Unidentified data
  DEFB $DD,$36,$19,$12,$DD,$7E,$1D,$CD
  DEFB $E1,$FB,$23,$36,$00,$DD,$36,$07
  DEFB $0A,$DD,$7E,$19,$3D,$FA,$24,$FE
  DEFB $F5,$FE,$0E,$20,$21,$3E,$24,$DD
  DEFB $77,$03,$DD,$77,$05,$CD,$CC,$FA
  DEFB $30,$14,$3B,$3B,$2C,$7E,$2D,$FE
  DEFB $A4,$D2,$FC,$FA,$01,$18,$00,$09
  DEFB $36,$11,$ED,$42,$18,$F3,$3E,$0A
  DEFB $DD,$77,$03,$DD,$77,$05,$3E,$09
  DEFB $DD,$E5,$DD,$46,$02,$DD,$4E,$04
  DEFB $C5,$C6,$20,$DD,$E5,$E1,$F5,$77
  DEFB $CD,$ED,$E2,$C4,$A0,$E4,$F1,$C1
  DEFB $DD,$E1,$DD,$70,$02,$DD,$71,$04
  DEFB $F2,$4C,$FF,$F1,$DD,$77,$19,$21
  DEFB $7E,$FF,$CD,$DF,$9C,$7E,$DD,$77
  DEFB $01,$C9,$CF,$AC,$AC,$AC,$AA,$AA
  DEFB $AA,$AB,$AB,$AB,$AB,$AA,$AA,$AA
  DEFB $AA,$A6,$A6,$A6

; Code block (provisional classification)
;
; Used by the routine at F7AE.
  LD A,$30
; This entry point is used by the routine at F7B1.
  LD HL,$5AFF
  LD DE,$5AFE
  LD BC,$02FF
  LD (HL),A
  CP $07
  RRCA
  RRCA
  RRCA
  OUT ($FE),A
  LDDR
  RET Z
  DEC HL
  DEC DE
  LD B,$18
  LD (HL),C
  LDDR
  RET

; Code block (provisional classification)
;
; Used by the routine at FB48.
  LD A,(CurrentRoomId)
  LD B,A
  RRCA
  RRCA
  RRCA
  AND $1F
  LD HL,$D703
  CALL $9CDF
  LD A,B
  AND $07
  LD B,A
  INC B
  LD A,$80
  RLCA
  DJNZ $FFC4
  OR (HL)
  CP (HL)
  LD (HL),A
  RET Z
; This entry point is used by the routine at F7BA.
  LD HL,$9CDC
  INC (HL)
  CALL $FFD8
  LD ($D5BE),HL
  LD HL,$9CDB
  LD C,(HL)
  LD H,B
  LD L,C
  ADD HL,HL
  ADD HL,BC
  ADD HL,HL
  ADD HL,HL
  ADD HL,HL
  ADD HL,BC
  ADD HL,HL
  ADD HL,HL
  LD A,H
  LD L,$22
  SUB $0A
  INC L
  JR NC,$FFE6
  ADD A,$2D
  LD H,A
  LD ($D5BA),HL
  RET

; Unidentified data
  DEFB $36,$30,$2C,$10,$FB,$0E,$10,$09
  DEFB $3D,$20,$F3,$C9,$E0,$C9


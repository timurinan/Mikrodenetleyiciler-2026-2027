
_init:

;Uygulama27.c,19 :: 		init(){
;Uygulama27.c,20 :: 		TRISB=0;
	CLRF       TRISB+0
;Uygulama27.c,21 :: 		PORTB=0;
	CLRF       PORTB+0
;Uygulama27.c,23 :: 		Lcd_Init();
	CALL       _Lcd_Init+0
;Uygulama27.c,24 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Uygulama27.c,25 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);
	MOVLW      12
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Uygulama27.c,27 :: 		}
L_end_init:
	RETURN
; end of _init

_main:

;Uygulama27.c,29 :: 		void main(){
;Uygulama27.c,31 :: 		init();
	CALL       _init+0
;Uygulama27.c,33 :: 		Lcd_Out(1,5,txt);
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      5
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _txt+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Uygulama27.c,34 :: 		Lcd_Out(2,7,txt2);
	MOVLW      2
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      7
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _txt2+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Uygulama27.c,36 :: 		while(1){
L_main0:
;Uygulama27.c,37 :: 		}
	GOTO       L_main0
;Uygulama27.c,39 :: 		}
L_end_main:
	GOTO       $+0
; end of _main

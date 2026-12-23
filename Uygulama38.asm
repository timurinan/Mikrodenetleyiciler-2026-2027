
_init:

;Uygulama38.c,20 :: 		void init() {
;Uygulama38.c,21 :: 		ADCON1 = 0x8E; // Duruma göre sað hizalý (ADFM=1) kontrol edin
	MOVLW      142
	MOVWF      ADCON1+0
;Uygulama38.c,22 :: 		ADCON0 = 0x45;
	MOVLW      69
	MOVWF      ADCON0+0
;Uygulama38.c,23 :: 		TRISB = 0;
	CLRF       TRISB+0
;Uygulama38.c,24 :: 		PORTB = 0;
	CLRF       PORTB+0
;Uygulama38.c,25 :: 		TRISD = 0;
	CLRF       TRISD+0
;Uygulama38.c,26 :: 		Lcd_Init();
	CALL       _Lcd_Init+0
;Uygulama38.c,27 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Uygulama38.c,28 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);
	MOVLW      12
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Uygulama38.c,29 :: 		}
L_end_init:
	RETURN
; end of _init

_main:

;Uygulama38.c,31 :: 		void main() {
;Uygulama38.c,32 :: 		init();
	CALL       _init+0
;Uygulama38.c,33 :: 		Delay_ms(1000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_main0:
	DECFSZ     R13+0, 1
	GOTO       L_main0
	DECFSZ     R12+0, 1
	GOTO       L_main0
	DECFSZ     R11+0, 1
	GOTO       L_main0
	NOP
	NOP
;Uygulama38.c,34 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Uygulama38.c,35 :: 		while (1) {
L_main1:
;Uygulama38.c,36 :: 		adc_val = ADC_Read(0);
	CLRF       FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      _adc_val+0
	MOVF       R0+1, 0
	MOVWF      _adc_val+1
;Uygulama38.c,39 :: 		if (adc_val <= 622) {
	MOVF       R0+1, 0
	SUBLW      2
	BTFSS      STATUS+0, 2
	GOTO       L__main10
	MOVF       R0+0, 0
	SUBLW      110
L__main10:
	BTFSS      STATUS+0, 0
	GOTO       L_main3
;Uygulama38.c,40 :: 		lux = 1000;
	MOVLW      232
	MOVWF      _lux+0
	MOVLW      3
	MOVWF      _lux+1
	CLRF       _lux+2
	CLRF       _lux+3
;Uygulama38.c,41 :: 		} else if (adc_val >= 1023) {
	GOTO       L_main4
L_main3:
	MOVLW      3
	SUBWF      _adc_val+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main11
	MOVLW      255
	SUBWF      _adc_val+0, 0
L__main11:
	BTFSS      STATUS+0, 0
	GOTO       L_main5
;Uygulama38.c,42 :: 		lux = 0;
	CLRF       _lux+0
	CLRF       _lux+1
	CLRF       _lux+2
	CLRF       _lux+3
;Uygulama38.c,43 :: 		} else {
	GOTO       L_main6
L_main5:
;Uygulama38.c,44 :: 		lux = ((unsigned long)(1023 - adc_val) * 1000UL) / 401UL;
	MOVF       _adc_val+0, 0
	SUBLW      255
	MOVWF      R0+0
	MOVF       _adc_val+1, 0
	BTFSS      STATUS+0, 0
	ADDLW      1
	SUBLW      3
	MOVWF      R0+1
	MOVLW      0
	MOVWF      R0+2
	MOVWF      R0+3
	MOVLW      232
	MOVWF      R4+0
	MOVLW      3
	MOVWF      R4+1
	MOVLW      0
	MOVWF      R4+2
	MOVLW      0
	MOVWF      R4+3
	CALL       _Mul_32x32_U+0
	MOVLW      145
	MOVWF      R4+0
	MOVLW      1
	MOVWF      R4+1
	MOVLW      0
	MOVWF      R4+2
	MOVLW      0
	MOVWF      R4+3
	CALL       _Div_32x32_U+0
	MOVF       R0+0, 0
	MOVWF      _lux+0
	MOVF       R0+1, 0
	MOVWF      _lux+1
	MOVF       R0+2, 0
	MOVWF      _lux+2
	MOVF       R0+3, 0
	MOVWF      _lux+3
;Uygulama38.c,45 :: 		}
L_main6:
L_main4:
;Uygulama38.c,47 :: 		IntToStr((int)lux, dc_val);
	MOVF       _lux+0, 0
	MOVWF      FARG_IntToStr_input+0
	MOVF       _lux+1, 0
	MOVWF      FARG_IntToStr_input+1
	MOVLW      _dc_val+0
	MOVWF      FARG_IntToStr_output+0
	CALL       _IntToStr+0
;Uygulama38.c,48 :: 		strcat(dc_val, " lux");
	MOVLW      _dc_val+0
	MOVWF      FARG_strcat_to+0
	MOVLW      ?lstr1_Uygulama38+0
	MOVWF      FARG_strcat_from+0
	CALL       _strcat+0
;Uygulama38.c,49 :: 		Lcd_Out(1, 1, dc_val);
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _dc_val+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Uygulama38.c,50 :: 		Delay_ms(1000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_main7:
	DECFSZ     R13+0, 1
	GOTO       L_main7
	DECFSZ     R12+0, 1
	GOTO       L_main7
	DECFSZ     R11+0, 1
	GOTO       L_main7
	NOP
	NOP
;Uygulama38.c,51 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Uygulama38.c,52 :: 		}
	GOTO       L_main1
;Uygulama38.c,53 :: 		}
L_end_main:
	GOTO       $+0
; end of _main

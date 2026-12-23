
_init:

;Uygulama40.c,19 :: 		init(){
;Uygulama40.c,20 :: 		ADCON1=0X4E;// ADFM=0(LEFT JUSTIFIED),ADCS2=1,
	MOVLW      78
	MOVWF      ADCON1+0
;Uygulama40.c,22 :: 		ADCON0=0X45;//ADCS1=0,ADCS1=1,16 tOSC SEÇÝLDÝ.,CHS2:CHS0=0 KANAL aN0 SEÇÝLDÝ
	MOVLW      69
	MOVWF      ADCON0+0
;Uygulama40.c,23 :: 		trisb=0;
	CLRF       TRISB+0
;Uygulama40.c,24 :: 		portb=0;
	CLRF       PORTB+0
;Uygulama40.c,25 :: 		trisd=0;
	CLRF       TRISD+0
;Uygulama40.c,26 :: 		Lcd_Init();                        // Initialize LCD
	CALL       _Lcd_Init+0
;Uygulama40.c,27 :: 		Lcd_Cmd(_LCD_CLEAR);               // Clear display
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Uygulama40.c,28 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);          // Cursor off
	MOVLW      12
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Uygulama40.c,30 :: 		}
L_end_init:
	RETURN
; end of _init

_main:

;Uygulama40.c,31 :: 		void main() {
;Uygulama40.c,32 :: 		init();
	CALL       _init+0
;Uygulama40.c,33 :: 		Delay_ms(1000);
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
;Uygulama40.c,34 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Uygulama40.c,35 :: 		while(1){
L_main1:
;Uygulama40.c,36 :: 		adc_val = ADC_Read(0);
	CLRF       FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      32
	MOVF       R0+1, 0
	MOVWF      33
;Uygulama40.c,37 :: 		if (adc_val <= 558) {
	MOVF       R0+1, 0
	SUBLW      2
	BTFSS      STATUS+0, 2
	GOTO       L__main10
	MOVF       R0+0, 0
	SUBLW      46
L__main10:
	BTFSS      STATUS+0, 0
	GOTO       L_main3
;Uygulama40.c,38 :: 		adc_degeri = 0.0;
	CLRF       34
	CLRF       35
	CLRF       36
	CLRF       37
;Uygulama40.c,39 :: 		} else if (adc_val >= 572) {
	GOTO       L_main4
L_main3:
	MOVLW      2
	SUBWF      33, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main11
	MOVLW      60
	SUBWF      32, 0
L__main11:
	BTFSS      STATUS+0, 0
	GOTO       L_main5
;Uygulama40.c,40 :: 		adc_degeri = 1000.0;
	MOVLW      0
	MOVWF      34
	MOVLW      0
	MOVWF      35
	MOVLW      122
	MOVWF      36
	MOVLW      136
	MOVWF      37
;Uygulama40.c,41 :: 		} else {
	GOTO       L_main6
L_main5:
;Uygulama40.c,42 :: 		adc_degeri = ((float)(adc_val - 558) * 1000.0) / 14.0;
	MOVLW      46
	SUBWF      32, 0
	MOVWF      R0+0
	MOVLW      2
	BTFSS      STATUS+0, 0
	ADDLW      1
	SUBWF      33, 0
	MOVWF      R0+1
	CALL       _word2double+0
	MOVLW      0
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVLW      122
	MOVWF      R4+2
	MOVLW      136
	MOVWF      R4+3
	CALL       _Mul_32x32_FP+0
	MOVLW      0
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVLW      96
	MOVWF      R4+2
	MOVLW      130
	MOVWF      R4+3
	CALL       _Div_32x32_FP+0
	MOVF       R0+0, 0
	MOVWF      34
	MOVF       R0+1, 0
	MOVWF      35
	MOVF       R0+2, 0
	MOVWF      36
	MOVF       R0+3, 0
	MOVWF      37
;Uygulama40.c,43 :: 		}
L_main6:
L_main4:
;Uygulama40.c,44 :: 		IntToStr((int)adc_degeri, dc_val); // 0..1000 N tam sayý olarak stringe çevrilir
	MOVF       34, 0
	MOVWF      R0+0
	MOVF       35, 0
	MOVWF      R0+1
	MOVF       36, 0
	MOVWF      R0+2
	MOVF       37, 0
	MOVWF      R0+3
	CALL       _double2int+0
	MOVF       R0+0, 0
	MOVWF      FARG_IntToStr_input+0
	MOVF       R0+1, 0
	MOVWF      FARG_IntToStr_input+1
	MOVLW      _dc_val+0
	MOVWF      FARG_IntToStr_output+0
	CALL       _IntToStr+0
;Uygulama40.c,45 :: 		strcat(dc_val," N"); // strcat komutu ile iki string birleþtiriliyor.
	MOVLW      _dc_val+0
	MOVWF      FARG_strcat_to+0
	MOVLW      ?lstr1_Uygulama40+0
	MOVWF      FARG_strcat_from+0
	CALL       _strcat+0
;Uygulama40.c,46 :: 		Lcd_Out(1,1,dc_val);// LCD nin 1 satýr 1. sütunundan itibaren yazdýr.
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _dc_val+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Uygulama40.c,47 :: 		Delay_ms(1000);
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
;Uygulama40.c,48 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Uygulama40.c,49 :: 		}
	GOTO       L_main1
;Uygulama40.c,50 :: 		}
L_end_main:
	GOTO       $+0
; end of _main

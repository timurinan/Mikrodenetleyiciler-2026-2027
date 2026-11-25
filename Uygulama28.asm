
_init:

;Uygulama28.c,21 :: 		init(){
;Uygulama28.c,23 :: 		ADCON1=0X4E;//adresh, adresl seçimi, kanal seçimi
	MOVLW      78
	MOVWF      ADCON1+0
;Uygulama28.c,24 :: 		ADCON0=0X45;//örnekleme frekansý ve analog pinlerin durumlanýrýnýn ayarlanmasý, go/done vb.
	MOVLW      69
	MOVWF      ADCON0+0
;Uygulama28.c,26 :: 		TRISB=0;
	CLRF       TRISB+0
;Uygulama28.c,27 :: 		PORTB=0;
	CLRF       PORTB+0
;Uygulama28.c,29 :: 		Lcd_Init();
	CALL       _Lcd_Init+0
;Uygulama28.c,30 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Uygulama28.c,31 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);
	MOVLW      12
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Uygulama28.c,32 :: 		}
L_end_init:
	RETURN
; end of _init

_main:

;Uygulama28.c,34 :: 		void main() {
;Uygulama28.c,35 :: 		init();
	CALL       _init+0
;Uygulama28.c,36 :: 		Delay_ms(500);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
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
;Uygulama28.c,37 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Uygulama28.c,38 :: 		carpan=5000/1024;
	MOVLW      0
	MOVWF      _carpan+0
	MOVLW      0
	MOVWF      _carpan+1
	MOVLW      0
	MOVWF      _carpan+2
	MOVLW      129
	MOVWF      _carpan+3
;Uygulama28.c,39 :: 		while(1){
L_main1:
;Uygulama28.c,40 :: 		adc_deger=ADC_Read(0);  //adc degerini oku (0-1024)
	CLRF       FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	MOVF       R0+0, 0
	MOVWF      _adc_deger+0
	MOVF       R0+1, 0
	MOVWF      _adc_deger+1
;Uygulama28.c,41 :: 		adc_mv=adc_deger*carpan; // mv karþýlýðýný bul...
	CALL       _word2double+0
	MOVF       _carpan+0, 0
	MOVWF      R4+0
	MOVF       _carpan+1, 0
	MOVWF      R4+1
	MOVF       _carpan+2, 0
	MOVWF      R4+2
	MOVF       _carpan+3, 0
	MOVWF      R4+3
	CALL       _Mul_32x32_FP+0
	MOVF       R0+0, 0
	MOVWF      _adc_mv+0
	MOVF       R0+1, 0
	MOVWF      _adc_mv+1
	MOVF       R0+2, 0
	MOVWF      _adc_mv+2
	MOVF       R0+3, 0
	MOVWF      _adc_mv+3
;Uygulama28.c,42 :: 		FloatToStr(adc_mv,adc_str); //mv karþýlýðýný string e çevir...
	MOVF       R0+0, 0
	MOVWF      FARG_FloatToStr_fnum+0
	MOVF       R0+1, 0
	MOVWF      FARG_FloatToStr_fnum+1
	MOVF       R0+2, 0
	MOVWF      FARG_FloatToStr_fnum+2
	MOVF       R0+3, 0
	MOVWF      FARG_FloatToStr_fnum+3
	MOVLW      _adc_str+0
	MOVWF      FARG_FloatToStr_str+0
	CALL       _FloatToStr+0
;Uygulama28.c,43 :: 		strcat(adc_str, " mv"); //mv deðeri ile mv ifadesini birbirine ekle...
	MOVLW      _adc_str+0
	MOVWF      FARG_strcat_to+0
	MOVLW      ?lstr1_Uygulama28+0
	MOVWF      FARG_strcat_from+0
	CALL       _strcat+0
;Uygulama28.c,44 :: 		Lcd_Out(1,1, adc_str);
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      _adc_str+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;Uygulama28.c,45 :: 		Delay_ms(500);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main3:
	DECFSZ     R13+0, 1
	GOTO       L_main3
	DECFSZ     R12+0, 1
	GOTO       L_main3
	DECFSZ     R11+0, 1
	GOTO       L_main3
	NOP
	NOP
;Uygulama28.c,46 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;Uygulama28.c,47 :: 		}
	GOTO       L_main1
;Uygulama28.c,48 :: 		}
L_end_main:
	GOTO       $+0
; end of _main

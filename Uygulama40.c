float adc_degeri absolute 0x22;
unsigned int adc_val absolute 0x20;
char dc_val[16];
// LCD module connections
sbit LCD_RS at RB4_bit;
sbit LCD_EN at RB5_bit;
sbit LCD_D4 at RB0_bit;
sbit LCD_D5 at RB1_bit;
sbit LCD_D6 at RB2_bit;
sbit LCD_D7 at RB3_bit;

sbit LCD_RS_Direction at TRISB4_bit;
sbit LCD_EN_Direction at TRISB5_bit;
sbit LCD_D4_Direction at TRISB0_bit;
sbit LCD_D5_Direction at TRISB1_bit;
sbit LCD_D6_Direction at TRISB2_bit;
sbit LCD_D7_Direction at TRISB3_bit;

 init(){
 ADCON1=0X4E;// ADFM=0(LEFT JUSTIFIED),ADCS2=1,
                //PCFG3:PCFG0=1110 AN0 ANALOG  DÝÐERLERÝ SAYISAL
 ADCON0=0X45;//ADCS1=0,ADCS1=1,16 tOSC SEÇÝLDÝ.,CHS2:CHS0=0 KANAL aN0 SEÇÝLDÝ
 trisb=0;
 portb=0;
 trisd=0;
 Lcd_Init();                        // Initialize LCD
 Lcd_Cmd(_LCD_CLEAR);               // Clear display
 Lcd_Cmd(_LCD_CURSOR_OFF);          // Cursor off

}
void main() {
 init();
 Delay_ms(1000);
 Lcd_Cmd(_LCD_CLEAR);
 while(1){
  adc_val = ADC_Read(0);
if (adc_val <= 558) {
    adc_degeri = 0.0;
  } else if (adc_val >= 572) {
    adc_degeri = 1000.0;
  } else {
    adc_degeri = ((float)(adc_val - 558) * 1000.0) / 14.0;
  }
  IntToStr((int)adc_degeri, dc_val); // 0..1000 N tam sayý olarak stringe çevrilir
  strcat(dc_val," N"); // strcat komutu ile iki string birleþtiriliyor.
  Lcd_Out(1,1,dc_val);// LCD nin 1 satýr 1. sütunundan itibaren yazdýr.
  Delay_ms(1000);
  Lcd_Cmd(_LCD_CLEAR);
 }
}


#line 1 "C:/Users/PC/Desktop/Mikrodenetleyiciler-DersOrnekleri_2026_2027/Uygulama28.c"

 sbit LCD_EN at RB7_bit;
 sbit LCD_RS at RB6_bit;
 sbit LCD_D4 at RB0_bit;
 sbit LCD_D5 at RB1_bit;
 sbit LCD_D6 at RB2_bit;
 sbit LCD_D7 at RB3_bit;

 sbit LCD_RS_Direction at TRISB6_bit;
 sbit LCD_EN_Direction at TRISB7_bit;
 sbit LCD_D4_Direction at TRISB0_bit;
 sbit LCD_D5_Direction at TRISB1_bit;
 sbit LCD_D6_Direction at TRISB2_bit;
 sbit LCD_D7_Direction at TRISB3_bit;

 unsigned int adc_deger;
 float carpan;
 float adc_mv;
 unsigned char adc_str[16];

 init(){

 ADCON1=0X4E;
 ADCON0=0X45;

 TRISB=0;
 PORTB=0;

 Lcd_Init();
 Lcd_Cmd(_LCD_CLEAR);
 Lcd_Cmd(_LCD_CURSOR_OFF);
 }

void main() {
 init();
 Delay_ms(500);
 Lcd_Cmd(_LCD_CLEAR);
 carpan=5000/1024;
 while(1){
 adc_deger=ADC_Read(0);
 adc_mv=adc_deger*carpan;
 FloatToStr(adc_mv,adc_str);
 strcat(adc_str, " mv");
 Lcd_Out(1,1, adc_str);
 Delay_ms(500);
 Lcd_Cmd(_LCD_CLEAR);
 }
}

 //Baðlantý tanýmlarý
    sbit LCD_EN at RB7_bit;
    sbit LCD_RS at RB6_bit;
    sbit LCD_D4 at RB0_bit;
    sbit LCD_D5 at RB1_bit;
    sbit LCD_D6 at RB2_bit;
    sbit LCD_D7 at RB3_bit;
    //Baðlantý yönleri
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
    
    ADCON1=0X4E;//adresh, adresl seçimi, kanal seçimi
    ADCON0=0X45;//örnekleme frekansý ve analog pinlerin durumlanýrýnýn ayarlanmasý, go/done vb.
    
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
    adc_deger=ADC_Read(0);  //adc degerini oku (0-1024)
    adc_mv=adc_deger*carpan; // mv karþýlýðýný bul...
    FloatToStr(adc_mv,adc_str); //mv karþýlýðýný string e çevir...
    strcat(adc_str, " mv"); //mv deðeri ile mv ifadesini birbirine ekle...
    Lcd_Out(1,1, adc_str);
    Delay_ms(500);
    Lcd_Cmd(_LCD_CLEAR);
    }
}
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
    
    char txt[]="Merhaba";
    char txt2[]="LCD";
    
    init(){
    TRISB=0;
    PORTB=0;
    
    Lcd_Init();
    Lcd_Cmd(_LCD_CLEAR);
    Lcd_Cmd(_LCD_CURSOR_OFF);
    
    }
    
     void main(){
     
     init();
     
     Lcd_Out(1,5,txt);
     Lcd_Out(2,7,txt2);
     
     while(1){
     }
     
     }
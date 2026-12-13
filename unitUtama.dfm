object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  OnResize = FormResize
  object btnSelamatDatang: TButton
    Left = 252
    Top = 188
    Width = 120
    Height = 30
    Caption = 'Selamat Datang'
    TabOrder = 0
    OnClick = btnSelamatDatangClick
  end
  object btnKeluar: TButton
    Left = 272
    Top = 234
    Width = 80
    Height = 30
    Caption = 'Keluar'
    TabOrder = 1
    OnClick = btnKeluarClick
  end
end

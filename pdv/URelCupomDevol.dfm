object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 832
  ClientWidth = 1088
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object RLReport1: TRLReport
    Left = 8
    Top = 32
    Width = 794
    Height = 1123
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    object RLBand3: TRLBand
      Left = 38
      Top = 38
      Width = 718
      Height = 44
      BandType = btHeader
      object RLLabel1: TRLLabel
        Left = 0
        Top = 0
        Width = 718
        Height = 14
        Align = faTop
        Alignment = taCenter
        Caption = 'MAC Ferragens & Acess'#243'rios'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tw Cen MT Condensed Extra Bold'
        Font.Style = []
        ParentFont = False
      end
      object RLLabel11: TRLLabel
        Left = 0
        Top = 14
        Width = 718
        Height = 13
        Align = faTop
        Alignment = taCenter
        Caption = 'CNPJ: 99.999.999/9999-99'
        Visible = False
      end
      object RLLabel27: TRLLabel
        Left = 0
        Top = 27
        Width = 718
        Height = 13
        Align = faClientTop
        Alignment = taCenter
        AutoSize = False
        Caption = 'Documento sem valor fiscal'
      end
    end
  end
end

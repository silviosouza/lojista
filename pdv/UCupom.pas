unit UCupom;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, RLReport, RLRichText, ACBrBarCode, RLPrinters;

type
  TFCupom = class(TForm)
    RLReport1: TRLReport;
    RLBand1: TRLBand;
    RLLabel2: TRLLabel;
    RLLabel3: TRLLabel;
    RLLabel4: TRLLabel;
    RLLabel5: TRLLabel;
    RLLabel9: TRLLabel;
    RLBand3: TRLBand;
    RLLabel1: TRLLabel;
    RLLabel11: TRLLabel;
    RLLabel27: TRLLabel;
    RLBand4: TRLBand;
    RLDBText1: TRLDBText;
    RLDBText2: TRLDBText;
    RLDBText3: TRLDBText;
    RLDBText4: TRLDBText;
    RLLabel8: TRLLabel;
    RLDBText5: TRLDBText;
    RLBand5: TRLBand;
    RLLabel10: TRLLabel;
    RLLabel6: TRLLabel;
    RLLabel7: TRLLabel;
    RLSystemInfo2: TRLSystemInfo;
    RLSystemInfo1: TRLSystemInfo;
    RLBand2: TRLBand;
    RLLabel12: TRLLabel;
    RLLabel13: TRLLabel;
    RLLabel14: TRLLabel;
    RLLabel15: TRLLabel;
    RLLabel16: TRLLabel;
    RLLbltotBru: TRLLabel;
    RLLblValDesco: TRLLabel;
    RLLbltotLiq: TRLLabel;
    RLLblValPago: TRLLabel;
    RLLblTroco: TRLLabel;
    RLLabel24: TRLLabel;
    RLLblTotItens: TRLLabel;
    RLLabel25: TRLLabel;
    RLLabel26: TRLLabel;
    RLLblFormaPag1: TRLLabel;
    RLLblFormaPag2: TRLLabel;
    RLLabel29: TRLLabel;
    RLLblConsumidor: TRLLabel;
    RLLblFormaPag3: TRLLabel;
    RLLabel18: TRLLabel;
    RLLblFormaPag1Val: TRLLabel;
    RLLblFormaPag2Val: TRLLabel;
    RLLblFormaPag3Val: TRLLabel;
    RLDBText6: TRLDBText;
    RLLabel17: TRLLabel;
    RLReport2: TRLReport;
    RLBand6: TRLBand;
    RLLabel19: TRLLabel;
    RLLabel20: TRLLabel;
    RLLabel21: TRLLabel;
    RLLabel22: TRLLabel;
    RLLabel23: TRLLabel;
    RLLabel28: TRLLabel;
    RLBand7: TRLBand;
    RLLabel30: TRLLabel;
    RLLabel31: TRLLabel;
    RLLabel32: TRLLabel;
    RLBand8: TRLBand;
    RLDBText7: TRLDBText;
    RLDBText8: TRLDBText;
    RLDBText9: TRLDBText;
    RLDBText10: TRLDBText;
    RLLabel33: TRLLabel;
    RLDBText11: TRLDBText;
    RLDBText12: TRLDBText;
    RLBand9: TRLBand;
    RLLabel34: TRLLabel;
    RLSystemInfo3: TRLSystemInfo;
    RLSystemInfo4: TRLSystemInfo;
    RLBand10: TRLBand;
    RLLabel37: TRLLabel;
    RLLabel42: TRLLabel;
    RLLabel47: TRLLabel;
    RLLabel48: TRLLabel;
    RLLabel50: TRLLabel;
    RLLabel51: TRLLabel;
    RLLabel55: TRLLabel;
    RLLabel57: TRLLabel;
    RLLabel60: TRLLabel;
    RLReport3: TRLReport;
    RLBand11: TRLBand;
    RLLabel35: TRLLabel;
    RLLabel36: TRLLabel;
    RLLabel40: TRLLabel;
    RLLabel41: TRLLabel;
    RLLabel43: TRLLabel;
    RLLabel44: TRLLabel;
    RLBand12: TRLBand;
    RLLabel45: TRLLabel;
    RLLabel46: TRLLabel;
    RLLabel49: TRLLabel;
    RLLabel52: TRLLabel;
    RLBand13: TRLBand;
    RLDBText13: TRLDBText;
    RLDBText14: TRLDBText;
    RLDBText15: TRLDBText;
    RLDBText16: TRLDBText;
    RLLabel53: TRLLabel;
    RLDBText17: TRLDBText;
    RLDBText18: TRLDBText;
    RLBand14: TRLBand;
    RLLabel54: TRLLabel;
    RLSystemInfo5: TRLSystemInfo;
    RLSystemInfo6: TRLSystemInfo;
    RLBand15: TRLBand;
    RLLabel56: TRLLabel;
    RLLabel58: TRLLabel;
    RLLabel59: TRLLabel;
    RLLabel61: TRLLabel;
    RLLabel62: TRLLabel;
    RLLabel63: TRLLabel;
    RLLabel64: TRLLabel;
    RLLabel65: TRLLabel;
    RLLabel66: TRLLabel;
    RLLabel67: TRLLabel;
    RLRichText2: TRLRichText;
    RLRichText1: TRLRichText;
    RLLabel38: TRLLabel;
    RLLabel39: TRLLabel;
    RLLabel68: TRLLabel;
    RLLabel69: TRLLabel;
    RLLabel70: TRLLabel;
    ACBrBarCode1: TACBrBarCode;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FCupom: TFCupom;

implementation
Uses UTrocaDevolCupom;
{$R *.dfm}

end.

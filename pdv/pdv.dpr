program pdv;

uses
  Vcl.Forms,
  UMain in 'UMain.pas' {FMain},
  PassWord in 'PassWord.pas' {PasswordDlg},
  UDM in 'UDM.pas' {DM: TDataModule},
  UQtd in 'UQtd.pas' {FQtd},
  UCart in 'UCart.pas' {FCart},
  UPrincipal in 'UPrincipal.pas' {FPrincipal},
  UPessoas in 'UPessoas.pas' {FPessoas},
  UFinalizar in 'UFinalizar.pas' {FFinalizar},
  UCaixa in 'UCaixa.pas' {FCaixa},
  UNewCustomer in 'UNewCustomer.pas' {FNewCustomer},
  UCupom in 'UCupom.pas' {FCupom},
  UAcrescimos in 'UAcrescimos.pas' {FAcrescimos},
  Bcrypt in 'Bcrypt.pas',
  UManCaixa in 'UManCaixa.pas' {FManCaixa},
  UOrc in 'UOrc.pas' {FOrc},
  UTrocaDevolCupom in 'UTrocaDevolCupom.pas' {FTrocaDevolCupom},
  Vcl.Themes,
  Vcl.Styles,
  URelCupomDevol in 'URelCupomDevol.pas' {Form1},
  UFechaCxa in 'UFechaCxa.pas' {FFechaCxa},
  UComum in '..\comum\UComum.pas',
  UDlgNovoLancaCaixa in 'UDlgNovoLancaCaixa.pas' {FDlgNovoLancaCaixa},
  UDescontos in 'UDescontos.pas' {FDescontos},
  UDigValorPag in 'UDigValorPag.pas' {FDigValorPag},
  USelectPessoa in 'USelectPessoa.pas' {FSelectPessoa},
  UBuscaOrc in 'UBuscaOrc.pas' {FBuscaOrc},
  Windows,
  UAtualizacao in '..\comum\UAtualizacao.pas',
  UPDVPrinter in '..\comum\UPDVPrinter.pas' {FPDVPrinter};

{$R *.res}
{$DEFINE APP}

var
  Hwnd: THandle;

begin

  Atualizacao('pdv');

  if FindWindow(nil, PChar('Lojista - PDV')) = 0 then
    Hwnd := FindWindow(nil, PChar('Lojista - PDV - [FMain]'))
  else
    Hwnd := FindWindow(nil, PChar('Lojista - PDV'));

  if Hwnd = 0 then
  begin
    try

      Application.Initialize;
      ReportMemoryLeaksOnShutdown := True;
      Application.MainFormOnTaskbar := True;
      Application.CreateForm(TFPrincipal, FPrincipal);
  Application.CreateForm(TDM, DM);
  finally
      Application.Run;
    end;
  end
  else
    SetForeGroundWindow(Hwnd);
end.

program retaguarda;

uses
  Vcl.Forms,
  UMain in 'UMain.pas' {FMain},
  UFab in 'UFab.pas' {FFab},
  UCat in 'UCat.pas' {FCat},
  UPro in 'UPro.pas' {FPro},
  Vcl.Themes,
  Vcl.Styles,
  UPes in 'UPes.pas' {FPes},
  UFPagto in 'UFPagto.pas' {FFPgt},
  UNat in 'UNat.pas' {FNat},
  UUsers in 'UUsers.pas' {FUsers},
  UEnt in 'UEnt.pas' {FEnt},
  UDlgDigitaInventario in 'UDlgDigitaInventario.pas' {FDlgDigitaInventario},
  UFil in 'UFil.pas' {FFil},
  UFaltas in 'UFaltas.pas' {FFaltas},
  UEmp in 'UEmp.pas' {FEmp},
  UPrecificar in 'UPrecificar.pas' {FPrecificar},
  UHelp in 'UHelp.pas' {FHelp},
  UBackup in 'UBackup.pas' {FBackup},
  UWait in '..\comum\UWait.pas' {FWait},
  UAtualizacao in '..\comum\UAtualizacao.pas',
  PassWord in '..\comum\PassWord.pas' {PasswordDlg},
  UListaProInv in 'UListaProInv.pas' {FListaProInv},
  UDM in 'UDM.pas' {DM: TDataModule};

{$R *.res}

begin
  Atualizacao('retaguarda');
  Application.Initialize;
  ReportMemoryLeaksOnShutdown := True;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFMain, FMain);
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TPasswordDlg, PasswordDlg);
  Application.Run;

end.

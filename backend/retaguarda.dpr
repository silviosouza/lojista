program retaguarda;

uses
  Vcl.Forms,
  UFab in 'UFab.pas' {FFab},
  UPro in 'UPro.pas' {FPro},
  UListaProInv in 'UListaProInv.pas' {FListaProInv},
  UBackup in 'UBackup.pas' {FBackup},
  UHelp in 'UHelp.pas' {FHelp},
  UPrecificar in 'UPrecificar.pas' {FPrecificar},
  UEmp in 'UEmp.pas' {FEmp},
  UFaltas in 'UFaltas.pas' {FFaltas},
  UFil in 'UFil.pas' {FFil},
  UDlgDigitaInventario in 'UDlgDigitaInventario.pas' {FDlgDigitaInventario},
  UEnt in 'UEnt.pas' {FEnt},
  UUsers in 'UUsers.pas' {FUsers},
  UNat in 'UNat.pas' {FNat},
  UFPagto in 'UFPagto.pas' {FFPgt},
  UPes in 'UPes.pas' {FPes},
  UDM in 'UDM.pas' {DM: TDataModule},
  UCat in 'UCat.pas' {FCat},
  UMain in 'UMain.pas' {FMain};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFMain, FMain);
  Application.CreateForm(TDM, DM);
  Application.Run;
end.

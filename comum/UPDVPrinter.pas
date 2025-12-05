unit UPDVPrinter;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Registry, Vcl.StdCtrls, Vcl.Buttons;

type
  TFPDVPrinter = class(TForm)
    Label1: TLabel;
    Edit1: TEdit;
    BitBtn1: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FPDVPrinter: TFPDVPrinter;
  Reg : TRegistry;

implementation

{$R *.dfm}

procedure TFPDVPrinter.BitBtn1Click(Sender: TObject);
begin
  if not (Edit1.Text = '') then
    Reg.WriteString('SOFTWARE\SPIG\Lojista\PDVPrinter', Edit1.Text)
end;

procedure TFPDVPrinter.FormCreate(Sender: TObject);
begin
  Reg := TRegistry.Create;
  Reg.RootKey := HKEY_CURRENT_USER;

  if Reg.OpenKey('SOFTWARE\SPIG\Lojista', True) then
    Edit1.Text := Reg.ReadString('SOFTWARE\SPIG\Lojista\PDVPrinter');
end;

procedure TFPDVPrinter.FormDestroy(Sender: TObject);
begin
  Reg.CloseKey;
  Reg.DisposeOf;
end;

end.

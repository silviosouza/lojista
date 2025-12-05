unit UNewCustomer;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, ACBrBase, ACBrEnterTab, Vcl.StdCtrls,
  Vcl.ExtCtrls;

type
  TFNewCustomer = class(TForm)
    Label1: TLabel;
    leCpf: TLabeledEdit;
    leNome: TLabeledEdit;
    leAlias: TLabeledEdit;
    leCel: TLabeledEdit;
    leCep: TLabeledEdit;
    leLogra: TLabeledEdit;
    leNum: TLabeledEdit;
    leCompl: TLabeledEdit;
    leMail: TLabeledEdit;
    bSave: TButton;
    leBai: TLabeledEdit;
    leMun: TLabeledEdit;
    ACBrEnterTab1: TACBrEnterTab;
    procedure bSaveClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure leCpfExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FNewCustomer: TFNewCustomer;

implementation

Uses UDM;
{$R *.dfm}

procedure TFNewCustomer.bSaveClick(Sender: TObject);
var qry: String;
begin
  if Length(leNome.Text) = 0 then
  begin
    Application.MessageBox('Informe no mínimo o Nome !', 'Novo consumidor',
      MB_ICONWARNING);
    leNome.SetFocus;
    Exit;
  end;

  qry := 'SELECT * FROM pessoas WHERE 1=1 ';
    if leCpf.Text <> '' then
      qry := qry + ' AND (doc_numero = ' + QuotedStr(leCpf.Text) + ' )';
    if leNome.Text <> '' then
      qry := qry + ' AND ( nome = ' + QuotedStr(leNome.Text) + ' )';

  DM.DoDatabaseQuery(DM.FDQrySQL, qry);

  with DM.FDQrySQL, SQL do
  begin
    if RecordCount > 0 then
    begin
      Application.MessageBox('Consumidor já cadastrado !', 'Novo consumidor',
        MB_ICONWARNING);
      Exit;
    end
    else
    begin

      qry := 'INSERT INTO pessoas ( doc_numero, nome, apelido, celular, email, ' +
        'cep, logra, nro, bairro, mun ) values ( ' +
        QuotedStr(leCpf.Text) + ', ' + QuotedStr(leNome.Text) + ', ' +
        QuotedStr(leAlias.Text) + ', ' + QuotedStr(leCel.Text) + ', ' +
        QuotedStr(leMail.Text) + ', ' + QuotedStr(leCep.Text) + ', ' +
        QuotedStr(leLogra.Text) + ', ' + QuotedStr(leNum.Text) + ', ' +
//        QuotedStr(leCompl.Text) + ', ' +
        QuotedStr(leBai.Text) + ', ' + QuotedStr(leMun.Text) + ' )';

      try
        DM.DoDatabaseQuery(DM.FDQrySQL, qry, True);
      except
        on E: Exception do
        begin
          Application.MessageBox(PChar('Problema ao adicionar Consumidor ! ' +
            #13 + #13 + E.Message), 'Novo consumidor', MB_ICONERROR);
          Abort;
        end;
      end;
      Application.MessageBox('Consumidor adicionado com sucesso !',
        'Novo consumidor', MB_ICONINFORMATION);
    end;

  end;
  Close;
end;

procedure TFNewCustomer.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if VK_ESCAPE = Key then
    Close;
end;

procedure TFNewCustomer.leCpfExit(Sender: TObject);
begin
  if Length(leCpf.Text) < 11 then
  begin
    Application.MessageBox('CPF inválido !', 'Novo consumidor', MB_ICONWARNING);
  end;
end;

end.

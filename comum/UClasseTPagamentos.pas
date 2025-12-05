unit UClasseTPagamentos;

interface

//Uses Forms;

type
  TPagamentos = class
    private
    FCrediario: String;
//    FForm: TForm;
    FVPago: Real;
    FID: integer;
    FVRecebido: Real;
    FVAPagar: Real;
    FNome: string;
    FVTroco: Real;
    FEDinheiro: String;

    protected
{      procedure SetID( const Value : integer );
      procedure SetNome( const Value : string );
      procedure SetCrediario( const Value : string);
      procedure SetNome( const Value : string );
      procedure SetNome( const Value : string );
      procedure SetNome( const Value : string );}

    public

    published
      property ID : integer read FID write FID;
      property Nome : string read FNome write FNome;
      property Crediario : String read FCrediario write FCrediario;
      property VRecebido : Real read FVRecebido write FVREcebido;
      property VAPagar : Real read FVAPagar write FVAPagar;
      property VPago : Real read FVPago write FVPago;
      property VTroco : Real read FVTroco write FVTroco;
      property EDinheiro: String read FEDinheiro write FEDinheiro;

  end;

implementation

{ TPagamentos }




end.

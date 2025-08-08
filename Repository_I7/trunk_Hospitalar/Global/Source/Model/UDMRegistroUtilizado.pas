unit UDMRegistroUtilizado;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMRegistroUtilizado = class(TDataModule)
    fdtrnsRegistroUtilizado: TFDTransaction;
    fdqryLISTA_REGISTRO_UTILIZADO: TFDQuery;
    fdqryLISTA_REGISTRO_UTILIZADOREG_EMPRESA: TIntegerField;
    fdqryLISTA_REGISTRO_UTILIZADOREG_TABELA: TStringField;
    fdqryLISTA_REGISTRO_UTILIZADOREG_ID_REGISTRO: TStringField;
    fdqryLISTA_REGISTRO_UTILIZADOREG_USUARIO: TIntegerField;
    fdqryLISTA_REGISTRO_UTILIZADOREG_ACAO: TStringField;
    fdqryLISTA_REGISTRO_UTILIZADOREG_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_REGISTRO_UTILIZADOUSU_NOME: TStringField;
    dsLISTA_REGISTRO_UTILIZADO: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMRegistroUtilizado: TDMRegistroUtilizado;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.

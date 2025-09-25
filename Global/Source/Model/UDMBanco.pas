unit UDMBanco;

interface

uses
  System.Classes,

  Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf;

type
  TDMBanco = class(TDataModule)
    fdtrnsBanco: TFDTransaction;
    fdqryLISTA_BANCO: TFDQuery;
    fdqryTB_BANCO: TFDQuery;
    dsLISTA_BANCO: TDataSource;
    dsTB_BANCO: TDataSource;
    fdqryLISTA_BANCOBCO_CODIGO_BANCO: TStringField;
    fdqryLISTA_BANCOBCO_NOME_BANCO: TStringField;
    fdqryLISTA_BANCOBCO_NOME_INSTITUICAO: TStringField;
    fdqryTB_BANCOBCO_CODIGO_BANCO: TStringField;
    fdqryTB_BANCOBCO_NOME_BANCO: TStringField;
    fdqryTB_BANCOBCO_NOME_INSTITUICAO: TStringField;
    fdqryTB_BANCOBCO_SITE: TStringField;
    fdqryPESQUISA_BANCO: TFDQuery;
    fdqryPESQUISA_BANCOBCO_CODIGO_BANCO: TStringField;
    fdqryPESQUISA_BANCOBCO_NOME_BANCO: TStringField;
    fdqryPESQUISA_BANCOBCO_NOME_INSTITUICAO: TStringField;
    fdqryTB_BANCOBCO_ENDERECO: TStringField;
    fdqryTB_BANCOBCO_NUMERO: TStringField;
    fdqryTB_BANCOBCO_COMPLEMENTO: TStringField;
    fdqryTB_BANCOBCO_BAIRRO: TStringField;
    fdqryTB_BANCOBCO_CEP: TStringField;
    fdqryTB_BANCOBCO_CIDADE: TIntegerField;
    fdqryTB_BANCOBCO_TELEFONE: TStringField;
    fdqryTB_BANCOBCO_CNPJ: TStringField;
    fdqryTB_BANCOBCO_IE: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMBanco: TDMBanco;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.

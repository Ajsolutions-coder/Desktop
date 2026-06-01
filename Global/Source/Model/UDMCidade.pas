unit UDMCidade;

interface

uses
  System.Classes,

  Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf;

type
  TDMCidade = class(TDataModule)
    fdtrnsCidade: TFDTransaction;
    fdqryTB_CIDADE: TFDQuery;
    fdqryLISTA_CIDADE: TFDQuery;
    dsLISTA_CIDADE: TDataSource;
    dsTB_CIDADE: TDataSource;
    fdqryLISTA_CIDADECID_ID: TIntegerField;
    fdqryLISTA_CIDADECID_NOME: TStringField;
    fdqryLISTA_CIDADECID_CODIGO_MUNICIPIO: TStringField;
    fdqryLISTA_CIDADECID_CEP: TStringField;
    fdqryLISTA_CIDADECID_ESTADO: TIntegerField;
    fdqryLISTA_CIDADEEST_ID: TIntegerField;
    fdqryLISTA_CIDADEEST_SIGLA: TStringField;
    fdqryTB_CIDADECID_ID: TIntegerField;
    fdqryTB_CIDADECID_NOME: TStringField;
    fdqryTB_CIDADECID_CODIGO_MUNICIPIO: TStringField;
    fdqryTB_CIDADECID_CEP: TStringField;
    fdqryTB_CIDADECID_ESTADO: TIntegerField;
    fdqryLISTA_ESTADO: TFDQuery;
    fdqryLISTA_ESTADOEST_ID: TIntegerField;
    fdqryLISTA_ESTADOEST_NOME: TStringField;
    fdqryLISTA_ESTADOEST_SIGLA: TStringField;
    fdqryLISTA_ESTADOEST_PAIS: TIntegerField;
    fdqryLISTA_ESTADOPAI_NOME: TStringField;
    fdqryLISTA_ESTADOEST_REGIAO: TStringField;
    dsLISTA_ESTADO: TDataSource;
    fdqryTB_CIDADECID_REGIAO: TIntegerField;
    fdqryPESQUISA_CIDADE: TFDQuery;
    dsPESQUISA_CIDADE: TDataSource;
    fdqryPESQUISA_CIDADECID_ID: TIntegerField;
    fdqryPESQUISA_CIDADECID_NOME: TStringField;
    fdqryPESQUISA_CIDADECID_CODIGO_MUNICIPIO: TStringField;
    fdqryPESQUISA_CIDADEEST_SIGLA: TStringField;
    fdqryTB_CIDADECID_COD_NFSE: TStringField;
    fdqryTB_CIDADECID_IBS: TBCDField;
    fdqryTB_CIDADECID_GOV_REDUTOR: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCidade: TDMCidade;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.

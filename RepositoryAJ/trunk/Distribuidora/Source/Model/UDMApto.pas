unit UDMApto;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, frxClass, frxDBSet;

type
  TDMApto = class(TDataModule)
    fdtrnsApto: TFDTransaction;
    fdqryLISTA_APTO: TFDQuery;
    fdqryTB_APTO: TFDQuery;
    dsLISTA_APTO: TDataSource;
    dsTB_APTO: TDataSource;
    fdqryLISTA_APTOAP_ID: TIntegerField;
    fdqryLISTA_APTOAP_DESCRICAO: TStringField;
    fdqryLISTA_APTOAP_TIPO_AP: TIntegerField;
    fdqryLISTA_APTOAP_VALOR_DIARIA: TBCDField;
    fdqryLISTA_APTOAP_RAMAL: TStringField;
    fdqryLISTA_APTOTAP_DESCRICAO: TStringField;
    fdqryLISTA_APTOTAP_ABREV: TStringField;
    fdqryTB_APTOAP_EMPRESA: TIntegerField;
    fdqryTB_APTOAP_ID: TIntegerField;
    fdqryTB_APTOAP_DESCRICAO: TStringField;
    fdqryTB_APTOAP_TIPO_AP: TIntegerField;
    fdqryTB_APTOAP_VALOR_DIARIA: TBCDField;
    fdqryTB_APTOAP_RAMAL: TStringField;
    fdqryTB_APTOAP_DETALHES: TBlobField;
    dsPESQUISA_APARTAMENTO: TDataSource;
    fdqryPESQUISA_APTO: TFDQuery;
    fdqryPESQUISA_APTOAP_ID: TIntegerField;
    fdqryPESQUISA_APTOAP_DESCRICAO: TStringField;
    fdqryPESQUISA_APTOAP_TIPO_AP: TIntegerField;
    fdqryPESQUISA_APTOAP_VALOR_DIARIA: TBCDField;
    fdqryPESQUISA_APTOAP_RAMAL: TStringField;
    fdqryPESQUISA_APTOTAP_DESCRICAO: TStringField;
    fdqryPESQUISA_APTOTAP_ABREV: TStringField;
    fdqryTB_APTOAP_STATUS: TStringField;
    fdqryLISTA_APTOAP_STATUS: TStringField;
    fdqryREL_MANUTENCAO: TFDQuery;
    frxdbREL_MANUTENCAO: TfrxDBDataset;
    frxREL_MANUTENCAO: TfrxReport;
    fdqryREL_MANUTENCAOAP_EMPRESA: TIntegerField;
    fdqryREL_MANUTENCAOAP_ID: TIntegerField;
    fdqryREL_MANUTENCAOAP_DESCRICAO: TStringField;
    fdqryREL_MANUTENCAOAP_TIPO_AP: TIntegerField;
    fdqryREL_MANUTENCAOAP_VALOR_DIARIA: TBCDField;
    fdqryREL_MANUTENCAOAP_RAMAL: TStringField;
    fdqryREL_MANUTENCAOAP_STATUS: TStringField;
    fdqryREL_MANUTENCAOTAP_DESCRICAO: TStringField;
    fdqryREL_MANUTENCAOTAP_ABREV: TStringField;
    fdqryTB_APTOAP_OCUPACAO: TIntegerField;
    fdqryLISTA_APTOAP_OCUPACAO: TIntegerField;
    fdqryLISTA_TABELA_APTO: TFDQuery;
    fdqryLISTA_TABELA_APTOTPA_EMPRESA: TIntegerField;
    fdqryLISTA_TABELA_APTOTPA_APTO: TIntegerField;
    fdqryLISTA_TABELA_APTOTPA_SEQUENCIAL: TIntegerField;
    fdqryLISTA_TABELA_APTOTPA_QTDE_HOSPEDES: TIntegerField;
    fdqryLISTA_TABELA_APTOTPA_VALOR: TBCDField;
    dsLISTA_TABELA_APTO: TDataSource;
    fdqryTB_APTOAP_NUMERO: TStringField;
    fdqryLISTA_APTOBLOCO_DESCRICAO: TStringField;
    fdqryLISTA_APTOAP_BLOCO: TIntegerField;
    fdqryTB_APTOAP_BLOCO: TIntegerField;
    fdqryPESQUISA_APTOAP_BLOCO: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMApto: TDMApto;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

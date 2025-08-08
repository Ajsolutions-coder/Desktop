unit UDMTabelaPrecoApto;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMTabelaPrecoApto = class(TDataModule)
    fdtrnsTabPrecoApto: TFDTransaction;
    fdqryLISTA_TABELA_APTO: TFDQuery;
    dsLISTA_TABELA_APTO: TDataSource;
    dsTB_TABELA_APTO: TDataSource;
    fdqryTB_TABELA_APTO: TFDQuery;
    fdqryLISTA_TABELA_APTOTPA_EMPRESA: TIntegerField;
    fdqryLISTA_TABELA_APTOTPA_ID: TIntegerField;
    fdqryLISTA_TABELA_APTOTPA_DESCRICAO: TStringField;
    fdqryLISTA_TABELA_APTOTPA_QTDE_HOSPEDES: TIntegerField;
    fdqryLISTA_TABELA_APTOTPA_VALOR: TBCDField;
    fdqryLISTA_TABELA_APTOTPA_TIPO_AP: TIntegerField;
    fdqryLISTA_TABELA_APTOTAP_DESCRICAO: TStringField;
    fdqryTB_TABELA_APTOTPA_EMPRESA: TIntegerField;
    fdqryTB_TABELA_APTOTPA_QTDE_HOSPEDES: TIntegerField;
    fdqryTB_TABELA_APTOTPA_VALOR: TBCDField;
    fdqryTB_TABELA_APTOTPA_TIPO_AP: TIntegerField;
    fdqryTB_TABELA_APTOTPA_ID: TIntegerField;
    fdqryTB_TABELA_APTOTPA_DESCRICAO: TStringField;
    fdqryPESQUISA_TAB_PRECO: TFDQuery;
    dsPESQUISA_TAB_PRECO: TDataSource;
    fdqryPESQUISA_TAB_PRECOTPA_ID: TIntegerField;
    fdqryPESQUISA_TAB_PRECOTPA_DESCRICAO: TStringField;
    fdqryPESQUISA_TAB_PRECOTPA_QTDE_HOSPEDES: TIntegerField;
    fdqryPESQUISA_TAB_PRECOTPA_VALOR: TBCDField;
    fdqryPESQUISA_TAB_PRECOTPA_TIPO_AP: TIntegerField;
    fdqryPESQUISA_TAB_PRECOTAP_DESCRICAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMTabelaPrecoApto: TDMTabelaPrecoApto;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

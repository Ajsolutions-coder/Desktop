unit UDMPecaCliente;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMPecaCliente = class(TDataModule)
    fdtrnsPecas: TFDTransaction;
    fdqryTB_PECA_CLIENTE: TFDQuery;
    fdqryTB_PECA_CLIENTEPCA_EMPRESA: TIntegerField;
    fdqryTB_PECA_CLIENTEPCA_ID: TIntegerField;
    fdqryTB_PECA_CLIENTEPCA_SEQUENCIA: TIntegerField;
    fdqryTB_PECA_CLIENTEPCA_STATUS: TStringField;
    fdqryTB_PECA_CLIENTEPCA_PRODUTO: TIntegerField;
    fdqryTB_PECA_CLIENTEPCA_CLIENTE: TIntegerField;
    fdqryTB_PECA_CLIENTEPCA_DESCRICAO: TStringField;
    fdqryTB_PECA_CLIENTEPCA_NUMERO_SERIE: TStringField;
    fdqryTB_PECA_CLIENTEPCA_QTE_OCORRENCIAS: TIntegerField;
    fdqryTB_PECA_CLIENTEPCA_NUMERO_MAX: TIntegerField;
    fdqryTB_PECA_CLIENTEPCA_DT_PRIMEIRA_OC: TDateField;
    fdqryTB_PECA_CLIENTEPCA_DT_ULT_OC: TDateField;
    fdqryLISTA_PECA_CLIENTE: TFDQuery;
    fdqryLISTA_PECA_CLIENTEPCA_EMPRESA: TIntegerField;
    fdqryLISTA_PECA_CLIENTEPCA_ID: TIntegerField;
    fdqryLISTA_PECA_CLIENTEPCA_SEQUENCIA: TIntegerField;
    fdqryLISTA_PECA_CLIENTEPCA_STATUS: TStringField;
    fdqryLISTA_PECA_CLIENTEPCA_PRODUTO: TIntegerField;
    fdqryLISTA_PECA_CLIENTEPCA_CLIENTE: TIntegerField;
    fdqryLISTA_PECA_CLIENTEPCA_DESCRICAO: TStringField;
    fdqryLISTA_PECA_CLIENTEPCA_NUMERO_SERIE: TStringField;
    fdqryLISTA_PECA_CLIENTEPCA_QTE_OCORRENCIAS: TIntegerField;
    fdqryLISTA_PECA_CLIENTEPCA_NUMERO_MAX: TIntegerField;
    fdqryLISTA_PECA_CLIENTEPCA_DT_PRIMEIRA_OC: TDateField;
    fdqryLISTA_PECA_CLIENTEPCA_DT_ULT_OC: TDateField;
    fdqryLISTA_PECA_CLIENTECLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_PECA_CLIENTEPRD_DESCRICAO: TStringField;
    dsTB_PECA_CLIENTE: TDataSource;
    dsLISTA_PECA_CLIENTE: TDataSource;
    fdqryTB_PECA_CLIENTEPCA_OBSERVACAO: TStringField;
    fdqryPESQUISAR_PECA_CLIENTE: TFDQuery;
    dsPESQUISAR_PECA_CLIENTE: TDataSource;
    fdqryPESQUISAR_PECA_CLIENTEPCA_EMPRESA: TIntegerField;
    fdqryPESQUISAR_PECA_CLIENTEPCA_ID: TIntegerField;
    fdqryPESQUISAR_PECA_CLIENTEPCA_SEQUENCIA: TIntegerField;
    fdqryPESQUISAR_PECA_CLIENTEPCA_DESCRICAO: TStringField;
    fdqryPESQUISAR_PECA_CLIENTEPCA_NUMERO_SERIE: TStringField;
    fdqryPESQUISAR_PECA_CLIENTEPCA_QTE_OCORRENCIAS: TIntegerField;
    fdqryPESQUISAR_PECA_CLIENTEPCA_NUMERO_MAX: TIntegerField;
    fdqryPESQUISAR_PECA_CLIENTEPCA_DT_PRIMEIRA_OC: TDateField;
    fdqryPESQUISAR_PECA_CLIENTEPCA_DT_ULT_OC: TDateField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMPecaCliente: TDMPecaCliente;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.

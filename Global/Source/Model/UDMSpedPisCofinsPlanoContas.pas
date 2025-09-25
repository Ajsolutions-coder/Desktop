unit UDMSpedPisCofinsPlanoContas;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMSpedPisCofinsPlanoContas = class(TDataModule)
    fdtrnsPlanoContas: TFDTransaction;
    fdqryLISTA_PLANO_CONTAS: TFDQuery;
    dsLISTA_PLANO_CONTAS: TDataSource;
    dsTB_PLANO_CONTAS: TDataSource;
    fdqryTB_PLANO_CONTAS: TFDQuery;
    fdqryLISTA_PLANO_CONTASSPCP_EMPRESA: TIntegerField;
    fdqryLISTA_PLANO_CONTASSPCP_ID: TIntegerField;
    fdqryLISTA_PLANO_CONTASSPCP_DT_ALT: TDateField;
    fdqryLISTA_PLANO_CONTASSPCP_COD_NAT_CC: TStringField;
    fdqryLISTA_PLANO_CONTASSPCP_IND_CTA: TStringField;
    fdqryLISTA_PLANO_CONTASSPCP_NIVEL: TStringField;
    fdqryLISTA_PLANO_CONTASSPCP_COD_CTA: TStringField;
    fdqryLISTA_PLANO_CONTASSPCP_NOME_CTA: TStringField;
    fdqryLISTA_PLANO_CONTASSPCP_COD_CTA_REF: TStringField;
    fdqryLISTA_PLANO_CONTASSPCP_CNPJ_EST: TStringField;
    fdqryTB_PLANO_CONTASSPCP_EMPRESA: TIntegerField;
    fdqryTB_PLANO_CONTASSPCP_ID: TIntegerField;
    fdqryTB_PLANO_CONTASSPCP_DT_ALT: TDateField;
    fdqryTB_PLANO_CONTASSPCP_COD_NAT_CC: TStringField;
    fdqryTB_PLANO_CONTASSPCP_IND_CTA: TStringField;
    fdqryTB_PLANO_CONTASSPCP_NIVEL: TStringField;
    fdqryTB_PLANO_CONTASSPCP_COD_CTA: TStringField;
    fdqryTB_PLANO_CONTASSPCP_NOME_CTA: TStringField;
    fdqryTB_PLANO_CONTASSPCP_COD_CTA_REF: TStringField;
    fdqryTB_PLANO_CONTASSPCP_CNPJ_EST: TStringField;
    fdqryLISTA_PLANO_CONTASSPCP_STATUS: TStringField;
    fdqryTB_PLANO_CONTASSPCP_STATUS: TStringField;
    fdqryPESQUISA_PLANO_CONTAS: TFDQuery;
    dsPESQUISA_PLANO_CONTAS: TDataSource;
    fdqryPESQUISA_PLANO_CONTASSPCP_COD_CTA: TStringField;
    fdqryPESQUISA_PLANO_CONTASSPCP_NOME_CTA: TStringField;
    fdqryPESQUISA_PLANO_CONTASSPCP_ID: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMSpedPisCofinsPlanoContas: TDMSpedPisCofinsPlanoContas;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

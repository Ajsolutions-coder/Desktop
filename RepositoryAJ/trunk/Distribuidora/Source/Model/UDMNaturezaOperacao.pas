unit UDMNaturezaOperacao;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMNaturezaOperacao = class(TDataModule)
    fdtrnsNaturezaOperacao: TFDTransaction;
    fdqryLISTA_NAT_OP: TFDQuery;
    fdqryLISTA_NAT_OPNOP_EMPRESA: TIntegerField;
    fdqryLISTA_NAT_OPNOP_ID: TIntegerField;
    fdqryLISTA_NAT_OPNOP_TIPO: TStringField;
    fdqryLISTA_NAT_OPNOP_CFOP: TStringField;
    fdqryLISTA_NAT_OPNOP_CST: TStringField;
    fdqryLISTA_NAT_OPNOP_GERA_FINANCEIRO: TStringField;
    fdqryLISTA_NAT_OPNOP_MOVIMENTA_ESTOQUE: TStringField;
    fdqryLISTA_NAT_OPNOP_MENSAGEM: TBlobField;
    fdqryLISTA_NAT_OPNOP_DESCRICAO: TStringField;
    fdqryLISTA_NAT_OPNOP_DESCRICAO_NF: TStringField;
    fdqryTB_NAT_OP: TFDQuery;
    dsLISTA_NAT_OP: TDataSource;
    dsTB_NAT_OP: TDataSource;
    dsPESQUISA_NAT_OP: TDataSource;
    fdqryPESQUISA_NAT_OP: TFDQuery;
    fdqryLISTA_NAT_OPNOP_STATUS: TStringField;
    fdqryLISTA_NAT_OPNOP_EMITIR_RECEBER: TStringField;
    fdqryLISTA_NAT_OPNOP_DESTINATARIO_REMETENTE: TStringField;
    fdqryPESQUISA_NAT_OPNOP_ID: TIntegerField;
    fdqryPESQUISA_NAT_OPNOP_DESCRICAO: TStringField;
    fdqryPESQUISA_NAT_OPNOP_DESCRICAO_NF: TStringField;
    fdqryPESQUISA_NAT_OPNOP_TIPO: TStringField;
    fdqryPESQUISA_NAT_OPNOP_CFOP: TStringField;
    fdqryPESQUISA_NAT_OPNOP_DESTINATARIO_REMETENTE: TStringField;
    fdqryPESQUISA_NAT_OPNOP_GERA_FINANCEIRO: TStringField;
    fdqryPESQUISA_NAT_OPNOP_MOVIMENTA_ESTOQUE: TStringField;
    fdqryTB_NAT_OPNOP_EMPRESA: TIntegerField;
    fdqryTB_NAT_OPNOP_ID: TIntegerField;
    fdqryTB_NAT_OPNOP_STATUS: TStringField;
    fdqryTB_NAT_OPNOP_DESCRICAO: TStringField;
    fdqryTB_NAT_OPNOP_DESCRICAO_NF: TStringField;
    fdqryTB_NAT_OPNOP_TIPO: TStringField;
    fdqryTB_NAT_OPNOP_CFOP: TStringField;
    fdqryTB_NAT_OPNOP_CST: TStringField;
    fdqryTB_NAT_OPNOP_DESTINATARIO_REMETENTE: TStringField;
    fdqryTB_NAT_OPNOP_EMITIR_RECEBER: TStringField;
    fdqryTB_NAT_OPNOP_GERA_FINANCEIRO: TStringField;
    fdqryTB_NAT_OPNOP_MOVIMENTA_ESTOQUE: TStringField;
    fdqryTB_NAT_OPNOP_MENSAGEM: TBlobField;
    fdqryTB_NAT_OPNOP_CALCULA_ICMS: TStringField;
    fdqryTB_NAT_OPNOP_PADRAO: TStringField;
    fdqryTB_NAT_OPNOP_CFOP_GRUPO: TIntegerField;
    fdqryLISTA_NAT_OPCFOPG_DESCRICAO: TStringField;
    fdqryLISTA_NAT_OPNOP_CFOP_GRUPO: TIntegerField;
    fdqryTB_NAT_OPNOP_EXPORTAR: TStringField;
    fdqryTB_NAT_OPNOP_ALIQ_CREDITO_ICMS: TBCDField;
    fdqryTB_NAT_OPNOP_PEDIR_LIBERACAO: TStringField;
    fdqryLISTA_NAT_OPNOP_CONTA_CREDITO_AVISTA: TIntegerField;
    fdqryLISTA_NAT_OPNOP_CONTA_CREDITO_APRAZO: TIntegerField;
    fdqryLISTA_NAT_OPNOP_CONTA_CREDITO_CARTAO: TIntegerField;
    fdqryLISTA_NAT_OPNOP_CONTA_DEBITO_AVISTA: TIntegerField;
    fdqryLISTA_NAT_OPNOP_CONTA_DEBITO_APRAZO: TIntegerField;
    fdqryLISTA_NAT_OPNOP_CONTA_DEBITO_CARTAO: TIntegerField;
    fdqryTB_NAT_OPNOP_CONTA_CREDITO_AVISTA: TIntegerField;
    fdqryTB_NAT_OPNOP_CONTA_CREDITO_APRAZO: TIntegerField;
    fdqryTB_NAT_OPNOP_CONTA_CREDITO_CARTAO: TIntegerField;
    fdqryTB_NAT_OPNOP_CONTA_DEBITO_AVISTA: TIntegerField;
    fdqryTB_NAT_OPNOP_CONTA_DEBITO_APRAZO: TIntegerField;
    fdqryTB_NAT_OPNOP_CONTA_DEBITO_CARTAO: TIntegerField;
    fdqryLISTA_NAT_OPNOP_CALCULA_ICMS: TStringField;
    fdqryLISTA_NAT_OPNOP_PADRAO: TStringField;
    fdqryLISTA_NAT_OPNOP_EXPORTAR: TStringField;
    fdqryLISTA_NAT_OPNOP_ALIQ_CREDITO_ICMS: TBCDField;
    fdqryLISTA_NAT_OPNOP_PEDIR_LIBERACAO: TStringField;
    fdqryLISTA_NAT_OPNOP_CALCULO_DOLLAR_NET: TStringField;
    fdqryTB_NAT_OPNOP_CALCULO_DOLLAR_NET: TStringField;
    fdqryTB_NAT_OPNOP_SITUACAO_DOCUMENTO: TStringField;
    fdqryTB_NAT_OPNOP_REGRA_TRIBUTARIA: TIntegerField;
    fdqryPESQUISA_NAT_OPNOP_EMPRESA: TIntegerField;
    fdqryPESQUISA_NAT_OPNOP_STATUS: TStringField;
    fdqryPESQUISA_NAT_OPNOP_EMITIR_RECEBER: TStringField;
    fdqryPESQUISA_NAT_OPNOP_MENSAGEM: TBlobField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMNaturezaOperacao: TDMNaturezaOperacao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.

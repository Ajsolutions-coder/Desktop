unit UDMPlanoContas;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, frxClass, frxDBSet;

type
  TDmPlanoContas = class(TDataModule)
    fdtrnsPlanoContas: TFDTransaction;
    fdqryLISTA_PLANO_CONTAS: TFDQuery;
    fdqryTB_PLANO_CONTAS: TFDQuery;
    dsTB_PLANO_CONTAS: TDataSource;
    dsLISTA_PLANO_CONTAS: TDataSource;
    fdqryTB_PLANO_CONTASPLC_EMPRESA: TIntegerField;
    fdqryTB_PLANO_CONTASPLC_NIVEL_1: TIntegerField;
    fdqryTB_PLANO_CONTASPLC_NIVEL_2: TIntegerField;
    fdqryTB_PLANO_CONTASPLC_NIVEL_3: TIntegerField;
    fdqryTB_PLANO_CONTASPLC_DESCRICAO: TStringField;
    fdqryTB_PLANO_CONTASPLC_TIPO_CONTA: TStringField;
    fdqryTB_PLANO_CONTASPLC_USUARIO: TIntegerField;
    fdqryTB_PLANO_CONTASPLC_DT_CADASTRO: TSQLTimeStampField;
    fdqryLISTA_PLANO_CONTASPLC_ID: TIntegerField;
    fdqryLISTA_PLANO_CONTASPLC_CODIGO: TStringField;
    fdqryLISTA_PLANO_CONTASPLC_DESCRICAO: TStringField;
    fdqryLISTA_PLANO_CONTASPLC_TIPO_CONTA: TStringField;
    fdqryPESQUISAR_PLANO_CONTAS: TFDQuery;
    fdqryPESQUISAR_PLANO_CONTASPLC_EMPRESA: TIntegerField;
    fdqryPESQUISAR_PLANO_CONTASPLC_ID: TIntegerField;
    fdqryPESQUISAR_PLANO_CONTASPLC_CODIGO: TStringField;
    fdqryPESQUISAR_PLANO_CONTASPLC_DESCRICAO: TStringField;
    fdqryPESQUISAR_PLANO_CONTASPLC_TIPO_CONTA: TStringField;
    fdqryRel_Plano_Contas: TFDQuery;
    fdqryRel_Plano_ContasPLC_ID: TIntegerField;
    fdqryRel_Plano_ContasPLC_CODIGO: TStringField;
    fdqryRel_Plano_ContasPLC_PAI: TStringField;
    fdqryRel_Plano_ContasPLC_DESCRICAO: TStringField;
    fdqryRel_Plano_ContasPLC_TIPO_CONTA: TStringField;
    fdqryRel_Plano_ContasPLC_USUARIO: TIntegerField;
    fdqryRel_Plano_ContasPLC_DT_CADASTRO: TSQLTimeStampField;
    fdqryRel_Plano_ContasVALOR: TBCDField;
    fdqryRel_Plano_Contas_Mov: TFDQuery;
    fdqryRel_Plano_Contas_MovMOV_VALOR: TBCDField;
    fdqryRel_Plano_Contas_MovMOV_DT_EMISSAO: TDateField;
    fdqryRel_Plano_Contas_MovMOV_DT_COMPENSADO: TDateField;
    fdqryRel_Plano_Contas_MovMOV_DEBITO_CREDITO: TStringField;
    fdqryRel_Plano_Contas_MovMOV_CAIXA: TIntegerField;
    fdqryRel_Plano_Contas_MovMOV_PLANO_CONTA: TIntegerField;
    fdqryRel_Plano_Contas_MovPLC_CODIGO: TStringField;
    fdqryRel_Plano_Contas_MovPLC_DESCRICAO: TStringField;
    fdqryRel_Plano_Contas_MovMOV_ID: TIntegerField;
    fdqryRel_Plano_Contas_MovCAX_DESCRICAO: TStringField;
    fdqryRel_Plano_Contas_MovMOV_HISTORICO: TStringField;
    fdqryRel_Plano_Contas_Rec: TFDQuery;
    fdqryRel_Plano_Contas_Pag: TFDQuery;
    fdqryRel_Plano_Contas_RecRIT_RECEBIMENTO: TIntegerField;
    fdqryRel_Plano_Contas_RecRIT_VALOR: TBCDField;
    fdqryRel_Plano_Contas_RecRIT_DT_ACAO: TDateField;
    fdqryRel_Plano_Contas_RecREC_DT_EMISSAO: TDateField;
    fdqryRel_Plano_Contas_RecREC_DOCUMENTO: TStringField;
    fdqryRel_Plano_Contas_RecREC_CLIENTE: TIntegerField;
    fdqryRel_Plano_Contas_RecCLI_RSOCIAL_NOME: TStringField;
    fdqryRel_Plano_Contas_PagPIT_PAGAMENTO: TIntegerField;
    fdqryRel_Plano_Contas_PagPIT_VALOR: TBCDField;
    fdqryRel_Plano_Contas_PagPIT_DT_ACAO: TDateField;
    fdqryRel_Plano_Contas_PagPAG_DT_EMISSAO: TDateField;
    fdqryRel_Plano_Contas_PagPAG_DOCUMENTO: TStringField;
    fdqryRel_Plano_Contas_PagPAG_FORNECEDOR: TIntegerField;
    fdqryRel_Plano_Contas_PagFOR_RSOCIAL_NOME: TStringField;
    fdqryRel_Plano_Contas_MovMOV_DT_AGENDADO: TDateField;
    fdqryTB_PLANO_CONTASPLC_CODIGO: TStringField;
    fdqryTB_PLANO_CONTASPLC_ID: TIntegerField;
    fdqryTB_PLANO_CONTASPLC_PAI: TStringField;
    fdqryLISTA_PLANO_CONTASPLC_PAI: TStringField;
    fdqryLISTA_PLANO_CONTASPLC_NIVEL_1: TIntegerField;
    fdqryLISTA_PLANO_CONTASPLC_NIVEL_2: TIntegerField;
    fdqryLISTA_PLANO_CONTASPLC_NIVEL_3: TIntegerField;
    fdqryLISTA_PLANO_CONTASPLC_USUARIO: TIntegerField;
    fdqryLISTA_PLANO_CONTASPLC_DT_CADASTRO: TSQLTimeStampField;
    fdqrySALDO_PLANO_CONTAS: TFDQuery;
    fdqrySALDO_PLANO_CONTASCONTA_ID: TIntegerField;
    fdqrySALDO_PLANO_CONTASCONTA_CODIGO: TStringField;
    fdqrySALDO_PLANO_CONTASCONTA_DESC: TStringField;
    fdqrySALDO_PLANO_CONTASSALDO_ANT: TBCDField;
    fdqrySALDO_PLANO_CONTASDEBITO: TBCDField;
    fdqrySALDO_PLANO_CONTASCREDITO: TBCDField;
    fdqrySALDO_PLANO_CONTASSALDO_PERIODO: TBCDField;
    fdqrySALDO_PLANO_CONTASCONTA_TIPO: TStringField;
    fdqrySALDO_PLANO_CONTASCONTA_PAI: TStringField;
    dsSALDO_PLANO_CONTAS: TDataSource;
    fdqrySALDO_PLANO_CONTASDESCRICAO: TStringField;
    frxdbdtstSALDO_PLANO_CONTAS: TfrxDBDataset;
    frxSALDO_PLANO_CONTAS: TfrxReport;
    fdqryTB_PLANO_CONTASPLC_STATUS: TStringField;
    fdqryLISTA_PLANO_CONTASPLC_STATUS: TStringField;
    fdqryTB_PLANO_CONTA_CONF: TFDQuery;
    fdqryTB_PLANO_CONTA_CONFPLCF_ESTOQUE: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_PAGAR: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_RECEBER: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_COMPENSAR: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_PAGOS: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_RECEBIDOS: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_CONCEDIDOS: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_RESIDUO_RECEBIMENTO: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_RESIDUO_PAGAMENTO: TIntegerField;
    dsTB_PLANO_CONTA_CONF: TDataSource;
    fdqryTB_PLANO_CONTA_CONFPLCF_EST_USO_CONSUMO: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_EST_MATERIA_PRIMA: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_EST_EMBALAGEM: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO_PRODUCAO: TIntegerField;
    fdqryTB_PLANO_CONTA_CONFPLCF_SALDO_EXE_ANT: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DmPlanoContas: TDmPlanoContas;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.

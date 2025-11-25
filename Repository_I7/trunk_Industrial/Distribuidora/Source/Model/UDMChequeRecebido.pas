unit UDMChequeRecebido;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, frxClass, frxDBSet, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf;

type
  TDMChequeRecebido = class(TDataModule)
    fdtrnsChequeRecebido: TFDTransaction;
    fdqryLISTA_CHEQUE_RECEBIDO: TFDQuery;
    fdqryTB_CHEQUE_RECEBIDO: TFDQuery;
    dsLISTA_CHEQUE_RECEBIDO: TDataSource;
    dsTB_CHEQUE_RECEBIDO: TDataSource;
    fdqryLISTA_CHEQUE_REC_ITEM: TFDQuery;
    dsLISTA_CHEQUE_REC_ITEM: TDataSource;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_EMPRESA: TIntegerField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_ID: TIntegerField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_CLIENTE: TIntegerField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_SITUACAO: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_TITULAR: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE: TBCDField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_EMISSAO: TDateField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO: TDateField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_VENCIMENTO_ORIGINAL: TDateField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_USUARIO: TIntegerField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_ORIGEM: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_ID_ORIGEM: TIntegerField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_SELECIONADO: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCLI_RSOCIAL_NOME: TStringField;
    fdqryTB_CHEQUE_RECEBIDOCHR_EMPRESA: TIntegerField;
    fdqryTB_CHEQUE_RECEBIDOCHR_ID: TIntegerField;
    fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE: TIntegerField;
    fdqryTB_CHEQUE_RECEBIDOCHR_STATUS: TStringField;
    fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO: TStringField;
    fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField;
    fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField;
    fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField;
    fdqryTB_CHEQUE_RECEBIDOCHR_TITULAR: TStringField;
    fdqryTB_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE: TBCDField;
    fdqryTB_CHEQUE_RECEBIDOCHR_DT_EMISSAO: TDateField;
    fdqryTB_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO: TDateField;
    fdqryTB_CHEQUE_RECEBIDOCHR_VENCIMENTO_ORIGINAL: TDateField;
    fdqryTB_CHEQUE_RECEBIDOCHR_USUARIO: TIntegerField;
    fdqryTB_CHEQUE_RECEBIDOCHR_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField;
    fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM: TStringField;
    fdqryTB_CHEQUE_RECEBIDOCHR_ID_ORIGEM: TIntegerField;
    fdqryTB_CHEQUE_RECEBIDOCHR_BORDERO_PAGAMENTO: TIntegerField;
    fdqryTB_CHEQUE_RECEBIDOCHR_SELECIONADO: TStringField;
    fdqryLISTA_CHEQUE_REC_ITEMCHRI_EMPRESA: TIntegerField;
    fdqryLISTA_CHEQUE_REC_ITEMCHRI_CHEQUE_RECEBIDO: TIntegerField;
    fdqryLISTA_CHEQUE_REC_ITEMCHRI_SEQUENCIAL: TIntegerField;
    fdqryLISTA_CHEQUE_REC_ITEMCHRI_ACAO: TStringField;
    fdqryLISTA_CHEQUE_REC_ITEMCHRI_HISTORICO: TStringField;
    fdqryLISTA_CHEQUE_REC_ITEMCHRI_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_CHEQUE_REC_ITEMCHRI_ORIGEM_MOVIMENTO: TStringField;
    fdqryLISTA_CHEQUE_REC_ITEMCHRI_ORIGEM_NUMERO: TIntegerField;
    fdqryLISTA_CHEQUE_REC_ITEMCHRI_USUARIO: TIntegerField;
    fdqryLISTA_CHEQUE_REC_ITEMUSU_NOME: TStringField;
    fdqryLISTA_CHEQUE_REC_ITEMCHRI_DT_ACAO: TDateField;
    fdqryTB_CHEQUE_RECEBIDOCHR_OBSERVACAO: TBlobField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_BANCO: TStringField;
    fdqryTB_CHEQUE_RECEBIDOCHR_BANCO: TStringField;
    fdqrySEL_CHEQUE_RECEBIDO: TFDQuery;
    dsSEL_CHEQUE_RECEBIDO: TDataSource;
    fdqrySEL_CHEQUE_RECEBIDOCHR_ID: TIntegerField;
    fdqrySEL_CHEQUE_RECEBIDOCHR_CLIENTE: TIntegerField;
    fdqrySEL_CHEQUE_RECEBIDOCHR_STATUS: TStringField;
    fdqrySEL_CHEQUE_RECEBIDOCHR_SITUACAO: TStringField;
    fdqrySEL_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField;
    fdqrySEL_CHEQUE_RECEBIDOCHR_BANCO: TStringField;
    fdqrySEL_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField;
    fdqrySEL_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField;
    fdqrySEL_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE: TBCDField;
    fdqrySEL_CHEQUE_RECEBIDOCHR_DT_EMISSAO: TDateField;
    fdqrySEL_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO: TDateField;
    fdqrySEL_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField;
    fdqrySEL_CHEQUE_RECEBIDOCHR_SELECIONADO: TStringField;
    fdqrySEL_CHEQUE_RECEBIDOCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_BORDERO_DEPOSITO: TIntegerField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_BORDERO_PAGAMENTO: TIntegerField;
    fdqryTB_CHEQUE_RECEBIDOCHR_BORDERO_DEPOSITO: TIntegerField;
    fdqrySEL_CHEQUE_RECEBIDOBCO_NOME_BANCO: TStringField;
    fdqryTB_CHEQUE_RECEBIDOCHR_CMC7: TStringField;
    fdqryRel_Cheque_Recebido: TFDQuery;
    fdqryRel_Cheque_RecebidoCHR_ID: TIntegerField;
    fdqryRel_Cheque_RecebidoCHR_CLIENTE: TIntegerField;
    fdqryRel_Cheque_RecebidoCHR_NUMERO_CHEQUE: TStringField;
    fdqryRel_Cheque_RecebidoCHR_NUMERO_AGENCIA: TStringField;
    fdqryRel_Cheque_RecebidoCHR_NUMERO_CONTA: TStringField;
    fdqryRel_Cheque_RecebidoCHR_BANCO: TStringField;
    fdqryRel_Cheque_RecebidoCHR_VALOR_CHEQUE: TBCDField;
    fdqryRel_Cheque_RecebidoCHR_DT_EMISSAO: TDateField;
    fdqryRel_Cheque_RecebidoCHR_DT_VENCIMENTO: TDateField;
    fdqryRel_Cheque_RecebidoCLI_RSOCIAL_NOME: TStringField;
    fdqryRel_Cheque_RecebidoCHR_STATUS: TStringField;
    fdqryRel_Cheque_RecebidoCHR_SITUACAO: TStringField;
    fdqryRel_Cheque_RecebidoDATA_ULTIMO_PROCESSAMENTO: TDateField;
    fdqryPESQUISA_CMC7: TFDQuery;
    dsPESQUISA_CMC7: TDataSource;
    fdqryPESQUISA_CMC7CHR_STATUS: TStringField;
    fdqryPESQUISA_CMC7CHR_SITUACAO: TStringField;
    fdqryPESQUISA_CMC7CHR_ID: TIntegerField;
    fdqryPESQUISA_CMC7CHR_CMC7: TStringField;
    fdqryPESQUISA_CMC7CHR_BANCO: TStringField;
    fdqryPESQUISA_CMC7CHR_NUMERO_AGENCIA: TStringField;
    fdqryPESQUISA_CMC7CHR_NUMERO_CONTA: TStringField;
    fdqryPESQUISA_CMC7CHR_NUMERO_CHEQUE: TStringField;
    fdqryPESQUISA_CMC7CHR_VALOR_CHEQUE: TBCDField;
    fdqryPESQUISA_CMC7CHR_DT_EMISSAO: TDateField;
    fdqryPESQUISA_CMC7CHR_DT_VENCIMENTO: TDateField;
    fdqryPESQUISA_CMC7CHR_VENCIMENTO_ORIGINAL: TDateField;
    fdqryPESQUISA_CMC7CHR_CLIENTE: TIntegerField;
    fdqryPESQUISA_CMC7CHR_TIPO_CHEQUE: TStringField;
    frxdbdtstRel_Cheque_Recebido: TfrxDBDataset;
    frxrprtRel_Cheque_Recebido: TfrxReport;
    fdqryRel_Cheque_RecebidoCHR_DATA_QUEBRA: TDateField;
    fdqryRel_Cheque_RecebidoPRAZOCHEQUE: TIntegerField;
    fdqryTB_CHEQUE_RECEBIDOCHR_CAIXA: TIntegerField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_FECHAMENTO: TIntegerField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_CAIXA: TIntegerField;
    fdqryLISTA_CHEQUE_RECEBIDOCAX_DESCRICAO: TStringField;
    fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_CREDITO: TIntegerField;
    fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_DEBITO: TIntegerField;
    fdqryTB_CHEQUE_RECEBIDOCHR_SISTEMA: TStringField;
    fdqryTB_CHEQUE_RECEBIDOCHR_PLANO_CONTAS: TIntegerField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_CMC7: TStringField;
    frxRelCartaAnuencia: TfrxReport;
    frxdbdtstCartaAnuencia: TfrxDBDataset;
    fdqryLISTA_CHEQUE_RECEBIDOCLI_CNPJ_CPF: TStringField;
    fdqryRel_Cheque_RecebidoEMT_CNPJ_CPF: TStringField;
    fdqryRel_Cheque_RecebidoEMT_RSOCIAL_NOME: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOEMT_CNPJ_CPF: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOEMT_RSOCIAL_NOME: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMChequeRecebido: TDMChequeRecebido;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.

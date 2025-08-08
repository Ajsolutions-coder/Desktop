unit UDMChequeEmitido;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, frxClass, frxDBSet;

type
  TDMChequeEmitido = class(TDataModule)
    fdtrnsChequeEmitido: TFDTransaction;
    fdqryLISTA_CHEQUE_EMITIDO: TFDQuery;
    fdqryTB_CHEQUE_EMITIDO: TFDQuery;
    dsLISTA_CHEQUE_EMITIDO: TDataSource;
    dsTB_CHEQUE_EMITIDO: TDataSource;
    fdqryTB_CHEQUE_EMITIDOCHE_EMPRESA: TIntegerField;
    fdqryTB_CHEQUE_EMITIDOCHE_ID: TIntegerField;
    fdqryTB_CHEQUE_EMITIDOCHE_FORNECEDOR: TIntegerField;
    fdqryTB_CHEQUE_EMITIDOCHE_STATUS: TStringField;
    fdqryTB_CHEQUE_EMITIDOCHE_SITUACAO: TStringField;
    fdqryTB_CHEQUE_EMITIDOCHE_CONTA_BANCARIA: TStringField;
    fdqryTB_CHEQUE_EMITIDOCHE_VALOR_CHEQUE: TBCDField;
    fdqryTB_CHEQUE_EMITIDOCHE_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_CHEQUE_EMITIDOCHE_DT_EMISSAO: TDateField;
    fdqryTB_CHEQUE_EMITIDOCHE_DT_VENCIMENTO: TDateField;
    fdqryTB_CHEQUE_EMITIDOCHE_DT_COMPESACAO: TDateField;
    fdqryTB_CHEQUE_EMITIDOCHE_OBSERVACAO: TBlobField;
    fdqryTB_CHEQUE_EMITIDOCHE_NOMINAL: TStringField;
    fdqryTB_CHEQUE_EMITIDOCHE_IMPRESSO: TStringField;
    fdqryTB_CHEQUE_EMITIDOCHE_ORIGEM: TStringField;
    fdqryTB_CHEQUE_EMITIDOCHE_ID_ORIGEM: TIntegerField;
    fdqryTB_CHEQUE_EMITIDOCHE_BORDERO_PAGAMENTO: TIntegerField;
    fdqryTB_CHEQUE_EMITIDOCHE_USUARIO: TIntegerField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_EMPRESA: TIntegerField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_ID: TIntegerField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_FORNECEDOR: TIntegerField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_STATUS: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_SITUACAO: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_CONTA_BANCARIA: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_VALOR_CHEQUE: TBCDField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_DT_EMISSAO: TDateField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_DT_VENCIMENTO: TDateField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_DT_COMPESACAO: TDateField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_OBSERVACAO: TBlobField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_NOMINAL: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_IMPRESSO: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_ORIGEM: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_ID_ORIGEM: TIntegerField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_BORDERO_PAGAMENTO: TIntegerField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_USUARIO: TIntegerField;
    fdqryLISTA_CHEQUE_EMITIDOFOR_RSOCIAL_NOME: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOBCO_NOME_BANCO: TStringField;
    dsLISTA_CHEQUE_EMITIDO_ITEM: TDataSource;
    fdqryLISTA_CHEQUE_EMITIDO_ITEM: TFDQuery;
    fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_EMPRESA: TIntegerField;
    fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_CHEQUE_EMITIDO: TIntegerField;
    fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_SEQUENCIAL: TIntegerField;
    fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_ACAO: TStringField;
    fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_DT_ACAO: TDateField;
    fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_HISTORICO: TStringField;
    fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_ORIGEM_MOVIMENTO: TStringField;
    fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_ORIGEM_NUMERO: TIntegerField;
    fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_USUARIO: TIntegerField;
    fdqryLISTA_CHEQUE_EMITIDO_ITEMUSU_NOME: TStringField;
    fdqryTB_CHEQUE_EMITIDOCHE_CMC7: TStringField;
    fdqryTB_CHEQUE_EMITIDOCHE_BANCO: TStringField;
    fdqryTB_CHEQUE_EMITIDOCHE_BANCO_AGENCIA: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_BANCO: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_BANCO_AGENCIA: TStringField;
    fdqryTB_CHEQUE_EMITIDOCHE_NUMERO_CHEQUE: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_NUMERO_CHEQUE: TStringField;
    fdqryTB_CHEQUE_EMITIDOCHE_CAIXA: TIntegerField;
    fdqryRel_Cheque_Emitido: TFDQuery;
    frxdbdtstRel_Cheque_Emitido: TfrxDBDataset;
    frxrprtRel_Cheque_Emitido: TfrxReport;
    fdqryRel_Cheque_EmitidoCHE_ID: TIntegerField;
    fdqryRel_Cheque_EmitidoCHE_FORNECEDOR: TIntegerField;
    fdqryRel_Cheque_EmitidoCHR_STATUS: TStringField;
    fdqryRel_Cheque_EmitidoCHE_NUMERO_CHEQUE: TStringField;
    fdqryRel_Cheque_EmitidoCHE_BANCO_AGENCIA: TStringField;
    fdqryRel_Cheque_EmitidoCHE_CONTA_BANCARIA: TStringField;
    fdqryRel_Cheque_EmitidoCHE_BANCO: TStringField;
    fdqryRel_Cheque_EmitidoCHE_VALOR_CHEQUE: TBCDField;
    fdqryRel_Cheque_EmitidoCHE_DT_EMISSAO: TDateField;
    fdqryRel_Cheque_EmitidoCHE_DT_VENCIMENTO: TDateField;
    fdqryRel_Cheque_EmitidoPRAZOCHEQUE: TIntegerField;
    fdqryRel_Cheque_EmitidoFOR_RSOCIAL_NOME: TStringField;
    fdqryRel_Cheque_EmitidoCHR_DATA_QUEBRA: TDateField;
    fdqryRel_Cheque_EmitidoBCO_NOME_BANCO: TStringField;
    fdqryRel_Cheque_EmitidoCHE_DT_COMPESACAO: TDateField;
    fdqryTB_CHEQUE_EMITIDOCHE_CONTA_CREDITO: TIntegerField;
    fdqryTB_CHEQUE_EMITIDOCHE_CONTA_DEBITO: TIntegerField;
    fdqryTB_CHEQUE_EMITIDOCHE_SISTEMA: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_SISTEMA: TStringField;
    fdmtbCHEQUES: TFDMemTable;
    dsCHEQUES: TDataSource;
    fdmtbCHEQUESCHQ_VALOR: TCurrencyField;
    fdmtbCHEQUESCHQ_DT_VENCTO: TDateField;
    fdmtbCHEQUESCHQ_NUMERO: TIntegerField;
    fdmtbCHEQUESCHQ_SISTEMA: TStringField;
    fdqryRel_Cheque_EmitidoCHE_SISTEMA: TStringField;
    fdmtbCHEQUESCHQ_NOMINAL: TStringField;
    fdmtbCHEQUESCHQ_OBS: TBlobField;
    fdqryIMPRIMIR_CHEQUE: TFDQuery;
    frxdbIMPRIMIR_CHEQUE: TfrxDBDataset;
    frxIMPRIMIR_CHEQUE: TfrxReport;
    fdqryIMPRIMIR_CHEQUECHE_ID: TIntegerField;
    fdqryIMPRIMIR_CHEQUECHE_NUMERO_CHEQUE: TStringField;
    fdqryIMPRIMIR_CHEQUECHE_BANCO_AGENCIA: TStringField;
    fdqryIMPRIMIR_CHEQUECHE_CONTA_BANCARIA: TStringField;
    fdqryIMPRIMIR_CHEQUECHE_BANCO: TStringField;
    fdqryIMPRIMIR_CHEQUECHE_VALOR_CHEQUE: TBCDField;
    fdqryIMPRIMIR_CHEQUECHE_DT_EMISSAO: TDateField;
    fdqryIMPRIMIR_CHEQUECHE_DT_VENCIMENTO: TDateField;
    fdqryIMPRIMIR_CHEQUECHE_DT_COMPESACAO: TDateField;
    fdqryIMPRIMIR_CHEQUEPRAZOCHEQUE: TIntegerField;
    fdqryIMPRIMIR_CHEQUEFOR_RSOCIAL_NOME: TStringField;
    fdqryIMPRIMIR_CHEQUEBCO_NOME_BANCO: TStringField;
    fdqryIMPRIMIR_CHEQUECHE_OBSERVACAO: TBlobField;
    fdqryIMPRIMIR_CHEQUECHE_NOMINAL: TStringField;
    fdqryRel_Cheque_EmitidoCHE_NOMINAL: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_SELECIONAR: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMChequeEmitido: TDMChequeEmitido;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.

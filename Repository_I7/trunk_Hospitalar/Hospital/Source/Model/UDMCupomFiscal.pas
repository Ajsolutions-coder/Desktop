unit UDMCupomFiscal;

interface

uses
  System.Classes,

  Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  frxClass, frxDBSet;

type
  TDMCupomFiscal = class(TDataModule)
    fdtrnsCupomFiscal: TFDTransaction;
    fdqryTB_CUPOM_FISCAL: TFDQuery;
    fdqryTB_CUPOM_FISCAL_ITEM: TFDQuery;
    dsTB_CUPOM_FISCAL: TDataSource;
    dsTB_CUPOM_FISCAL_ITEM: TDataSource;
    fdqryLISTA_CUPOM_FISCAL: TFDQuery;
    dsLISTA_CUPOM_FISCAL: TDataSource;
    dsLISTA_CUPOM_FISCAL_ITEM: TDataSource;
    fdqryLISTA_CUPOM_FISCAL_ITEM: TFDQuery;
    fdqryLISTA_CUPOM_FISCALCFI_EMPRESA: TIntegerField;
    fdqryLISTA_CUPOM_FISCALCFI_ID: TIntegerField;
    fdqryLISTA_CUPOM_FISCALCFI_NRCUPOM: TStringField;
    fdqryLISTA_CUPOM_FISCALCFI_SITUACAO: TStringField;
    fdqryLISTA_CUPOM_FISCALCFI_COO: TStringField;
    fdqryLISTA_CUPOM_FISCALCFI_DT_EMISSAO: TDateField;
    fdqryLISTA_CUPOM_FISCALCFI_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_CUPOM_FISCALCFI_VALOR_TOTAL: TBCDField;
    fdqryLISTA_CUPOM_FISCALCFI_VALOR_TROCO: TBCDField;
    fdqryLISTA_CUPOM_FISCALCFI_NR_ORCAMENTO: TIntegerField;
    fdqryLISTA_CUPOM_FISCALCFI_NR_COMANDA: TIntegerField;
    fdqryLISTA_CUPOM_FISCALCFI_CLIENTE: TIntegerField;
    fdqryLISTA_CUPOM_FISCALCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_CUPOM_FISCALCFI_VENDEDOR: TIntegerField;
    fdqryLISTA_CUPOM_FISCALVDR_FANTASIA_APELIDO: TStringField;
    fdqryLISTA_CUPOM_FISCALCFI_ECF: TIntegerField;
    fdqryLISTA_CUPOM_FISCALECF_NUMERO_SERIE: TStringField;
    fdqryLISTA_CUPOM_FISCAL_ITEMCFII_EMPRESA: TIntegerField;
    fdqryLISTA_CUPOM_FISCAL_ITEMCFII_CUPOM_FISCAL: TIntegerField;
    fdqryLISTA_CUPOM_FISCAL_ITEMCFII_SEQUENCIAL: TIntegerField;
    fdqryLISTA_CUPOM_FISCAL_ITEMCFII_PRODUTO: TIntegerField;
    fdqryLISTA_CUPOM_FISCAL_ITEMPRD_DESCRICAO: TStringField;
    fdqryLISTA_CUPOM_FISCAL_ITEMCFII_UNIDADE: TStringField;
    fdqryLISTA_CUPOM_FISCAL_ITEMCFII_QUANTIDADE: TFMTBCDField;
    fdqryLISTA_CUPOM_FISCAL_ITEMCFII_VALOR_UNITARIO: TBCDField;
    fdqryLISTA_CUPOM_FISCAL_ITEMCFII_VALOR_TOTAL: TBCDField;
    fdqryLISTA_CUPOM_FISCAL_ITEMCFII_TRIBUTACAO: TStringField;
    fdqryLISTA_CUPOM_FISCAL_ITEMCFII_SITUACAO: TStringField;
    fdqryLISTA_CUPOM_FISCAL_ITEMCFII_SUB_TOTAL: TBCDField;
    fdqryREL_CUPOM: TFDQuery;
    frxdbdtstREL_CUPOM: TfrxDBDataset;
    frxrprtREL_CUPOM_ANALITICO: TfrxReport;
    fdqryREL_CUPOMCFI_EMPRESA: TIntegerField;
    fdqryREL_CUPOMCFI_ID: TIntegerField;
    fdqryREL_CUPOMCFI_NRCUPOM: TStringField;
    fdqryREL_CUPOMCFI_SITUACAO: TStringField;
    fdqryREL_CUPOMCFI_CCF: TStringField;
    fdqryREL_CUPOMCFI_COO: TStringField;
    fdqryREL_CUPOMCFI_DT_EMISSAO: TDateField;
    fdqryREL_CUPOMCFI_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryREL_CUPOMCFI_VALOR_TOTAL: TBCDField;
    fdqryREL_CUPOMCFI_VALOR_TROCO: TBCDField;
    fdqryREL_CUPOMCFI_VALOR_PAGO: TBCDField;
    fdqryREL_CUPOMCFI_NR_ORCAMENTO: TIntegerField;
    fdqryREL_CUPOMCFI_NR_COMANDA: TIntegerField;
    fdqryREL_CUPOMCFI_CLIENTE: TIntegerField;
    fdqryREL_CUPOMCLI_RSOCIAL_NOME: TStringField;
    fdqryREL_CUPOMCFI_VENDEDOR: TIntegerField;
    fdqryREL_CUPOMVDR_FANTASIA_APELIDO: TStringField;
    fdqryREL_CUPOMCFI_ECF: TIntegerField;
    fdqryREL_CUPOMECF_NUMERO_CX: TStringField;
    fdqryREL_CUPOMECF_NUMERO_SERIE: TStringField;
    fdqryREL_CUPOMECF_DESCRICAO: TStringField;
    fdqryREL_CUPOM_ITEM: TFDQuery;
    frxdbdtstREL_CUPOM_ITEM: TfrxDBDataset;
    fdqryREL_CUPOM_ITEMCFII_EMPRESA: TIntegerField;
    fdqryREL_CUPOM_ITEMCFII_CUPOM_FISCAL: TIntegerField;
    fdqryREL_CUPOM_ITEMCFII_SEQUENCIAL: TIntegerField;
    fdqryREL_CUPOM_ITEMCFII_PRODUTO: TIntegerField;
    fdqryREL_CUPOM_ITEMPRD_DESCRICAO: TStringField;
    fdqryREL_CUPOM_ITEMCFII_UNIDADE: TStringField;
    fdqryREL_CUPOM_ITEMCFII_QUANTIDADE: TFMTBCDField;
    fdqryREL_CUPOM_ITEMCFII_VOLUMES: TIntegerField;
    fdqryREL_CUPOM_ITEMCFII_VALOR_UNITARIO: TBCDField;
    fdqryREL_CUPOM_ITEMCFII_VALOR_TOTAL: TBCDField;
    fdqryREL_CUPOM_ITEMCFII_TRIBUTACAO: TStringField;
    fdqryREL_CUPOM_ITEMCFII_SITUACAO: TStringField;
    fdqryREL_CUPOM_ITEMCFII_SUB_TOTAL: TBCDField;
    fdqryREL_CUPOM_ITEMCFII_ALIQUOTA: TBCDField;
    fdqryREL_CUPOM_ITEMCFII_VALOR_DESCONTO: TBCDField;
    fdqryREL_CUPOM_ITEMCFII_VALOR_ACRESCIMO: TBCDField;
    fdqryREL_CUPOM_ITEMCFII_DESCONTO_RATEADO: TBCDField;
    fdqryREL_CUPOM_ITEMCFII_ACRESCIMO_RATEADO: TBCDField;
    fdqryREL_CUPOM_ITEMCFII_INDICADOR_DESCONTO: TStringField;
    fdqryREL_CUPOM_ITEMCFII_INDICADOR_ACRESCIMO: TStringField;
    fdqryREL_CUPOM_ITEMCFII_DESC_ACRE: TBCDField;
    fdqryREL_CUPOM_ITEMCFII_TIPO: TStringField;
    fdqryREL_CUPOM_ITEMCFII_PRODUTO_DIGITADO: TStringField;
    frxrprtREL_CUPOM_SINTETICO: TfrxReport;
    fdqryLISTA_CUPOM_FISCAL_ITEMCFII_PRODUTO_DIGITADO: TStringField;
    fdqryLISTA_CUPOM_FISCAL_ITEMCFII_DESCONTO_ITEM: TBCDField;
    fdqryLISTA_CUPOM_FISCAL_ITEMCFII_ACRESCIMO_ITEM: TBCDField;
    fdqryTB_CUPOM_FISCALCFI_EMPRESA: TIntegerField;
    fdqryTB_CUPOM_FISCALCFI_ID: TIntegerField;
    fdqryTB_CUPOM_FISCALCFI_NRCUPOM: TStringField;
    fdqryTB_CUPOM_FISCALCFI_SITUACAO: TStringField;
    fdqryTB_CUPOM_FISCALCFI_CCF: TStringField;
    fdqryTB_CUPOM_FISCALCFI_COO: TStringField;
    fdqryTB_CUPOM_FISCALCFI_DT_EMISSAO: TDateField;
    fdqryTB_CUPOM_FISCALCFI_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_CUPOM_FISCALCFI_SUB_TOTAL: TBCDField;
    fdqryTB_CUPOM_FISCALCFI_VALOR_TOTAL: TBCDField;
    fdqryTB_CUPOM_FISCALCFI_VALOR_TROCO: TBCDField;
    fdqryTB_CUPOM_FISCALCFI_VALOR_PAGO: TBCDField;
    fdqryTB_CUPOM_FISCALCFI_DESCONTO_TOTAL: TBCDField;
    fdqryTB_CUPOM_FISCALCFI_ACRESCIMO_TOTAL: TBCDField;
    fdqryTB_CUPOM_FISCALCFI_NR_ORCAMENTO: TIntegerField;
    fdqryTB_CUPOM_FISCALCFI_NR_COMANDA: TIntegerField;
    fdqryTB_CUPOM_FISCALCFI_CLIENTE: TIntegerField;
    fdqryTB_CUPOM_FISCALCFI_VENDEDOR: TIntegerField;
    fdqryTB_CUPOM_FISCALCFI_ECF: TIntegerField;
    fdqryTB_CUPOM_FISCAL_ITEMCFII_EMPRESA: TIntegerField;
    fdqryTB_CUPOM_FISCAL_ITEMCFII_CUPOM_FISCAL: TIntegerField;
    fdqryTB_CUPOM_FISCAL_ITEMCFII_SEQUENCIAL: TIntegerField;
    fdqryTB_CUPOM_FISCAL_ITEMCFII_PRODUTO: TIntegerField;
    fdqryTB_CUPOM_FISCAL_ITEMCFII_PRODUTO_DIGITADO: TStringField;
    fdqryTB_CUPOM_FISCAL_ITEMCFII_UNIDADE: TStringField;
    fdqryTB_CUPOM_FISCAL_ITEMCFII_QUANTIDADE: TFMTBCDField;
    fdqryTB_CUPOM_FISCAL_ITEMCFII_VOLUMES: TIntegerField;
    fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_UNITARIO: TBCDField;
    fdqryTB_CUPOM_FISCAL_ITEMCFII_VALOR_TOTAL: TBCDField;
    fdqryTB_CUPOM_FISCAL_ITEMCFII_TRIBUTACAO: TStringField;
    fdqryTB_CUPOM_FISCAL_ITEMCFII_SITUACAO: TStringField;
    fdqryTB_CUPOM_FISCAL_ITEMCFII_SUB_TOTAL: TBCDField;
    fdqryTB_CUPOM_FISCAL_ITEMCFII_DESCONTO_ITEM: TBCDField;
    fdqryTB_CUPOM_FISCAL_ITEMCFII_ACRESCIMO_ITEM: TBCDField;
    fdqryREL_CUPOM_PGTO: TFDQuery;
    frxdbdtstREL_CUPOM_PGTO: TfrxDBDataset;
    fdqryREL_CUPOM_PGTOCFIP_EMPRESA: TIntegerField;
    fdqryREL_CUPOM_PGTOCFIP_ECF: TIntegerField;
    fdqryREL_CUPOM_PGTOCFIP_CUPOM_FISCAL: TIntegerField;
    fdqryREL_CUPOM_PGTOCFIP_PARCELA: TIntegerField;
    fdqryREL_CUPOM_PGTOCFIP_FORMA_PAGTO: TIntegerField;
    fdqryREL_CUPOM_PGTOCFIP_VALOR: TBCDField;
    fdqryREL_CUPOM_PGTOCFIP_STATUS: TStringField;
    fdqryREL_CUPOM_PGTOCFIP_ESPECIE_MOEDA: TStringField;
    fdqryREL_CUPOM_PGTOECFF_DESCRICAO: TStringField;
    fdmPromissorias: TFDMemTable;
    fdqryPromissoriasPRO_EMPRESA: TStringField;
    fdqryPromissoriasPRO_EMPRESA_DADOS: TMemoField;
    fdqryPromissoriasPRO_EMPRESA_CNPJ: TStringField;
    fdqryPromissoriasPRO_EMPRESA_RAZAO: TStringField;
    fdqryPromissoriasPRO_ORDEM: TIntegerField;
    fdqryPromissoriasPRO_DOCUMENTO: TStringField;
    fdqryPromissoriasPRO_NUMERO_VENDA: TStringField;
    fdqryPromissoriasPRO_DT_EMISSAO: TDateField;
    fdqryPromissoriasPRO_DT_VENCIMENTO: TDateField;
    fdqryPromissoriasPRO_VALOR: TCurrencyField;
    fdqryPromissoriasPRO_EXTENSO: TMemoField;
    fdqryPromissoriasPRO_SACADO: TStringField;
    fdqryPromissoriasPRO_CNPJ_CPF_SACADO: TStringField;
    fdqryPromissoriasPRO_END_SACADO: TStringField;
    fdqryPromissoriasPRO_BAI_SACADO: TStringField;
    fdqryPromissoriasPRO_CID_SACADO: TStringField;
    fdqryPromissoriasPRO_EST_SACADO: TStringField;
    fdqryPromissoriasPRO_CEP_SACADO: TStringField;
    fdqryPromissoriasPRO_TEL_SACADO: TStringField;
    fdqryPromissoriasPRO_VENDEDOR: TStringField;
    fdqryIMP_PROMISSORIAS: TFDQuery;
    fdqryIMP_PROMISSORIASREC_ID: TIntegerField;
    fdqryIMP_PROMISSORIASREC_EMPRESA: TIntegerField;
    fdqryIMP_PROMISSORIASREC_STATUS: TStringField;
    fdqryIMP_PROMISSORIASREC_CLIENTE: TIntegerField;
    fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO: TDateField;
    fdqryIMP_PROMISSORIASREC_DT_EMISSAO: TDateField;
    fdqryIMP_PROMISSORIASREC_ORIGEM: TStringField;
    fdqryIMP_PROMISSORIASREC_ID_ORIGEM: TIntegerField;
    fdqryIMP_PROMISSORIASREC_DOCUMENTO: TStringField;
    fdqryIMP_PROMISSORIASVALOR_DOCUMENTO: TBCDField;
    fdqryIMP_PROMISSORIASREC_VENDEDOR: TIntegerField;
    fdqryIMP_PROMISSORIASVDR_FANTASIA_APELIDO: TStringField;
    frxdbdtstPromissorias: TfrxDBDataset;
    frxImprimir_Promissoria: TfrxReport;
    fdqryLISTA_CUPOM_PGTO: TFDQuery;
    dsLISTA_CUPOM_PGTO: TDataSource;
    fdqryLISTA_CUPOM_PGTOCFIP_VALOR: TBCDField;
    fdqryLISTA_CUPOM_PGTOECFF_DESCRICAO: TStringField;
    fdqryREL_CUPOM_RESUMO: TFDQuery;
    fdqryREL_CUPOM_RESUMOCFII_TRIBUTACAO: TStringField;
    fdqryREL_CUPOM_RESUMOCFII_SITUACAO: TStringField;
    fdqryREL_CUPOM_RESUMOCFII_VALOR_TOTAL: TBCDField;
    frxdbREL_CUPOM_RESUMO: TfrxDBDataset;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCupomFiscal: TDMCupomFiscal;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.

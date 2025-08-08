unit UDMRCPE;

interface

uses
  System.SysUtils, System.Classes, UDMBase, Data.DB, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, frxClass, frxDBSet;

type
  TDMRCPE = class(TDataModule)
    fdtrnsRCPE: TFDTransaction;
    fdqryTB_RCPE: TFDQuery;
    dsTB_RCPE: TDataSource;
    fdqryLISTA_RCPE: TFDQuery;
    dsLISTA_RCPE: TDataSource;
    fdqryLISTA_RCPE_PRODUTO: TFDQuery;
    dsLISTA_RCPE_PRODUTO: TDataSource;
    fdqryLISTA_RCPE_MOVIMENTOS: TFDQuery;
    dsLISTA_RCPE_MOVIMENTOS: TDataSource;
    fdqryLISTA_RCPE_PRODUTORCPEP_EMPRESA: TIntegerField;
    fdqryLISTA_RCPE_PRODUTORCPEP_RCPE: TIntegerField;
    fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO: TIntegerField;
    fdqryLISTA_RCPE_PRODUTORCPEP_TOTAL_ENT: TBCDField;
    fdqryLISTA_RCPE_PRODUTORCPEP_TOTAL_SAIDA: TBCDField;
    fdqryLISTA_RCPE_PRODUTOPRD_DESCRICAO: TStringField;
    fdqryLISTA_RCPE_PRODUTOPRD_TIPO_PRODUTO: TStringField;
    fdqryLISTA_RCPERCPE_EMPRESA: TIntegerField;
    fdqryLISTA_RCPERCPE_ID: TIntegerField;
    fdqryLISTA_RCPERCPE_USUARIO: TIntegerField;
    fdqryLISTA_RCPERCPE_DT_EMISSAO: TDateField;
    fdqryLISTA_RCPERCPE_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_RCPERCPE_MES: TIntegerField;
    fdqryLISTA_RCPERCPE_ANO: TIntegerField;
    fdqryLISTA_RCPERCPE_DT_INICIAL: TDateField;
    fdqryLISTA_RCPERCPE_DT_FINAL: TDateField;
    fdqryLISTA_RCPERCPE_STATUS: TStringField;
    fdqryLISTA_RCPERCPE_TOTAL_ENTRADAS: TBCDField;
    fdqryLISTA_RCPERCPE_TOTAL_SAIDAS: TBCDField;
    fdqryTB_RCPERCPE_EMPRESA: TIntegerField;
    fdqryTB_RCPERCPE_ID: TIntegerField;
    fdqryTB_RCPERCPE_USUARIO: TIntegerField;
    fdqryTB_RCPERCPE_DT_EMISSAO: TDateField;
    fdqryTB_RCPERCPE_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_RCPERCPE_MES: TIntegerField;
    fdqryTB_RCPERCPE_ANO: TIntegerField;
    fdqryTB_RCPERCPE_DT_INICIAL: TDateField;
    fdqryTB_RCPERCPE_DT_FINAL: TDateField;
    fdqryTB_RCPERCPE_STATUS: TStringField;
    fdqryTB_RCPERCPE_TOTAL_ENTRADAS: TBCDField;
    fdqryTB_RCPERCPE_TOTAL_SAIDAS: TBCDField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_EMPRESA: TIntegerField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_RCPE: TIntegerField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_PRODUTO: TIntegerField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_ESP: TStringField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_NUMERO: TIntegerField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_DATA: TDateField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_CFOP: TStringField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_SAIDA_ENT: TStringField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_COD: TIntegerField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_QTDE: TBCDField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_VALOR: TBCDField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_VALOR_IPI: TBCDField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_ESTOQUE: TBCDField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_OBS: TBlobField;
    fdqryLISTA_RCPE_PRODUTORCPEP_NCM: TStringField;
    fdqryLISTA_RCPE_PRODUTORCPEP_UN: TStringField;
    fdqryLISTA_PRODUTO: TFDQuery;
    fdqryLISTA_PRODUTOPRDT_PRODUTO: TIntegerField;
    fdqryLISTA_PRODUTOPRD_NCM: TStringField;
    fdqryLISTA_PRODUTOPRD_UN_VENDA: TStringField;
    fdqryLISTA_MOV_PRODUTOS: TFDQuery;
    fdqryLISTA_MOV_PRODUTOSPMNF_TIPO: TStringField;
    fdqryLISTA_MOV_PRODUTOSPMNF_SEQUENCIA: TIntegerField;
    fdqryLISTA_MOV_PRODUTOSPMNF_DT_MOVIMENTO: TDateField;
    fdqryLISTA_MOV_PRODUTOSPMNF_QUANTIDADE: TBCDField;
    fdqryLISTA_MOV_PRODUTOSPMNF_ORIGEM_NUMERO: TIntegerField;
    fdqryLISTA_MOV_PRODUTOSPMNF_ORIGEM_MOVIMENTO: TStringField;
    fdqryLISTA_MOV_PRODUTOSCFOP: TStringField;
    fdqryLISTA_MOV_PRODUTOSVALOR_TOTAL: TBCDField;
    fdqryLISTA_MOV_PRODUTOSVALOR_IPI: TBCDField;
    fdqryLISTA_MOV_PRODUTOSSERIE: TStringField;
    fdqryLISTA_MOV_PRODUTOSNUMERO: TIntegerField;
    fdqryLISTA_MOV_PRODUTOSCOD: TIntegerField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_SERIE: TStringField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_SEQ: TIntegerField;
    fdqryLISTA_RCPE_PRODUTORCPEP_ESTOQUE_ANT: TBCDField;
    fdqryLISTA_RCPE_PRODUTORCPEP_ESTOQUE: TBCDField;
    fdqryLISTA_MOV_PRODUTOSPRD_TIPO_PRODUTO: TStringField;
    fdqryLISTA_RCPE_PRODUTORCPEP_VALOR_UN: TBCDField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEM_VALOR_UN: TBCDField;
    frxrprtRCPE: TfrxReport;
    frxdbdtstLISTA_RCPE_MOVIMENTOS: TfrxDBDataset;
    fdqryLISTA_RCPE_MOVIMENTOSEMP_RAZAO_SOCIAL: TStringField;
    fdqryLISTA_RCPE_MOVIMENTOSEMP_CNPJ: TStringField;
    fdqryLISTA_RCPE_MOVIMENTOSEMP_IE: TStringField;
    fdqryLISTA_RCPE_MOVIMENTOSPRD_DESCRICAO: TStringField;
    fdqryLISTA_RCPE_MOVIMENTOSPRD_UN_VENDA: TStringField;
    fdqryLISTA_RCPE_MOVIMENTOSPRD_NCM: TStringField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPEP_ESTOQUE_ANT: TBCDField;
    fdqryLISTA_RCPE_MOVIMENTOSRCPE_DT_INICIAL: TDateField;
    fdqryLISTA_PRODUTOPRD_TIPO_PRODUTO: TStringField;
    fdqryLISTA_MOV_PRODUTOSSTATUS: TStringField;
    fdqryLISTA_RCPE_PRODUTOPRD_PRECO_VENDA: TBCDField;
    fdqryLISTA_RCPE_PRODUTOPRD_PRECO_CUSTO: TBCDField;
    fdqryLISTA_RCPE_PRODUTOPRD_LUCRO: TBCDField;
    frxREL_A_F_RCPE: TfrxReport;
    fdmAberturaFechamento: TFDMemTable;
    frxdbdtstPedidoCapa: TfrxDBDataset;
    fdqryAberturaFechamentoRCPE_EMPRESA: TStringField;
    fdqryAberturaFechamentoRCPE_IE: TStringField;
    fdqryAberturaFechamentoRCPE_CNPJ: TStringField;
    fdqryAberturaFechamentoRCPE_FOLHA_INICIAL: TStringField;
    fdqryAberturaFechamentoRCPE_FOLHA_FINAL: TStringField;
    fdqryAberturaFechamentoRCPE_LIVRO: TStringField;
    fdqryAberturaFechamentoRCPE_FOLHA_EXTENSO: TStringField;
    fdqryAberturaFechamentoRCPE_DATA_ABERTURA: TStringField;
    fdqryAberturaFechamentoRCPE_PROPRIETARIO: TStringField;
    fdqryAberturaFechamentoRCPE_CPF_PROPRIETARIO: TStringField;
    fdqryAberturaFechamentoRCPE_CONTADOR: TStringField;
    fdqryAberturaFechamentoRCPE_CPF_CONTADOR: TStringField;
    fdqryAberturaFechamentoRCPE_ENDERECO: TStringField;
    fdqryAberturaFechamentoRCPE_BAIRRO: TStringField;
    fdqryAberturaFechamentoRCPE_CIDADE: TStringField;
    fdqryAberturaFechamentoRCPE_ESTADO: TStringField;
    fdqryAberturaFechamentoRCPE_DATA_FECHAMENTO: TStringField;
    fdqryREL_RCPE_MOVIMENTOS: TFDQuery;
    dsREL_RCPE_MOVIMENTOS: TDataSource;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_EMPRESA: TIntegerField;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_RCPE: TIntegerField;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_PRODUTO: TIntegerField;
    fdqryREL_RCPE_MOVIMENTOSEMP_RAZAO_SOCIAL: TStringField;
    fdqryREL_RCPE_MOVIMENTOSEMP_CNPJ: TStringField;
    fdqryREL_RCPE_MOVIMENTOSEMP_IE: TStringField;
    fdqryREL_RCPE_MOVIMENTOSPRD_DESCRICAO: TStringField;
    fdqryREL_RCPE_MOVIMENTOSPRD_UN_VENDA: TStringField;
    fdqryREL_RCPE_MOVIMENTOSPRD_NCM: TStringField;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_SEQ: TIntegerField;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_ESP: TStringField;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_SERIE: TStringField;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_NUMERO: TIntegerField;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_DATA: TDateField;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_CFOP: TStringField;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_SAIDA_ENT: TStringField;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_COD: TIntegerField;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_QTDE: TBCDField;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_VALOR: TBCDField;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_VALOR_IPI: TBCDField;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_ESTOQUE: TBCDField;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_VALOR_UN: TBCDField;
    fdqryREL_RCPE_MOVIMENTOSRCPEM_OBS: TBlobField;
    fdqryREL_RCPE_MOVIMENTOSRCPE_DT_INICIAL: TDateField;
    fdqryREL_RCPE_MOVIMENTOSRCPEP_ESTOQUE_ANT: TBCDField;
    fdqryRCPE_GRUPO: TFDQuery;
    frxdbRCPE_GRUPO: TfrxDBDataset;
    frxRCPE_GRUPO: TfrxReport;
    fdqryREL_RCPE_MOVIMENTOSRCPE_DT_FINAL: TDateField;
    fdqryRCPE_GRUPORCPEP_PRODUTO: TIntegerField;
    fdqryRCPE_GRUPORCPEP_UN: TStringField;
    fdqryRCPE_GRUPOPRD_DESCRICAO: TStringField;
    fdqryRCPE_GRUPOPRD_GRUPO: TIntegerField;
    fdqryRCPE_GRUPOPGRU_DESCRICAO: TStringField;
    fdqryRCPE_GRUPORCPEP_TOTAL_ENT: TBCDField;
    fdqryRCPE_GRUPORCPEP_TOTAL_SAIDA: TBCDField;
    fdqryRCPE_GRUPORCPEP_ESTOQUE_ANT: TBCDField;
    fdqryRCPE_GRUPORCPEP_ESTOQUE_ATUAL: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMRCPE: TDMRCPE;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

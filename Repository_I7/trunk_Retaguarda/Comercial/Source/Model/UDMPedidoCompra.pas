unit UDMPedidoCompra;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Comp.DataSet, frxExportPDF, frxClass, frxDBSet,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, ACBrBase, ACBrMail;

type
  TDMPedidoCompra = class(TDataModule)
    fdtrnsPedidoCompra: TFDTransaction;
    fdqryLISTA_PEDIDO_COMPRA: TFDQuery;
    fdqryLISTA_PEDIDO_COMPRA_ITEM: TFDQuery;
    fdqryTB_PEDIDO_COMPRA: TFDQuery;
    fdqryTB_PEDIDO_COMPRA_ITEM: TFDQuery;
    dsLISTA_PEDIDO_COMPRA: TDataSource;
    dsTB_PEDIDO_COMPRA: TDataSource;
    dsLISTA_PEDIDO_COMPRA_ITEM: TDataSource;
    dsTB_PEDIDO_COMPRA_ITEM: TDataSource;
    fdqryTB_PEDIDO_COMPRAPDC_EMPRESA: TIntegerField;
    fdqryTB_PEDIDO_COMPRAPDC_ID: TIntegerField;
    fdqryTB_PEDIDO_COMPRAPDC_DT_EMISSAO: TDateField;
    fdqryTB_PEDIDO_COMPRAPDC_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_PEDIDO_COMPRAPDC_STATUS: TStringField;
    fdqryTB_PEDIDO_COMPRAPDC_DESTINO: TStringField;
    fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR: TIntegerField;
    fdqryTB_PEDIDO_COMPRAPDC_USUARIO: TIntegerField;
    fdqryTB_PEDIDO_COMPRAPDC_VALOR_TOTAL: TBCDField;
    fdqryTB_PEDIDO_COMPRAPDC_DT_ENVIO: TDateField;
    fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO: TDateField;
    fdqryLISTA_PEDIDO_COMPRAPDC_EMPRESA: TIntegerField;
    fdqryLISTA_PEDIDO_COMPRAPDC_ID: TIntegerField;
    fdqryLISTA_PEDIDO_COMPRAPDC_DT_EMISSAO: TDateField;
    fdqryLISTA_PEDIDO_COMPRAPDC_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_PEDIDO_COMPRAPDC_STATUS: TStringField;
    fdqryLISTA_PEDIDO_COMPRAPDC_DESTINO: TStringField;
    fdqryLISTA_PEDIDO_COMPRAPDC_FORNECEDOR: TIntegerField;
    fdqryLISTA_PEDIDO_COMPRAPDC_USUARIO: TIntegerField;
    fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_TOTAL: TBCDField;
    fdqryLISTA_PEDIDO_COMPRAPDC_DT_ENVIO: TDateField;
    fdqryLISTA_PEDIDO_COMPRAPDC_DT_RECEBIMENTO: TDateField;
    fdqryLISTA_PEDIDO_COMPRAFOR_RSOCIAL_NOME: TStringField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_EMPRESA: TIntegerField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PEDIDO_COMPRA: TIntegerField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA: TIntegerField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO: TIntegerField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO: TStringField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE: TFMTBCDField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO: TFMTBCDField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL: TBCDField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE: TStringField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_EMPRESA: TIntegerField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PEDIDO_COMPRA: TIntegerField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA: TIntegerField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO: TIntegerField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO: TStringField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE: TFMTBCDField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO: TFMTBCDField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL: TBCDField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_UNIDADE: TStringField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_DESCRICAO: TStringField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPMAR_DESCRICAO: TStringField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_ESTOQUE_MINIMO: TIntegerField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_QTDE_ARMOL: TBCDField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMESTOQUE_PRODUTO: TBCDField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_COD_ATACADO: TStringField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_COD_FILIAL: TStringField;
    fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO: TCurrencyField;
    fdqryTB_PEDIDO_COMPRAFC_VALOR_VENDA: TCurrencyField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_VENDA: TBCDField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_CATALOGO: TIntegerField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_CATALOGO: TIntegerField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMCAT_DESCRICAO: TStringField;
    fdqryRel_Pedido_Compra: TFDQuery;
    frxdbdtstRel_Pedido_Compra: TfrxDBDataset;
    fdqryTB_PEDIDO_COMPRA_CONF: TFDQuery;
    fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMPRESA: TIntegerField;
    fdqryTB_PEDIDO_COMPRA_CONFPDCC_HOST: TStringField;
    fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMAIL: TStringField;
    fdqryTB_PEDIDO_COMPRA_CONFPDCC_SENHA: TStringField;
    fdqryTB_PEDIDO_COMPRA_CONFPDCC_PORTA: TIntegerField;
    fdqryTB_PEDIDO_COMPRA_CONFPDCC_TIMEOUT: TIntegerField;
    fdqryTB_PEDIDO_COMPRA_CONFPDCC_ASSUNTO: TStringField;
    fdqryTB_PEDIDO_COMPRA_CONFPDCC_MENSAGEM: TBlobField;
    dsPEDIDO_COMPRA_CONF: TDataSource;
    fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMAIL_MATRIZ: TStringField;
    fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMAIL_FILIAL: TStringField;
    fdqryTB_PEDIDO_COMPRAPDC_ENVIADO_EMAIL: TStringField;
    fdqryTB_PEDIDO_COMPRA_CONFPDCC_CAMINHO_PEDIDO_ENVIADO: TStringField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_STATUS: TStringField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA: TFMTBCDField;
    fdqryPESQUISA_PEDIDO_COMPRA: TFDQuery;
    dsPESQUISA_PEDIDO_COMPRA: TDataSource;
    fdqryPESQUISA_PEDIDO_COMPRAPDC_EMPRESA: TIntegerField;
    fdqryPESQUISA_PEDIDO_COMPRAPDC_ID: TIntegerField;
    fdqryPESQUISA_PEDIDO_COMPRAPDC_DT_EMISSAO: TDateField;
    fdqryPESQUISA_PEDIDO_COMPRAPDC_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryPESQUISA_PEDIDO_COMPRAPDC_STATUS: TStringField;
    fdqryPESQUISA_PEDIDO_COMPRAPDC_DESTINO: TStringField;
    fdqryPESQUISA_PEDIDO_COMPRAPDC_FORNECEDOR: TIntegerField;
    fdqryPESQUISA_PEDIDO_COMPRAPDC_USUARIO: TIntegerField;
    fdqryPESQUISA_PEDIDO_COMPRAPDC_VALOR_TOTAL: TBCDField;
    fdqryPESQUISA_PEDIDO_COMPRAPDC_DT_ENVIO: TDateField;
    fdqryPESQUISA_PEDIDO_COMPRAPDC_DT_RECEBIMENTO: TDateField;
    fdqryPESQUISA_PEDIDO_COMPRAPDC_ENVIADO_EMAIL: TStringField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_GRADE: TIntegerField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA: TStringField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA: TStringField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_TIPO_PRODUTO: TStringField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMGRA_DESCRICAO: TStringField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_GRADE: TIntegerField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO: TStringField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO: TStringField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE: TFMTBCDField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE: TFMTBCDField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER: TBCDField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER: TBCDField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_STATUS: TStringField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA: TFMTBCDField;
    fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESCONTO: TBCDField;
    fdqryTB_PEDIDO_COMPRAPDC_VALOR_FRETE: TBCDField;
    fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESPESAS: TBCDField;
    fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_FRETE: TBCDField;
    fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_DESPESAS: TBCDField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI: TBCDField;
    fdqryTB_PEDIDO_COMPRAPDC_VALOR_IPI: TBCDField;
    fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_IPI: TBCDField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI: TBCDField;
    fdqryTB_PEDIDO_COMPRAFC_TOTAL_IPI: TCurrencyField;
    fdqryLISTA_PEDIDO_COMPRAPDC_NUMERO_NOTA: TIntegerField;
    fdqryTB_PEDIDO_COMPRAPDC_PEDIDO_FORN: TStringField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMESTOQUE_RESERVADO: TBCDField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMFC_ESTOQUE_DIPONIVEL: TCurrencyField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_CAIXA_MASTER: TBCDField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO: TStringField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO: TBCDField;
    fdqryREL_ITENS_COMPRADOS: TFDQuery;
    fdqryREL_ITENS_COMPRADOSPDCI_PRODUTO: TIntegerField;
    fdqryREL_ITENS_COMPRADOSPRD_DESCRICAO: TStringField;
    fdqryREL_ITENS_COMPRADOSQTDE_PEDIDA: TFMTBCDField;
    fdqryREL_ITENS_COMPRADOSQTDE_RECEBIDA: TFMTBCDField;
    fdqryREL_ITENS_COMPRADOSQTDE_ESTOQUE: TFMTBCDField;
    fdqryREL_ITENS_COMPRADOSVALOR_TOTAL: TBCDField;
    fdqryREL_ITENS_COMPRADOSPDCI_UNIDADE: TStringField;
    fdqryREL_ITENS_COMPRADOSCOD_QUEBRA: TIntegerField;
    fdqryREL_ITENS_COMPRADOSDESC_QUEBRA: TStringField;
    frxdbdtstREL_ITENS_COMPRADOS: TfrxDBDataset;
    frxRelItensComprados: TfrxReport;
    fdqryREL_ITENS_COMPRADOSPDCI_EMPRESA: TIntegerField;
    fdqryREL_ITENS_COMPRADOSPRD_UN_VENDA: TStringField;
    fdqryREL_ITENS_COMPRADOSESTOQUE_PRODUTO: TBCDField;
    fdqryREL_ITENS_COMPRADOSQUEBRA: TStringField;
    fdqryLISTA_PAGAMENTO: TFDQuery;
    fdqryLISTA_PAGAMENTOPAG_ID: TIntegerField;
    fdqryLISTA_PAGAMENTOPAG_EMPRESA: TIntegerField;
    fdqryLISTA_PAGAMENTOPAG_STATUS: TStringField;
    fdqryLISTA_PAGAMENTOPAG_DT_EMISSAO: TDateField;
    fdqryLISTA_PAGAMENTOPAG_DT_VENCIMENTO: TDateField;
    fdqryLISTA_PAGAMENTOPAG_DOCUMENTO: TStringField;
    fdqryLISTA_PAGAMENTOPARCELA: TStringField;
    fdqryLISTA_PAGAMENTOVALOR_DOCUMENTO: TBCDField;
    fdqryLISTA_PAGAMENTOVALOR_ABERTO: TBCDField;
    fdqryLISTA_PAGAMENTOPAG_VALOR: TBCDField;
    fdqryLISTA_PAGAMENTOPAG_ORIGEM: TStringField;
    fdqryLISTA_PAGAMENTOPAG_ID_ORIGEM: TIntegerField;
    dsLISTA_PAGAMENTO: TDataSource;
    fdqryTB_PEDIDO_COMPRAFC_TOTAL_PAGAR: TCurrencyField;
    fdqryTB_PEDIDO_COMPRAFC_TOTAL_FINANCEIRO: TCurrencyField;
    fdqryLISTA_PRODUTO_CUSTO: TFDQuery;
    fdqryLISTA_PRODUTO_CUSTOPRDC_EMPRESA: TIntegerField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO: TIntegerField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_SEQUENCIA: TIntegerField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_DT_MOVIMENTO: TDateField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_FORNECEDOR: TIntegerField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO: TBCDField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL: TBCDField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_NOTA: TBCDField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO: TBCDField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA: TBCDField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_ORIGEM_ID: TIntegerField;
    fdqryLISTA_PRODUTO_CUSTOPRD_DESCRICAO: TStringField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO: TStringField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO: TBCDField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO: TBCDField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG: TBCDField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_NOVO: TBCDField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO: TStringField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_ORIGEM_ITEM: TIntegerField;
    fdqryLISTA_PRODUTO_CUSTOPRD_STATUS: TStringField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_GONDOLA: TStringField;
    fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO: TIntegerField;
    fdqryLISTA_PRODUTO_CUSTOPRD_PRECO_VENDA: TBCDField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_LIQ: TBCDField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_TOTAL: TBCDField;
    dsLISTA_PRODUTO_CUSTO: TDataSource;
    fdqryTB_PRODUTO_CUSTO: TFDQuery;
    fdqryTB_PRODUTO_CUSTOPRDC_EMPRESA: TIntegerField;
    fdqryTB_PRODUTO_CUSTOPRDC_PRODUTO: TIntegerField;
    fdqryTB_PRODUTO_CUSTOPRDC_SEQUENCIA: TIntegerField;
    fdqryTB_PRODUTO_CUSTOPRDC_DT_MOVIMENTO: TDateField;
    fdqryTB_PRODUTO_CUSTOPRDC_FORNECEDOR: TIntegerField;
    fdqryTB_PRODUTO_CUSTOPRDC_PRECO_CUSTO: TBCDField;
    fdqryTB_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL: TBCDField;
    fdqryTB_PRODUTO_CUSTOPRDC_PRECO_NOTA: TBCDField;
    fdqryTB_PRODUTO_CUSTOPRDC_LUCRO: TBCDField;
    fdqryTB_PRODUTO_CUSTOPRDC_PRECO_VENDA: TBCDField;
    fdqryTB_PRODUTO_CUSTOPRDC_ORIGEM_ID: TIntegerField;
    fdqryTB_PRODUTO_CUSTOPRDC_SELECIONADO: TStringField;
    fdqryTB_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO: TBCDField;
    fdqryTB_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO: TBCDField;
    fdqryTB_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG: TBCDField;
    fdqryTB_PRODUTO_CUSTOPRDC_ALTERAR_PRECO: TStringField;
    fdqryTB_PRODUTO_CUSTOPRDC_LUCRO_NOVO: TBCDField;
    dsTB_PRODUTO_CUSTO: TDataSource;
    fdqryLISTA_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL: TBCDField;
    fdqryLISTA_PEDIDO_COMPRAPDC_TOTAL_CUSTO: TBCDField;
    fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL: TBCDField;
    fdqryTB_PEDIDO_COMPRAFC_CUSTO_ADICIONAL: TCurrencyField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_LUCRO: TBCDField;
    fdqryTB_PEDIDO_COMPRAPDC_TOTAL_CUSTO: TBCDField;
    fdqryTB_PEDIDO_COMPRAFC_TOTAL_CUSTO: TCurrencyField;
    fdqryTB_PEDIDO_COMPRA_CONFPDCC_OBRIGAR_CUSTOS: TStringField;
    fdqryLISTA_PRODUTO_CUSTOPRDC_ORIGEM: TStringField;
    fdqryTB_PRODUTO_CUSTOPRDC_ORIGEM: TStringField;
    fdqryLISTA_PEDIDO_COMPRAPDC_TOTAL_CUSTO_RECEBIDO: TBCDField;
    fdqryTB_PEDIDO_COMPRAPDC_TOTAL_CUSTO_RECEBIDO: TBCDField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL_RECEBIDO: TBCDField;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL_RECEBIDO: TBCDField;
    fdqryTB_PEDIDO_COMPRAFC_TOTAL_CUSTO_RECEBIDO: TCurrencyField;
    fdqryTB_PEDIDO_COMPRAFC_CUSTO_ADICIONAL_UNIT: TCurrencyField;
    fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO: TCurrencyField;
    frxrprtPedidoCompraNormal: TfrxReport;
    frxPedidoCompraListagem: TfrxReport;
    frxrprtRelPedidoCompraConfere: TfrxReport;
    frxPDFExport: TfrxPDFExport;
    fdqryRel_Pedido_CompraPRD_EMPRESA: TIntegerField;
    fdqryRel_Pedido_CompraPDC_ID: TIntegerField;
    fdqryRel_Pedido_CompraPDC_DT_EMISSAO: TDateField;
    fdqryRel_Pedido_CompraPDC_RESPONSAVEL_PEDIDO: TStringField;
    fdqryRel_Pedido_CompraPDC_TIPO_FRETE: TStringField;
    fdqryRel_Pedido_CompraFOR_ID: TIntegerField;
    fdqryRel_Pedido_CompraFOR_RSOCIAL_NOME: TStringField;
    fdqryRel_Pedido_CompraFOR_EMAIL: TStringField;
    fdqryRel_Pedido_CompraPRD_ID: TIntegerField;
    fdqryRel_Pedido_CompraPRD_COD_ATACADO: TStringField;
    fdqryRel_Pedido_CompraPRD_COD_FILIAL: TStringField;
    fdqryRel_Pedido_CompraPDCI_DESCRICAO: TStringField;
    fdqryRel_Pedido_CompraPMAR_DESCRICAO: TStringField;
    fdqryRel_Pedido_CompraPDCI_UNIDADE: TStringField;
    fdqryRel_Pedido_CompraPRD_QTDE_ARMOL: TBCDField;
    fdqryRel_Pedido_CompraPRD_CAIXA_MASTER: TBCDField;
    fdqryRel_Pedido_CompraPRD_ESTOQUE_MINIMO: TIntegerField;
    fdqryRel_Pedido_CompraPDCI_QUANTIDADE: TFMTBCDField;
    fdqryRel_Pedido_CompraPDCI_VALOR_UNITARIO: TFMTBCDField;
    fdqryRel_Pedido_CompraPDCI_REFERENCIA: TStringField;
    fdqryRel_Pedido_CompraPDCI_SEQUENCIA: TIntegerField;
    fdqryRel_Pedido_CompraESTOQUE_PRODUTO: TBCDField;
    fdqryRel_Pedido_CompraESTOQUE_PRODUTO_NF: TBCDField;
    fdqryRel_Pedido_CompraPDC_ENDERECO_ENTREGA: TStringField;
    fdqryRel_Pedido_CompraPRDT_ICMS_CST: TStringField;
    fdqryRel_Pedido_CompraPRDT_ICMS_CSOSN: TStringField;
    fdqryRel_Pedido_CompraPRDT_ICMS_ALIQ: TBCDField;
    fdqryRel_Pedido_CompraPRD_NCM: TStringField;
    fdqryRel_Pedido_CompraPRD_BARRAS: TStringField;
    AcBrMail: TACBrMail;
    fdqryTB_PEDIDO_COMPRA_CONFPDCC_TIPO_AUTENTICACAO: TStringField;
    frxrprtPedidoCompra: TfrxReport;
    fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNIT_RECEBIDO: TFMTBCDField;
    fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNIT_RECEBIDO: TFMTBCDField;
    fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_RECEBIDO: TBCDField;
    fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO: TBCDField;
    procedure fdqryTB_PEDIDO_COMPRACalcFields(DataSet: TDataSet);
    procedure fdqryLISTA_PEDIDO_COMPRA_ITEMCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMPedidoCompra: TDMPedidoCompra;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;



{$R *.dfm}

procedure TDMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMCalcFields(
  DataSet: TDataSet);
begin
  fdqryLISTA_PEDIDO_COMPRA_ITEMFC_ESTOQUE_DIPONIVEL.AsCurrency := 0;
  fdqryLISTA_PEDIDO_COMPRA_ITEMFC_ESTOQUE_DIPONIVEL.AsCurrency :=  fdqryLISTA_PEDIDO_COMPRA_ITEMESTOQUE_PRODUTO.AsCurrency - fdqryLISTA_PEDIDO_COMPRA_ITEMESTOQUE_RESERVADO.AsCurrency;

end;

procedure TDMPedidoCompra.fdqryTB_PEDIDO_COMPRACalcFields(DataSet: TDataSet);
var
  registro: TBookmark;
begin
  fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency := 0;
  fdqryTB_PEDIDO_COMPRAFC_TOTAL_IPI.AsCurrency    := 0;
  fdqryTB_PEDIDO_COMPRAFC_VALOR_VENDA.AsCurrency  := 0;

  registro := fdqryLISTA_PEDIDO_COMPRA_ITEM.GetBookmark;
  fdqryLISTA_PEDIDO_COMPRA_ITEM.DisableControls;
  try
    fdqryLISTA_PEDIDO_COMPRA_ITEM.First;
    while not(fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof) do
    begin
      fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency := (fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency +
                                                          fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL.AsCurrency);

      //total recebido de fato
      fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO.AsCurrency := (fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO.AsCurrency +
                                                          fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL_RECEBIDO.AsCurrency);

      fdqryTB_PEDIDO_COMPRAFC_TOTAL_IPI.AsCurrency    := (fdqryTB_PEDIDO_COMPRAFC_TOTAL_IPI.AsCurrency +
                                                          fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsCurrency);

      fdqryTB_PEDIDO_COMPRAFC_VALOR_VENDA.AsCurrency  := (fdqryTB_PEDIDO_COMPRAFC_VALOR_VENDA.AsCurrency +
                                                          fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_QTDE_ARMOL.AsCurrency  *
                                                         (fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_VENDA.AsCurrency *
                                                          fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency));

      fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
    end;
    //Calculo total do pedido
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency +
                                                                      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_FRETE.AsCurrency);
    //Calculo total do pedido (do que foi recebido)
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO.AsCurrency := ((DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO.AsCurrency +
                                                                      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_FRETE.AsCurrency +
                                                                      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESPESAS.AsCurrency) -
                                                                      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESCONTO.AsCurrency);

  finally
    if (Registro <> nil) and (fdqryLISTA_PEDIDO_COMPRA_ITEM.RecordCount > 0) then
    begin
      fdqryLISTA_PEDIDO_COMPRA_ITEM.GotoBookmark(Registro);
      fdqryLISTA_PEDIDO_COMPRA_ITEM.FreeBookmark(Registro);
    end;
    fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
  end;

  // Financeiro
  fdqryTB_PEDIDO_COMPRAFC_TOTAL_FINANCEIRO.AsCurrency := 0;
  fdqryTB_PEDIDO_COMPRAFC_TOTAL_PAGAR.AsCurrency     := 0;
  // Pagamentos
  registro := fdqryLISTA_PAGAMENTO.GetBookmark;
  fdqryLISTA_PAGAMENTO.DisableControls;
  try
    fdqryLISTA_PAGAMENTO.First;
    while not(fdqryLISTA_PAGAMENTO.Eof) do
    begin
      fdqryTB_PEDIDO_COMPRAFC_TOTAL_FINANCEIRO.AsCurrency := (fdqryTB_PEDIDO_COMPRAFC_TOTAL_FINANCEIRO.AsCurrency
                                                      + fdqryLISTA_PAGAMENTOPAG_VALOR.AsCurrency);

      fdqryTB_PEDIDO_COMPRAFC_TOTAL_PAGAR.AsCurrency := (fdqryTB_PEDIDO_COMPRAFC_TOTAL_PAGAR.AsCurrency
                                                      + fdqryLISTA_PAGAMENTOVALOR_DOCUMENTO.AsCurrency);


      fdqryLISTA_PAGAMENTO.Next;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_PAGAMENTO.RecordCount > 0) then
    begin
      fdqryLISTA_PAGAMENTO.GotoBookmark(Registro);
      fdqryLISTA_PAGAMENTO.FreeBookmark(Registro);
    end;
    fdqryLISTA_PAGAMENTO.EnableControls;
  end;

  // Custo
  fdqryTB_PEDIDO_COMPRAFC_CUSTO_ADICIONAL_UNIT.AsCurrency := 0;
  fdqryTB_PEDIDO_COMPRAFC_CUSTO_ADICIONAL.AsCurrency := 0;
  fdqryTB_PEDIDO_COMPRAFC_TOTAL_CUSTO_RECEBIDO.AsCurrency := 0;

  // Custo
  registro := fdqryLISTA_PRODUTO_CUSTO.GetBookmark;
  fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  try
    fdqryLISTA_PRODUTO_CUSTO.First;
    while not(fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      //Custo adicional unitário total = custo adicional unitário + custo adicional unitário.
      fdqryTB_PEDIDO_COMPRAFC_CUSTO_ADICIONAL_UNIT.AsCurrency := fdqryTB_PEDIDO_COMPRAFC_CUSTO_ADICIONAL_UNIT.AsCurrency
                                                                 + fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency;

      fdqryTB_PEDIDO_COMPRAFC_CUSTO_ADICIONAL.AsCurrency :=  (fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency
                                                              - fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_NOTA.AsCurrency)
                                                             + fdqryTB_PEDIDO_COMPRAFC_CUSTO_ADICIONAL_UNIT.AsCurrency;

      fdqryTB_PEDIDO_COMPRAFC_TOTAL_CUSTO.AsCurrency := fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency;

      fdqryTB_PEDIDO_COMPRAFC_TOTAL_CUSTO_RECEBIDO.AsCurrency := fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO.AsCurrency
                                                                 + fdqryTB_PEDIDO_COMPRAFC_CUSTO_ADICIONAL.AsCurrency;

      fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
    begin
      fdqryLISTA_PRODUTO_CUSTO.GotoBookmark(Registro);
      fdqryLISTA_PRODUTO_CUSTO.FreeBookmark(Registro);
    end;
    fdqryLISTA_PRODUTO_CUSTO.EnableControls;
  end;
end;

end.

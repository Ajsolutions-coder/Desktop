unit UDMPedidoCompra;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Comp.DataSet, frxExportPDF, frxClass, frxDBSet,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt;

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
    frxPedidoCompraListagem: TfrxReport;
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
    frxrprtRelPedidoCompraConfere: TfrxReport;
    frxPDFExport: TfrxPDFExport;
    frxrprtPedidoCompraNormal: TfrxReport;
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
  fdqryLISTA_PEDIDO_COMPRA_ITEM.First;
  while not(fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof) do
  begin
    fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency := (fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency +
                                                        fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL.AsCurrency);

    fdqryTB_PEDIDO_COMPRAFC_TOTAL_IPI.AsCurrency    := (fdqryTB_PEDIDO_COMPRAFC_TOTAL_IPI.AsCurrency +
                                                        fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsCurrency);

    fdqryTB_PEDIDO_COMPRAFC_VALOR_VENDA.AsCurrency  := (fdqryTB_PEDIDO_COMPRAFC_VALOR_VENDA.AsCurrency +
                                                        fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_QTDE_ARMOL.AsCurrency  *
                                                       (fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_VENDA.AsCurrency *
                                                        fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency));

    fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
  end;
  //Calculo total do pedido
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency := ((DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency +
                                                                    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_FRETE.AsCurrency +
                                                                    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESPESAS.AsCurrency) -
                                                                    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESCONTO.AsCurrency);
  fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
  if (Registro <> nil) and (fdqryLISTA_PEDIDO_COMPRA_ITEM.RecordCount > 0) then
  begin
    fdqryLISTA_PEDIDO_COMPRA_ITEM.GotoBookmark(Registro);
    fdqryLISTA_PEDIDO_COMPRA_ITEM.FreeBookmark(Registro);
  end;
end;

end.

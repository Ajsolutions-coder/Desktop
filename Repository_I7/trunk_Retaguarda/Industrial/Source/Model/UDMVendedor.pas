unit UDMVendedor;

interface

uses
  System.Classes,

  Data.DB,
  FireDAC.Comp.Client, frxClass, frxDBSet, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, frxChart;

type
  TDMVendedor = class(TDataModule)
    fdtrnsVendedor: TFDTransaction;
    fdqryLISTA_VENDEDOR: TFDQuery;
    fdqryTB_VENDEDOR: TFDQuery;
    fdqryPESQUISA_VENDEDOR: TFDQuery;
    dsLISTA_VENDEDOR: TDataSource;
    dsTB_VENDEDOR: TDataSource;
    dsPESQUISA_VENDEDOR: TDataSource;
    fdqryLISTA_VENDEDORVDR_EMPRESA: TIntegerField;
    fdqryLISTA_VENDEDORVDR_ID: TIntegerField;
    fdqryLISTA_VENDEDORVDR_TIPO_PESSOA: TStringField;
    fdqryLISTA_VENDEDORVDR_RSOCIAL_NOME: TStringField;
    fdqryLISTA_VENDEDORVDR_FANTASIA_APELIDO: TStringField;
    fdqryLISTA_VENDEDORVDR_CNPJ_CPF: TStringField;
    fdqryLISTA_VENDEDORVDR_IE_RG: TStringField;
    fdqryLISTA_VENDEDORVDR_ENDERECO: TStringField;
    fdqryLISTA_VENDEDORVDR_COMPLEMENTO: TStringField;
    fdqryLISTA_VENDEDORVDR_NUMERO: TStringField;
    fdqryLISTA_VENDEDORVDR_BAIRRO: TStringField;
    fdqryLISTA_VENDEDORVDR_CIDADE: TIntegerField;
    fdqryLISTA_VENDEDORVDR_CEP: TStringField;
    fdqryLISTA_VENDEDORVDR_TELEFONE: TStringField;
    fdqryLISTA_VENDEDORVDR_FAX: TStringField;
    fdqryLISTA_VENDEDORVDR_CELULAR: TStringField;
    fdqryLISTA_VENDEDORVDR_EMAIL: TStringField;
    fdqryLISTA_VENDEDORVDR_CONTATO: TStringField;
    fdqryLISTA_VENDEDORVDR_OBSERVACAO: TStringField;
    fdqryLISTA_VENDEDORVDR_DT_CADASTRO: TDateField;
    fdqryLISTA_VENDEDORVDR_DT_NASCIMENTO: TDateField;
    fdqryLISTA_VENDEDORVDR_STATUS: TStringField;
    fdqryLISTA_VENDEDORVDR_COMISSAO: TBCDField;
    fdqryTB_VENDEDORVDR_EMPRESA: TIntegerField;
    fdqryTB_VENDEDORVDR_ID: TIntegerField;
    fdqryTB_VENDEDORVDR_TIPO_PESSOA: TStringField;
    fdqryTB_VENDEDORVDR_RSOCIAL_NOME: TStringField;
    fdqryTB_VENDEDORVDR_FANTASIA_APELIDO: TStringField;
    fdqryTB_VENDEDORVDR_CNPJ_CPF: TStringField;
    fdqryTB_VENDEDORVDR_IE_RG: TStringField;
    fdqryTB_VENDEDORVDR_ENDERECO: TStringField;
    fdqryTB_VENDEDORVDR_COMPLEMENTO: TStringField;
    fdqryTB_VENDEDORVDR_NUMERO: TStringField;
    fdqryTB_VENDEDORVDR_BAIRRO: TStringField;
    fdqryTB_VENDEDORVDR_CIDADE: TIntegerField;
    fdqryTB_VENDEDORVDR_CEP: TStringField;
    fdqryTB_VENDEDORVDR_TELEFONE: TStringField;
    fdqryTB_VENDEDORVDR_FAX: TStringField;
    fdqryTB_VENDEDORVDR_CELULAR: TStringField;
    fdqryTB_VENDEDORVDR_EMAIL: TStringField;
    fdqryTB_VENDEDORVDR_CONTATO: TStringField;
    fdqryTB_VENDEDORVDR_OBSERVACAO: TStringField;
    fdqryTB_VENDEDORVDR_DT_CADASTRO: TDateField;
    fdqryTB_VENDEDORVDR_DT_NASCIMENTO: TDateField;
    fdqryTB_VENDEDORVDR_STATUS: TStringField;
    fdqryTB_VENDEDORVDR_COMISSAO: TBCDField;
    fdqryPESQUISA_VENDEDORVDR_ID: TIntegerField;
    fdqryPESQUISA_VENDEDORVDR_RSOCIAL_NOME: TStringField;
    fdqryPESQUISA_VENDEDORVDR_FANTASIA_APELIDO: TStringField;
    fdqryPESQUISA_VENDEDORVDR_CNPJ_CPF: TStringField;
    fdqryPESQUISA_VENDEDORVDR_IE_RG: TStringField;
    fdqryREL_COMISSAO_SINTETICO: TFDQuery;
    frxdbdtstCOMISSAO_SINTETICO: TfrxDBDataset;
    frxrprtCOMISSAO_SINTETICO: TfrxReport;
    fdqryREL_COMISSAO_ANALITICO: TFDQuery;
    frxdbdtstCOMISSAO_ANALITICO: TfrxDBDataset;
    frxrprtCOMISSAO_ANALITICO: TfrxReport;
    fdqryREL_COMISSAO_SINTETICOVDR_ID: TIntegerField;
    fdqryREL_COMISSAO_SINTETICOVDR_FANTASIA_APELIDO: TStringField;
    fdqryREL_COMISSAO_SINTETICOVDR_COMISSAO: TBCDField;
    fdqryREL_COMISSAO_SINTETICOVALOR_TOTAL: TBCDField;
    fdqryREL_COMISSAO_SINTETICOVALOR_COMISSAO: TBCDField;
    fdqryREL_COMISSAO_ANALITICORIT_DT_ACAO: TDateField;
    fdqryREL_COMISSAO_ANALITICOPDV_ID: TIntegerField;
    fdqryREL_COMISSAO_ANALITICOCLI_RSOCIAL_NOME: TStringField;
    fdqryREL_COMISSAO_ANALITICOPDV_VENDEDOR: TIntegerField;
    fdqryREL_COMISSAO_ANALITICOVDR_FANTASIA_APELIDO: TStringField;
    fdqryREL_COMISSAO_ANALITICOVALOR_TOTAL: TBCDField;
    fdqryREL_COMISSAO_ANALITICOVALOR_COMISSAO: TBCDField;
    fdqryREL_COMISSAO_DETALHADO: TFDQuery;
    frxdbdtstCOMISSAO_DETALHADO: TfrxDBDataset;
    frxrprtCOMISSAO_DETALHADO: TfrxReport;
    fdqryREL_COMISSAO_DETALHADORIT_DT_ACAO: TDateField;
    fdqryREL_COMISSAO_DETALHADOCLI_RSOCIAL_NOME: TStringField;
    fdqryREL_COMISSAO_DETALHADOPDV_VENDEDOR: TIntegerField;
    fdqryREL_COMISSAO_DETALHADOVDR_FANTASIA_APELIDO: TStringField;
    fdqryREL_COMISSAO_DETALHADOVALOR_TOTAL: TBCDField;
    fdqryREL_COMISSAO_DETALHADOVALOR_COMISSAO: TBCDField;
    fdqryREL_COMISSAO_DETALHADOTIPO_PAGAMENTO: TStringField;
    fdqryREL_COMISSAO_NAYNA: TFDQuery;
    fdqryREL_VENDEDOR_NAYNA: TFDQuery;
    fdqryREL_COMISSAO_NAYNAPEV_VALOR_TOTAL: TBCDField;
    fdqryREL_EMPRESA_NAYNA: TFDQuery;
    fdqryREL_EMPRESA_NAYNAVRD_QTDE_EMPRESA: TIntegerField;
    fdqryREL_COMISSAO_NAYNAPEV_VALOR_TROCA: TBCDField;
    fdqryREL_COMISSAO_NAYNAPEV_VALOR_BONIFICACAO: TBCDField;
    fdqryREL_COMISSAO_NAYNAPEV_VALOR_DEVOLUCAO: TBCDField;
    fdqryREL_VENDEDOR_NAYNAVDR_EMPRESA: TIntegerField;
    fdqryREL_VENDEDOR_NAYNAVDR_ID: TIntegerField;
    fdqryREL_VENDEDOR_NAYNAVDR_TIPO_PESSOA: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_RSOCIAL_NOME: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_FANTASIA_APELIDO: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_CNPJ_CPF: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_IE_RG: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_ENDERECO: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_COMPLEMENTO: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_NUMERO: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_BAIRRO: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_CIDADE: TIntegerField;
    fdqryREL_VENDEDOR_NAYNAVDR_CEP: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_TELEFONE: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_FAX: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_CELULAR: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_EMAIL: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_CONTATO: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_OBSERVACAO: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_DT_CADASTRO: TDateField;
    fdqryREL_VENDEDOR_NAYNAVDR_DT_NASCIMENTO: TDateField;
    fdqryREL_VENDEDOR_NAYNAVDR_STATUS: TStringField;
    fdqryREL_VENDEDOR_NAYNAVDR_COMISSAO: TBCDField;
    fdqryREL_VENDEDOR_NAYNAEMP_FANTASIA: TStringField;
    fdqryRelComissaoSintetico: TFDQuery;
    fdqryRelComissaoAnalitico: TFDQuery;
    fdqryRelComissaoSinteticoPEV_VENDEDOR: TIntegerField;
    fdqryRelComissaoSinteticoVDR_FANTASIA_APELIDO: TStringField;
    fdqryRelComissaoSinteticoVDR_COMISSAO: TBCDField;
    fdqryRelComissaoSinteticoVALOR_PEDIDO: TBCDField;
    fdqryRelComissaoSinteticoVALOR_COMISSAO: TBCDField;
    fdqryRelComissaoAnaliticoPEV_ID: TIntegerField;
    fdqryRelComissaoAnaliticoPEV_CLIENTE: TIntegerField;
    fdqryRelComissaoAnaliticoCLI_RSOCIAL_NOME: TStringField;
    fdqryRelComissaoAnaliticoPEV_VALOR_TOTAL: TBCDField;
    fdqryRelComissaoAnaliticoPEV_VALOR_COMISSAO: TBCDField;
    fdqryRelComissaoAnaliticoPEV_DT_FATURAMENTO: TDateField;
    fdqryRelComissaoAnaliticoPEV_COMISSAO: TBCDField;
    fdqryREL_COMISSAO_DETALHADOREC_ID: TIntegerField;
    fdqryREL_COMISSAO_DETALHADOREC_DOCUMENTO: TStringField;
    fdqryRelComissaoSinteticoNR_CLIENTES: TIntegerField;
    fdqryRelComissaoSinteticoNR_PEDIDOS: TIntegerField;
    fdqryTB_VENDEDORVDR_LOGIN: TStringField;
    fdqryTB_VENDEDORVDR_SENHA: TStringField;
    frxrprtGRAFICO_VENDEDOR: TfrxReport;
    fdmComissaoRec: TFDMemTable;
    fdqryComissaoRecCR_VENDEDOR: TIntegerField;
    fdqryComissaoRecCR_NOME_VENDEDOR: TStringField;
    fdqryComissaoRecCR_COMISSAO: TCurrencyField;
    fdqryComissaoRecCR_VLR_RECEBIDO: TCurrencyField;
    fdqryComissaoRecCR_VLR_COMISSAO: TCurrencyField;
    fdqryComissaoRecCR_VLR_DEVOLVIDO: TCurrencyField;
    fdqryComissaoRecCR_VLR_COMISSAO_DEVOLVIDO: TCurrencyField;
    fdqryComissaoRecCR_VLR_JUROS: TCurrencyField;
    fdqryComissaoRecCR_VLR_COMISSAO_JUROS: TCurrencyField;
    fdqryComissaoRecCR_VLR_MULTA: TCurrencyField;
    fdqryComissaoRecCR_VLR_COMISSAO_MULTA: TCurrencyField;
    frxdbdtstCOMISSAO_REC: TfrxDBDataset;
    frxComissaoRec: TfrxReport;
    fdqryComissaoRecLista: TFDQuery;
    fdqryComissaoRecDev: TFDQuery;
    frxdbdtstComissaoRecLista: TfrxDBDataset;
    frxdbdtstComissaoRecDev: TfrxDBDataset;
    fdqryComissaoRecListaREC_VENDEDOR: TIntegerField;
    fdqryComissaoRecListaVDR_FANTASIA_APELIDO: TStringField;
    fdqryComissaoRecListaREC_PERC_COMISSAO: TBCDField;
    fdqryComissaoRecListaREC_CLIENTE: TIntegerField;
    fdqryComissaoRecListaCLI_RSOCIAL_NOME: TStringField;
    fdqryComissaoRecListaREC_ORIGEM: TStringField;
    fdqryComissaoRecListaREC_ID_ORIGEM: TIntegerField;
    fdqryComissaoRecListaVALOR_RECEBIDO: TBCDField;
    fdqryComissaoRecListaVALOR_COMISSAO: TBCDField;
    fdqryComissaoRecListaREC_ID: TIntegerField;
    fdqryComissaoRecDevREC_ID: TIntegerField;
    fdqryComissaoRecDevREC_VENDEDOR: TIntegerField;
    fdqryComissaoRecDevVDR_FANTASIA_APELIDO: TStringField;
    fdqryComissaoRecDevREC_PERC_COMISSAO: TBCDField;
    fdqryComissaoRecDevREC_CLIENTE: TIntegerField;
    fdqryComissaoRecDevCLI_RSOCIAL_NOME: TStringField;
    fdqryComissaoRecDevREC_ORIGEM: TStringField;
    fdqryComissaoRecDevREC_ID_ORIGEM: TIntegerField;
    fdqryComissaoRecDevVALOR_DEVOLVIDO: TBCDField;
    fdqryComissaoRecDevVALOR_COMISSAO_DEVOLVIDO: TBCDField;
    fdqryComissaoRecJuros: TFDQuery;
    frxdbdtstComissaoRecJuros: TfrxDBDataset;
    fdqryComissaoRecJurosREC_ID: TIntegerField;
    fdqryComissaoRecJurosREC_VENDEDOR: TIntegerField;
    fdqryComissaoRecJurosVDR_FANTASIA_APELIDO: TStringField;
    fdqryComissaoRecJurosREC_PERC_COMISSAO: TBCDField;
    fdqryComissaoRecJurosREC_CLIENTE: TIntegerField;
    fdqryComissaoRecJurosCLI_RSOCIAL_NOME: TStringField;
    fdqryComissaoRecJurosREC_ORIGEM: TStringField;
    fdqryComissaoRecJurosREC_ID_ORIGEM: TIntegerField;
    fdqryComissaoRecJurosVALOR_JUROS: TBCDField;
    fdqryComissaoRecJurosVALOR_COMISSAO_JUROS: TBCDField;
    fdqryComissaoRecMulta: TFDQuery;
    frxdbdtstComissaoRecMulta: TfrxDBDataset;
    fdqryComissaoRecMultaREC_ID: TIntegerField;
    fdqryComissaoRecMultaREC_VENDEDOR: TIntegerField;
    fdqryComissaoRecMultaVDR_FANTASIA_APELIDO: TStringField;
    fdqryComissaoRecMultaREC_PERC_COMISSAO: TBCDField;
    fdqryComissaoRecMultaREC_CLIENTE: TIntegerField;
    fdqryComissaoRecMultaCLI_RSOCIAL_NOME: TStringField;
    fdqryComissaoRecMultaREC_ORIGEM: TStringField;
    fdqryComissaoRecMultaREC_ID_ORIGEM: TIntegerField;
    fdqryComissaoRecMultaVALOR_MULTA: TBCDField;
    fdqryComissaoRecMultaVALOR_COMISSAO_MULTA: TBCDField;
    fdqryRelComissaoSinteticoVALOR_DEV: TBCDField;
    fdqryRelComissaoDevolucao: TFDQuery;
    fdqryRelComissaoDevolucaoDEV_VALOR_COMISSAO: TBCDField;
    fdqryRelComissaoDevolucaoDEV_TOTAL_DEVOLUCAO: TBCDField;
    fdqryRelComissaoDevolucaoDEV_CLIENTE: TIntegerField;
    fdqryRelComissaoDevolucaoCLI_RSOCIAL_NOME: TStringField;
    fdqryRelComissaoDevolucaoDEV_DT_EMISSAO: TDateField;
    fdqryRelComissaoDevolucaoDEV_PEDIDO: TIntegerField;
    fdqryTB_VENDEDORVDR_OBJETIVO_VENDA: TBCDField;
    fdqryTB_VENDEDORVDR_PREMIO_OBJ_VENDA: TBCDField;
    fdqryTB_VENDEDORVDR_ADIMPLENCIA: TBCDField;
    fdqryTB_VENDEDORVDR_PREMIO_ADIMPLENCIA: TBCDField;
    fdqryLISTA_VENDEDORVDR_OBJETIVO_VENDA: TBCDField;
    fdqryLISTA_VENDEDORVDR_PREMIO_OBJ_VENDA: TBCDField;
    fdqryLISTA_VENDEDORVDR_ADIMPLENCIA: TBCDField;
    fdqryLISTA_VENDEDORVDR_PREMIO_ADIMPLENCIA: TBCDField;
    fdqryComissaoRecListaRIT_DT_ACAO: TDateField;
    fdqryTB_VENDEDORVDR_SUPERVISOR: TStringField;
    fdqryComissaoRecListaREC_DT_EMISSAO: TDateField;
    fdqryRelComissaoSupervisorSintetico: TFDQuery;
    fdqryRelComissaoSupervisorAnalitico: TFDQuery;
    fdqryRelComissaoSupervisorDevolucao: TFDQuery;
    fdqryRelComissaoSupervisorSinteticoPEV_SUPERVISOR: TIntegerField;
    fdqryRelComissaoSupervisorSinteticoVDR_FANTASIA_APELIDO: TStringField;
    fdqryRelComissaoSupervisorSinteticoVDR_COMISSAO: TBCDField;
    fdqryRelComissaoSupervisorSinteticoVALOR_PEDIDO: TBCDField;
    fdqryRelComissaoSupervisorSinteticoVALOR_COMISSAO: TBCDField;
    fdqryRelComissaoSupervisorSinteticoNR_CLIENTES: TIntegerField;
    fdqryRelComissaoSupervisorSinteticoNR_PEDIDOS: TIntegerField;
    fdqryRelComissaoSupervisorSinteticoVALOR_DEV: TBCDField;
    fdqryRelComissaoSupervisorAnaliticoPEV_ID: TIntegerField;
    fdqryRelComissaoSupervisorAnaliticoPEV_DT_FATURAMENTO: TDateField;
    fdqryRelComissaoSupervisorAnaliticoPEV_CLIENTE: TIntegerField;
    fdqryRelComissaoSupervisorAnaliticoCLI_RSOCIAL_NOME: TStringField;
    fdqryRelComissaoSupervisorAnaliticoPEV_VALOR_TOTAL: TBCDField;
    fdqryRelComissaoSupervisorAnaliticoPEV_COMISSAO_SUPERVISOR: TBCDField;
    fdqryRelComissaoSupervisorAnaliticoPEV_VALOR_COMISSAO_SUPERVISOR: TBCDField;
    fdqryRelComissaoSupervisorDevolucaoDEV_VALOR_COMISSAO: TBCDField;
    fdqryRelComissaoSupervisorDevolucaoDEV_TOTAL_DEVOLUCAO: TBCDField;
    fdqryRelComissaoSupervisorDevolucaoDEV_CLIENTE: TIntegerField;
    fdqryRelComissaoSupervisorDevolucaoCLI_RSOCIAL_NOME: TStringField;
    fdqryRelComissaoSupervisorDevolucaoDEV_DT_EMISSAO: TDateField;
    fdqryRelComissaoSupervisorDevolucaoDEV_PEDIDO: TIntegerField;
    fdqryTB_VENDEDORVDR_FORNECEDOR: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMVendedor: TDMVendedor;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;



{$R *.dfm}

end.

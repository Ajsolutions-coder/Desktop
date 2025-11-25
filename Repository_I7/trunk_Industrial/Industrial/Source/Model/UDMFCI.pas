unit UDMFCI;

interface

uses
  System.SysUtils, System.Classes, UDMBase, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.Client, FireDAC.Comp.DataSet;

type
  TDMFCI = class(TDataModule)
    fdqryTB_FCI: TFDQuery;
    fdqryLISTA_FCI_PRODUTO: TFDQuery;
    dsTB_FCI: TDataSource;
    dsLISTA_FCI_PRODUTO: TDataSource;
    fdtrnsFCI: TFDTransaction;
    fdqryTB_FCIFCI_EMPRESA: TIntegerField;
    fdqryTB_FCIFCI_ID: TIntegerField;
    fdqryTB_FCIFCI_USUARIO: TIntegerField;
    fdqryTB_FCIFCI_DT_EMISSAO: TDateField;
    fdqryLISTA_FCI: TFDQuery;
    fdqryLISTA_FCIFCI_EMPRESA: TIntegerField;
    fdqryLISTA_FCIFCI_ID: TIntegerField;
    fdqryLISTA_FCIFCI_USUARIO: TIntegerField;
    fdqryLISTA_FCIFCI_DT_EMISSAO: TDateField;
    dsLISTA_FCI: TDataSource;
    fdqryLISTA_FCIFCI_DT_RECEPCAO: TSQLTimeStampField;
    fdqryLISTA_FCIFCI_DT_VALIDACAO: TSQLTimeStampField;
    fdqryLISTA_FCIFCI_VERSAO: TStringField;
    fdqryLISTA_FCIFCI_HASH_CODE: TStringField;
    fdqryLISTA_FCIFCI_INDICADOR_VALIDACAO: TStringField;
    fdqryTB_FCIFCI_DT_RECEPCAO: TSQLTimeStampField;
    fdqryTB_FCIFCI_DT_VALIDACAO: TSQLTimeStampField;
    fdqryTB_FCIFCI_VERSAO: TStringField;
    fdqryTB_FCIFCI_HASH_CODE: TStringField;
    fdqryTB_FCIFCI_INDICADOR_VALIDACAO: TStringField;
    fdqryLISTA_FCI_PRODUTOFCIP_EMPRESA: TIntegerField;
    fdqryLISTA_FCI_PRODUTOFCIP_FCI: TIntegerField;
    fdqryLISTA_FCI_PRODUTOFCIP_PRODUTO: TIntegerField;
    fdqryLISTA_FCI_PRODUTOFCIP_NOME_PRODUTO: TStringField;
    fdqryLISTA_FCI_PRODUTOFCIP_NCM: TStringField;
    fdqryLISTA_FCI_PRODUTOFCIP_GTIN: TStringField;
    fdqryLISTA_FCI_PRODUTOFCIP_UNIDADE: TStringField;
    fdqryLISTA_FCI_PRODUTOFCIP_VALOR_SAIDA_INTERESTADUAL: TBCDField;
    fdqryLISTA_FCI_PRODUTOFCIP_VALOR_PARCELA_IMPORTACAO: TBCDField;
    fdqryLISTA_FCI_PRODUTOFCIP_CONTEUDO_IMPORTACAO: TBCDField;
    fdqryLISTA_FCI_PRODUTOFCIP_CODIGO_FCI: TStringField;
    fdqryLISTA_FCIUSU_NOME: TStringField;
    fdqryLISTA_FCI_PRODUTOFCIP_INDICADOR_VALIDACAO: TStringField;
    fdqryTB_FCIFCI_MES: TIntegerField;
    fdqryTB_FCIFCI_ANO: TIntegerField;
    fdqryTB_FCIFCI_DT_INICIAL: TDateField;
    fdqryTB_FCIFCI_DT_FINAL: TDateField;
    fdqryLISTA_FCI_PRODUTOFCIP_VALOR_TOTAL_SAIDA: TBCDField;
    fdqryLISTA_FCI_PRODUTOFCIP_QTDE_SAIDA: TBCDField;
    fdqryLISTA_FCI_PRODUTOFCIP_VALOR_ICMS_SAIDA: TBCDField;
    fdqryLISTA_FCI_PRODUTOFCIP_VALOR_IPI_SAIDA: TBCDField;
    fdqryLISTA_FCI_PRODUTOFCIP_VALOR_TOTAL_IMPORTACAO: TBCDField;
    fdqryLISTA_FCI_PRODUTOFCIP_VALOR_ICMS_IMPORTACAO: TBCDField;
    fdqryLISTA_FCI_PRODUTOFCIP_VALOR_IPI_IMPORTACAO: TBCDField;
    fdqryLISTA_FCI_PRODUTOFCIP_QTDE_IMPORTACAO: TBCDField;
    fdqryLISTA_FCI_INSUMOS: TFDQuery;
    fdqryLISTA_FCI_INSUMOSFCII_EMPRESA: TIntegerField;
    fdqryLISTA_FCI_INSUMOSFCII_FCI: TIntegerField;
    fdqryLISTA_FCI_INSUMOSFCII_PRODUTO: TIntegerField;
    fdqryLISTA_FCI_INSUMOSFCII_INSUMO: TIntegerField;
    fdqryLISTA_FCI_INSUMOSFCII_QUANTIDADE: TBCDField;
    fdqryLISTA_FCI_INSUMOSFCII_ICMS_ORIGEM: TStringField;
    fdqryLISTA_FCI_INSUMOSFCII_VALOR_COMPRA: TBCDField;
    fdqryLISTA_FCI_INSUMOSFCII_QTDE_COMPRA: TBCDField;
    fdqryLISTA_FCI_INSUMOSFCII_VALOR_MEDIO: TBCDField;
    fdqryLISTA_FCI_INSUMOSFCII_IMPORTACAO: TBCDField;
    fdqryLISTA_FCI_INSUMOSFCII_UNIDADE: TStringField;
    fdqryLISTA_FCI_INSUMOSPRD_DESCRICAO: TStringField;
    dsLISTA_FCI_INSUMOS: TDataSource;
    fdqryLISTA_FCIFCI_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_FCIFCI_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_FCIFCI_STATUS: TStringField;
    fdqryLISTA_FCIFCI_STATUS: TStringField;
    fdqryTB_FCIFCI_COD_RECEPCAO: TStringField;
    fdqryTB_FCIFCI_ARQUIVO: TBlobField;
    fdqryTB_FCIFCI_CAMINHO_ARQUIVO: TStringField;
    fdqryTB_FCIFCI_ARQ_RETORNO: TBlobField;
    fdqryTB_FCIFCI_CAMINHO_ARQ_RETORNO: TStringField;
    fdqryLISTA_FCIFCI_MES: TIntegerField;
    fdqryLISTA_FCIFCI_ANO: TIntegerField;
    fdqryLISTA_FCIFCI_DT_INICIAL: TDateField;
    fdqryLISTA_FCIFCI_DT_FINAL: TDateField;
    fdqryLISTA_FCIFCI_COD_RECEPCAO: TStringField;
    fdqryLISTA_FCI_INSUMOSFCII_VALOR_IMPORTADO: TBCDField;
    fdqryLISTA_FCI_PRODUTOFCIP_CI_ATUAL: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMFCI: TDMFCI;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

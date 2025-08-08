unit UDMIFood;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, UDMBase, iFoodManager, Datasnap.DBClient;

type
  TDMIFOOD = class(TDataModule)
    fdtrnsIFOOD: TFDTransaction;
    fdqryTB_IFOOD_CONF: TFDQuery;
    fdqryTB_IFOOD_CONFIFOOD_EMPRESA: TIntegerField;
    fdqryTB_IFOOD_CONFIFOOD_USERNAME: TStringField;
    fdqryTB_IFOOD_CONFIFOOD_PASSWORD: TStringField;
    fdqryTB_IFOOD_CONFIFOOD_FUSO_HORARIO: TStringField;
    fdqryTB_IFOOD_CONFIFOOD_MERCHANTID: TStringField;
    fdqryTB_IFOOD_CONFIFOOD_ID_LOJA: TStringField;
    fdqryTB_IFOOD_CONFIFOOD_TOKEN: TBlobField;
    dsTB_IFOOD_CONF: TDataSource;
    fdqryTB_IFOOD_CONFIFOOD_MONITORAR: TIntegerField;
    cdsPolling: TClientDataSet;
    cdsPollingid: TStringField;
    cdsPollingcode: TStringField;
    cdsPollingcreatedAt: TDateTimeField;
    cdsPollingmetaData: TStringField;
    dsPolling: TDataSource;
    dsCategorias: TDataSource;
    fdmtbCategorias: TFDMemTable;
    fdmtbProdutos: TFDMemTable;
    dsProdutos: TDataSource;
    fdmtbCategoriaProdutos: TFDMemTable;
    fdmtbCategoriaProdutosid: TStringField;
    fdmtbCategoriaProdutosexternalCode: TStringField;
    fdmtbCategoriaProdutosname: TStringField;
    fdmtbCategoriaProdutosavailability: TStringField;
    fdmtbProdutosid: TStringField;
    fdmtbProdutosexternalCode: TStringField;
    fdmtbProdutosname: TStringField;
    fdmtbProdutosdescription: TStringField;
    fdmtbProdutosavailability: TStringField;
    fdmtbProdutosmerchantId: TStringField;
    fdmtbProdutosprice: TStringField;
    fdmtbProdutossequence: TIntegerField;
    dsComplementos: TDataSource;
    fdmtbComplementos: TFDMemTable;
    dsCategoriaComplementos: TDataSource;
    fdmtbCategoriaComplementos: TFDMemTable;
    fdmtbCategoriaComplementosid: TStringField;
    fdmtbCategoriaComplementosname: TStringField;
    fdmtbCategoriaComplementosstatus: TStringField;
    fdmtbCategoriaComplementossequence: TIntegerField;
    fdmtbCategoriaComplementosminQuantity: TIntegerField;
    fdmtbCategoriaComplementosmaxQuantity: TIntegerField;
    fdmtbCategoriaComplementosexternalCode: TStringField;
    fdmtbComplementosid: TStringField;
    fdmtbComplementosname: TStringField;
    fdmtbComplementosstatus: TStringField;
    fdmtbComplementossequence: TIntegerField;
    fdmtbComplementosexternalCode: TStringField;
    fdmtbComplementosprice: TStringField;
    fdmtbComplementosdescription: TStringField;
    fdqryTB_IFOOD_CONFIFOOD_TABELA_PRECO: TIntegerField;
    fdqryTB_IFOOD_CONFIFOOD_USER_CODE: TStringField;
    fdqryTB_IFOOD_CONFIFOOD_AUTHORIZATION_CODE: TStringField;
    fdqryTB_IFOOD_CONFIFOOD_AUTHORIZAION_VERIFIER: TBlobField;
    fdqryTB_IFOOD_CONFIFOOD_EXPIRES: TIntegerField;
    fdqryTB_IFOOD_CONFIFOOD_URL_COMPLETA: TStringField;
    fdqryTB_IFOOD_CONFIFOOD_URL_CODE: TStringField;
    fdqryTB_IFOOD_CONFIFOOD_VALIDADE_TOKEN: TSQLTimeStampField;
    fdqryTB_IFOOD_CONFIFOOD_NOME_RESTAURANTE: TStringField;
    fdmtbCatalogo: TFDMemTable;
    dsCatalago: TDataSource;
    fdmtbCatalogocatalogId: TStringField;
    n: TStringField;
    fdmtbCatalogostatus: TStringField;
    fdmtbCatalogogroupId: TStringField;
    fdmtbCategoriaProdutosindex: TIntegerField;
    fdmtbCategoriaProdutostemplate: TStringField;
    fdmtbCategoriasid: TStringField;
    fdmtbCategoriasindex: TIntegerField;
    fdmtbCategoriasname: TStringField;
    fdmtbCategoriasexternalCode: TStringField;
    fdmtbCategoriasstatus: TStringField;
    fdmtbCategoriastemplate: TStringField;
    fdmtbProdutosdietaryRestrictions: TStringField;
    fdmtbCategoriaComplementosindex: TIntegerField;
    fdmtbComplementosindex: TIntegerField;
    fdmtbComplementosproductId: TStringField;
    fdqryTB_IFOOD_CONFIFOOD_REFRESH_TOKEN: TBlobField;
    cdsPollingfullCode: TStringField;
    cdsPollingstatus: TStringField;
    cdsPollingorderId: TStringField;
    fdqryIFOOD_EVENTOS: TFDQuery;
    fdqryLISTA_EVENTOS: TFDQuery;
    dsIFOOD_EVENTOS: TDataSource;
    dsLISTA_EVENTOS: TDataSource;
    fdqryIFOOD_EVENTOSIFE_ID: TStringField;
    fdqryIFOOD_EVENTOSIFE_CODE: TStringField;
    fdqryIFOOD_EVENTOSIFE_FULLCODE: TStringField;
    fdqryIFOOD_EVENTOSIFE_ORDERID: TStringField;
    fdqryIFOOD_EVENTOSIFE_CREATEDAT: TSQLTimeStampField;
    fdqryIFOOD_EVENTOSIFE_STATUS: TStringField;
    fdqryIFOOD_EVENTOSIFE_RESPOSTA: TStringField;
    fdqryIFOOD_EVENTOSIFE_METADATA: TMemoField;
    fdqryIFOOD_EVENTOSIFE_PEDIDO: TIntegerField;
    fdqryIFOOD_EVENTOSIFE_EMPRESA: TIntegerField;
    fdqryIFOOD_EVENTOSIFE_DT_HR_RESPOSTA: TSQLTimeStampField;
    fdqryIFOOD_EVENTOSIFE_USUARIO: TIntegerField;
    fdqryIFOOD_EVENTOSIFE_COD_CANCEL: TStringField;
    fdqryIFOOD_EVENTOSIFE_MOTIVO_CANCEL: TStringField;
    fdqryLISTA_EVENTOSIFE_ID: TStringField;
    fdqryLISTA_EVENTOSIFE_CODE: TStringField;
    fdqryLISTA_EVENTOSIFE_FULLCODE: TStringField;
    fdqryLISTA_EVENTOSIFE_ORDERID: TStringField;
    fdqryLISTA_EVENTOSIFE_CREATEDAT: TSQLTimeStampField;
    fdqryLISTA_EVENTOSIFE_STATUS: TStringField;
    fdqryLISTA_EVENTOSIFE_RESPOSTA: TStringField;
    fdqryLISTA_EVENTOSIFE_METADATA: TMemoField;
    fdqryLISTA_EVENTOSIFE_PEDIDO: TIntegerField;
    fdqryLISTA_EVENTOSIFE_EMPRESA: TIntegerField;
    fdqryLISTA_EVENTOSIFE_DT_HR_RESPOSTA: TSQLTimeStampField;
    fdqryLISTA_EVENTOSIFE_USUARIO: TIntegerField;
    fdqryLISTA_EVENTOSIFE_COD_CANCEL: TStringField;
    fdqryLISTA_EVENTOSIFE_MOTIVO_CANCEL: TStringField;
    fdmtbInterrupcoes: TFDMemTable;
    dsInterrupcoes: TDataSource;
    fdmtbInterrupcoesid: TStringField;
    fdmtbInterrupcoesdescription: TStringField;
    fdmtbInterrupcoesstart: TDateTimeField;
    fdmtbInterrupcoesend: TDateTimeField;
    fdqryTB_IFOOD_CONFIFOOD_ARQUIVO_IMPRESSAO: TStringField;
    fdqryTB_IFOOD_CONFIFOOD_VISUALIZAR_IMPRESSAO: TStringField;
    fdqryTB_IFOOD_CONFIFOOD_IMPRIMIR_AUTOMATICO: TStringField;
    fdqryTB_IFOOD_CONFIFOOD_AMBIENTE: TStringField;
    fdqryTB_IFOOD_CONFIFOOD_CLIENTEID: TStringField;
    fdqryTB_IFOOD_CONFIFOOD_CLIENTSECRET: TStringField;
    fdmtbProdutosproductId: TStringField;
    fdmtbCategoriaProdutositems: TWideMemoField;
    fdmtbCategoriasitems: TWideMemoField;
    fdmtbProdutosoptionGroups: TWideMemoField;
    fdmtbCategoriaComplementosoptions: TWideMemoField;
  private
    { Private declarations }
  public
    { Public declarations }
    MyiFood: TiFoodManager;
  end;

var
  DMIFOOD: TDMIFOOD;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.

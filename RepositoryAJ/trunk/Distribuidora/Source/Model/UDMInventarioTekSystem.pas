unit UDMInventarioTekSystem;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMInventarioTekSystem = class(TDataModule)
    fdtrnsInventarioTK: TFDTransaction;
    fdqryLISTA_INVENTARIO_TK: TFDQuery;
    fdqryLISTA_INVENTARIO_TKETS_EMPRESA: TIntegerField;
    fdqryLISTA_INVENTARIO_TKETS_ID: TIntegerField;
    fdqryLISTA_INVENTARIO_TKETS_DATA_INICIAL: TDateField;
    fdqryLISTA_INVENTARIO_TKETS_DATA_GERACAO: TSQLTimeStampField;
    fdqryLISTA_INVENTARIO_TKETS_USUARIO: TIntegerField;
    fdqryLISTA_INVENTARIO_TKUSU_NOME: TStringField;
    fdqryLISTA_INVENTARIO_TKETS_CAMINHO: TStringField;
    dsLISTA_INVENTARIO_TK: TDataSource;
    fdqryTB_INVENTARIO_TK: TFDQuery;
    fdqryTB_INVENTARIO_TKETS_EMPRESA: TIntegerField;
    fdqryTB_INVENTARIO_TKETS_ID: TIntegerField;
    fdqryTB_INVENTARIO_TKETS_DATA_INICIAL: TDateField;
    fdqryTB_INVENTARIO_TKETS_DATA_FINAL: TDateField;
    fdqryTB_INVENTARIO_TKETS_DATA_GERACAO: TSQLTimeStampField;
    fdqryTB_INVENTARIO_TKETS_USUARIO: TIntegerField;
    fdqryTB_INVENTARIO_TKETS_CAMINHO: TStringField;
    fdqryTB_INVENTARIO_TKETS_TIPO: TStringField;
    fdqryTB_INVENTARIO_TKETS_ARQUIVO: TStringField;
    dsTB_INVENTARIO_TK: TDataSource;
    fdqryLISTA_ESTOQUE: TFDQuery;
    fdqryLISTA_ESTOQUEPGRU_ID: TIntegerField;
    fdqryLISTA_ESTOQUEPRD_ID: TIntegerField;
    fdqryLISTA_ESTOQUEPRD_DESCRICAO: TStringField;
    fdqryLISTA_ESTOQUEPRD_UN_VENDA: TStringField;
    fdqryLISTA_ESTOQUEESTOQUE_PRODUTO: TBCDField;
    fdqryLISTA_ESTOQUEPRD_PRECO_CUSTO: TBCDField;
    fdqryLISTA_ESTOQUEPRD_NCM: TStringField;
    fdqryLISTA_GRUPO: TFDQuery;
    fdqryLISTA_GRUPOPGRU_ID: TIntegerField;
    fdqryLISTA_GRUPOPGRU_DESCRICAO: TStringField;
    fdqryLISTA_PRODUTOS: TFDQuery;
    fdqryLISTA_PRODUTOSPRD_ID: TIntegerField;
    fdqryLISTA_PRODUTOSPRD_DESCRICAO: TStringField;
    fdqryLISTA_PRODUTOSPRD_UN_VENDA: TStringField;
    fdqryLISTA_PRODUTOSPRDT_ICMS_ALIQ: TBCDField;
    fdqryLISTA_PRODUTOSPRDT_IPI_ALIQ: TBCDField;
    fdqryLISTA_PRODUTOSPRDT_ICMS_CST: TStringField;
    fdqryLISTA_PRODUTOSPRDT_TIPO_PRODUTO: TStringField;
    fdqryLISTA_PRODUTOSPRD_NCM: TStringField;
    fdqryLISTA_PRODUTOSPRD_COD_BARRAS: TStringField;
    fdqryLISTA_INVENTARIO_TKETS_TIPO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMInventarioTekSystem: TDMInventarioTekSystem;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.

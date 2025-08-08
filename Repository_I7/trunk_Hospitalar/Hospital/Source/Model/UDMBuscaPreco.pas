unit UDMBuscaPreco;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMBuscaPreco = class(TDataModule)
    fdtrnsBuscaPreco: TFDTransaction;
    fdqryLISTA_BUSCA_PRECO: TFDQuery;
    fdqryTB_BUSCA_PRECO: TFDQuery;
    dsLISTA_BUSCA_PRECO: TDataSource;
    dsTB_BUSCA_PRECO: TDataSource;
    fdqryLISTA_PRODUTO: TFDQuery;
    fdqryTB_BUSCA_PRECOCBP_EMPRESA: TIntegerField;
    fdqryTB_BUSCA_PRECOCBP_ID: TIntegerField;
    fdqryTB_BUSCA_PRECOCBP_USUARIO: TIntegerField;
    fdqryTB_BUSCA_PRECOCBP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_BUSCA_PRECOCBP_DT_EMISSAO: TDateField;
    fdqryTB_BUSCA_PRECOCBP_CAMINHO_ARQUIVO: TStringField;
    fdqryTB_BUSCA_PRECOUSU_NOME: TStringField;
    fdqryLISTA_PRODUTOPRD_EMPRESA: TIntegerField;
    fdqryLISTA_PRODUTOPRD_ID: TIntegerField;
    fdqryLISTA_PRODUTOPRD_STATUS: TStringField;
    fdqryLISTA_PRODUTOPRD_COD_BARRAS: TStringField;
    fdqryLISTA_PRODUTOPRD_DESCRICAO: TStringField;
    fdqryLISTA_PRODUTOPRD_GRUPO: TIntegerField;
    fdqryLISTA_PRODUTOPRD_SUBGRUPO: TIntegerField;
    fdqryLISTA_PRODUTOPRD_MARCA: TIntegerField;
    fdqryLISTA_PRODUTOPRD_UN_COMPRA: TStringField;
    fdqryLISTA_PRODUTOPRD_PRECO_CUSTO: TBCDField;
    fdqryLISTA_PRODUTOPRD_UN_VENDA: TStringField;
    fdqryLISTA_PRODUTOPRD_LUCRO: TBCDField;
    fdqryLISTA_PRODUTOPRD_PRECO_VENDA: TBCDField;
    fdqryLISTA_PRODUTOPRD_FOTO: TStringField;
    fdqryLISTA_PRODUTOPRD_NCM: TStringField;
    fdqryLISTA_PRODUTOPRD_LIGACAO: TIntegerField;
    fdqryLISTA_PRODUTOPRD_PESO_LIQUIDO: TBCDField;
    fdqryLISTA_PRODUTOPRD_PESO_BRUTO: TBCDField;
    fdqryLISTA_PRODUTOPRD_CONTROLA_ESTOQUE: TStringField;
    fdqryLISTA_PRODUTOPRD_ESTOQUE_MINIMO: TIntegerField;
    fdqryLISTA_PRODUTOPRD_TIPO_PRODUTO: TStringField;
    fdqryLISTA_BUSCA_PRECOCBP_EMPRESA: TIntegerField;
    fdqryLISTA_BUSCA_PRECOCBP_ID: TIntegerField;
    fdqryLISTA_BUSCA_PRECOCBP_USUARIO: TIntegerField;
    fdqryLISTA_BUSCA_PRECOCBP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_BUSCA_PRECOCBP_DT_EMISSAO: TDateField;
    fdqryLISTA_BUSCA_PRECOCBP_CAMINHO_ARQUIVO: TStringField;
    fdqryLISTA_BUSCA_PRECOUSU_NOME: TStringField;
    fdqryLISTA_PRODUTOPRD_DT_INI_PROM: TDateField;
    fdqryLISTA_PRODUTOPRD_DT_FIM_PROM: TDateField;
    fdqryLISTA_PRODUTOPRD_VALOR_PROM: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMBuscaPreco: TDMBuscaPreco;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.

unit UDMGondola;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.Client, frxClass, frxExportPDF, frxDBSet,
  ACBrETQ, FireDAC.Phys.Intf, FireDAC.DApt.Intf, ACBrBase, FireDAC.Comp.DataSet;

type
  TDMGondola = class(TDataModule)
    fdtrnsGondola: TFDTransaction;
    fdqryLISTA_GONDOLA: TFDQuery;
    fdqryTB_GONDOLA: TFDQuery;
    dsLISTA_GONDOLA: TDataSource;
    dsTB_GONDOLA: TDataSource;
    fdqryLISTA_GONDOLAGDL_EMPRESA: TIntegerField;
    fdqryLISTA_GONDOLAGDL_PRODUTO: TIntegerField;
    fdqryLISTA_GONDOLAGDL_QUANTIDADE: TIntegerField;
    fdqryLISTA_GONDOLAGDL_SELECIONADO: TStringField;
    fdqryLISTA_GONDOLAGDL_USUARIO: TIntegerField;
    fdqryLISTA_GONDOLAPRD_DESCRICAO: TStringField;
    fdqryLISTA_GONDOLAUSU_NOME: TStringField;
    fdqryTB_GONDOLAGDL_EMPRESA: TIntegerField;
    fdqryTB_GONDOLAGDL_PRODUTO: TIntegerField;
    fdqryTB_GONDOLAGDL_QUANTIDADE: TIntegerField;
    fdqryTB_GONDOLAGDL_SELECIONADO: TStringField;
    fdqryTB_GONDOLAGDL_USUARIO: TIntegerField;
    fdqryREL_GONDOLA: TFDQuery;
    fdqryREL_GONDOLAPRD_CODIGO: TStringField;
    fdqryREL_GONDOLAPRD_QTDE_CAIXA: TBCDField;
    fdqryREL_GONDOLAPRD_APLICA_DESCONTO: TStringField;
    fdqryREL_GONDOLAPRD_DESCRICAO: TStringField;
    fdqryREL_GONDOLAGDL_PRODUTO: TIntegerField;
    fdqryREL_GONDOLAGDL_QUANTIDADE: TIntegerField;
    fdqryREL_GONDOLAGDL_SELECIONADO: TStringField;
    frxdbdtstGONDOLA: TfrxDBDataset;
    fdqryREL_GONDOLAPRD_PRECO_EMBALAGEM: TStringField;
    fdqryREL_GONDOLAPRD_PRECO_VENDA: TStringField;
    fdqryREL_GONDOLAPRD_PRECO_VISTA: TStringField;
    frxrprtGONDOLA_A4: TfrxReport;
    fdqryREL_GONDOLAPRD_CAIXA_MASTER: TBCDField;
    ACBrETQ: TACBrETQ;
    fdqryEtiqueta_Gondola: TFDQuery;
    fdqryEtiqueta_GondolaGDL_EMPRESA: TIntegerField;
    fdqryEtiqueta_GondolaGDL_PRODUTO: TIntegerField;
    fdqryEtiqueta_GondolaGDL_QUANTIDADE: TIntegerField;
    fdqryEtiqueta_GondolaGDL_SELECIONADO: TStringField;
    fdqryEtiqueta_GondolaPRD_COD_BARRAS: TStringField;
    fdqryEtiqueta_GondolaPRD_DESCRICAO: TStringField;
    fdqryEtiqueta_GondolaPRD_PRECO_VENDA: TBCDField;
    fdqryEtiqueta_GondolaPRD_UN_VENDA: TStringField;
    fdqryEtiqueta_GondolaPRD_BALANCA_CODIGO: TIntegerField;
    fdqryTB_GONDOLAGDL_DESCRICAO: TStringField;
    fdqryREL_GONDOLAGDL_DESCRICAO: TStringField;
    fdqryLISTA_GONDOLAGDL_DESCRICAO: TStringField;
    fdqryEtiqueta_GondolaGDL_DESCRICAO: TStringField;
    frxDBdtsGONDOLA_ZEBRA: TfrxDBDataset;
    frxrptGONDOLA_ZEBRA: TfrxReport;
    frxrptGONDOLA_ZEBRA_3COL: TfrxReport;
    fdqryTB_GONDOLAGDL_ID: TIntegerField;
    fdqryTB_GONDOLAGDL_VALOR: TBCDField;
    fdqryTB_GONDOLAGDL_UN: TStringField;
    fdqryTB_GONDOLAGDL_CODIGO_BARRAS: TStringField;
    fdqryLISTA_GONDOLAGDL_ID: TIntegerField;
    fdqryLISTA_GONDOLAGDL_VALOR: TBCDField;
    fdqryLISTA_GONDOLAGDL_UN: TStringField;
    fdqryLISTA_GONDOLAGDL_CODIGO_BARRAS: TStringField;
    fdqryEtiqueta_GondolaGDL_USUARIO: TIntegerField;
    fdmmtGONDOLA_ZEBRA: TFDMemTable;
    fdmmtGONDOLA_ZEBRAPRD_CODIGO: TIntegerField;
    fdmmtGONDOLA_ZEBRAPRD_DESCRICAO: TStringField;
    fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS: TStringField;
    fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA: TCurrencyField;
    fdmmtGONDOLA_ZEBRAPRD_UN_VENDA: TStringField;
    fdmmtGONDOLA_ZEBRAPRD_DESCRICAO2: TStringField;
    fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS2: TStringField;
    fdmmtGONDOLA_ZEBRAPRD_DESCRICAO3: TStringField;
    fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS3: TStringField;
    frxGONDOLA_ZEBRA_76X30: TfrxReport;
    fdmmtGONDOLA_ZEBRAPRD_CODIGO2: TIntegerField;
    fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA2: TCurrencyField;
    fdmmtGONDOLA_ZEBRAPRD_UN_VENDA2: TStringField;
    fdmmtGONDOLA_ZEBRAPRD_CODIGO3: TIntegerField;
    fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA3: TCurrencyField;
    fdmmtGONDOLA_ZEBRAPRD_UN_VENDA3: TStringField;
    frxGONDOLA_ZEBRA_3COL_PRECO: TfrxReport;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMGondola: TDMGondola;

implementation

uses
  UDMBase;


{$R *.dfm}

end.

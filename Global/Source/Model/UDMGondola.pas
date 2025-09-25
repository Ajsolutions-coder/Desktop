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
    fdqryLISTA_GONDOLAGDL_EMPRESA: TIntegerField;
    fdqryLISTA_GONDOLAGDL_PRODUTO: TIntegerField;
    fdqryLISTA_GONDOLAGDL_QUANTIDADE: TIntegerField;
    fdqryLISTA_GONDOLAGDL_SELECIONADO: TStringField;
    fdqryLISTA_GONDOLAGDL_USUARIO: TIntegerField;
    fdqryLISTA_GONDOLAPRD_DESCRICAO: TStringField;
    fdqryLISTA_GONDOLAUSU_NOME: TStringField;
    fdqryLISTA_GONDOLAGDL_DESCRICAO: TStringField;
    fdqryLISTA_GONDOLAGDL_ID: TIntegerField;
    fdqryLISTA_GONDOLAGDL_VALOR: TBCDField;
    fdqryLISTA_GONDOLAGDL_UN: TStringField;
    fdqryLISTA_GONDOLAGDL_CODIGO_BARRAS: TStringField;
    fdqryTB_GONDOLA: TFDQuery;
    fdqryTB_GONDOLAGDL_EMPRESA: TIntegerField;
    fdqryTB_GONDOLAGDL_PRODUTO: TIntegerField;
    fdqryTB_GONDOLAGDL_QUANTIDADE: TIntegerField;
    fdqryTB_GONDOLAGDL_SELECIONADO: TStringField;
    fdqryTB_GONDOLAGDL_USUARIO: TIntegerField;
    fdqryTB_GONDOLAGDL_DESCRICAO: TStringField;
    fdqryTB_GONDOLAGDL_ID: TIntegerField;
    fdqryTB_GONDOLAGDL_VALOR: TBCDField;
    fdqryTB_GONDOLAGDL_UN: TStringField;
    fdqryTB_GONDOLAGDL_CODIGO_BARRAS: TStringField;
    fdqryTB_GONDOLAGDL_DT_VALIDADE: TDateField;
    fdqryTB_GONDOLAGDL_TAMANHO: TIntegerField;
    fdqryTB_GONDOLAGDL_ALGODAO: TIntegerField;
    fdqryTB_GONDOLAGDL_POLIESTER: TIntegerField;
    fdqryTB_GONDOLAGDL_ELASTANO: TIntegerField;
    dsLISTA_GONDOLA: TDataSource;
    dsTB_GONDOLA: TDataSource;
    ACBrETQ: TACBrETQ;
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

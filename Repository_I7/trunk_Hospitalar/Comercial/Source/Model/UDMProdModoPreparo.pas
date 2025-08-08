unit UDMProdModoPreparo;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMProdModoPreparo = class(TDataModule)
    fdtrnsProdModoPreparo: TFDTransaction;
    fdqryLISTA_MODO_PREPARO: TFDQuery;
    fdqryTB_MODO_PREPARO: TFDQuery;
    dsLISTA_MODO_PREPARO: TDataSource;
    dsTB_MODO_PREPARO: TDataSource;
    fdqryLISTA_MODO_PREPAROPRMP_EMPRESA: TIntegerField;
    fdqryLISTA_MODO_PREPAROPRMP_PRODUTO: TIntegerField;
    fdqryLISTA_MODO_PREPAROPRMP_MODO_PREPARO: TIntegerField;
    fdqryLISTA_MODO_PREPAROMDP_DESCRICAO: TStringField;
    fdqryTB_MODO_PREPAROPRMP_EMPRESA: TIntegerField;
    fdqryTB_MODO_PREPAROPRMP_PRODUTO: TIntegerField;
    fdqryTB_MODO_PREPAROPRMP_MODO_PREPARO: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMProdModoPreparo: TDMProdModoPreparo;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

unit UDMModoPreparo;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMModoPreparo = class(TDataModule)
    fdtrnsModoPreparo: TFDTransaction;
    fdqryLISTA_MODO_PREPARO: TFDQuery;
    fdqryTB_MODO_PREPARO: TFDQuery;
    dsLISTA_MODO_PREPARO: TDataSource;
    dsTB_MODO_PREPARO: TDataSource;
    fdqryLISTA_MODO_PREPAROMDP_ID: TIntegerField;
    fdqryLISTA_MODO_PREPAROMDP_DESCRICAO: TStringField;
    fdqryTB_MODO_PREPAROMDP_EMPRESA: TIntegerField;
    fdqryTB_MODO_PREPAROMDP_ID: TIntegerField;
    fdqryTB_MODO_PREPAROMDP_DESCRICAO: TStringField;
    fdqryPESQUISA_MODO_PREPARO: TFDQuery;
    dsPESQUISA_MODO_PREPARO: TDataSource;
    fdqryPESQUISA_MODO_PREPAROMDP_ID: TIntegerField;
    fdqryPESQUISA_MODO_PREPAROMDP_DESCRICAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMModoPreparo: TDMModoPreparo;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

unit UDMMesa;

interface

uses
  System.SysUtils, System.Classes, UDMBase, FireDAC.Stan.Intf,
  FireDAC.Comp.Client, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet;

type
  TDMMesa = class(TDataModule)
    fdtrnsMesa: TFDTransaction;
    fdqryLISTA_MESA: TFDQuery;
    fdqryLISTA_MESAMES_EMPRESA: TIntegerField;
    fdqryLISTA_MESAMES_ID: TIntegerField;
    fdqryLISTA_MESAMES_NUMERO: TIntegerField;
    fdqryLISTA_MESAMES_STATUS: TStringField;
    dsLISTA_MESA: TDataSource;
    fdqryTB_MESA: TFDQuery;
    fdqryTB_MESAMES_EMPRESA: TIntegerField;
    fdqryTB_MESAMES_ID: TIntegerField;
    fdqryTB_MESAMES_NUMERO: TIntegerField;
    fdqryTB_MESAMES_STATUS: TStringField;
    dsTB_MESA: TDataSource;
    fdqryLISTA_MESAORC_ID: TIntegerField;
    fdqryLISTA_MESAORC_VALOR_TOTAL: TBCDField;
    fdqryLISTA_MESAVDR_RSOCIAL_NOME: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMMesa: TDMMesa;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

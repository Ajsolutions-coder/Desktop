unit UDMLocalPreparo;

interface

uses
  System.SysUtils, System.Classes, UDMBase, FireDAC.Stan.Intf,
  FireDAC.Comp.Client, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet;

type
  TDMLocalPrepraro = class(TDataModule)
    fdtrnsLocalPreparo: TFDTransaction;
    fdqryTB_LOCAL_PREPARO: TFDQuery;
    dsTB_LOCAL_PREPARO: TDataSource;
    fdqryTB_LOCAL_PREPAROLOC_EMPRESA: TIntegerField;
    fdqryTB_LOCAL_PREPAROLOC_ID: TIntegerField;
    fdqryTB_LOCAL_PREPAROLOC_DESCRICAO: TStringField;
    fdqryTB_LOCAL_PREPAROLOC_STATUS: TStringField;
    fdqryTB_LOCAL_PREPAROLOC_IMPRESSORA: TStringField;
    fdqryPESQUISA_LOCAL_PREPARO: TFDQuery;
    fdqryPESQUISA_LOCAL_PREPAROLOC_EMPRESA: TIntegerField;
    fdqryPESQUISA_LOCAL_PREPAROLOC_ID: TIntegerField;
    fdqryPESQUISA_LOCAL_PREPAROLOC_DESCRICAO: TStringField;
    fdqryPESQUISA_LOCAL_PREPAROLOC_IMPRESSORA: TStringField;
    dsPESQUISA_LOCAL_PREPARO: TDataSource;
    fdqryLISTA_LOCAL_PREPARO: TFDQuery;
    fdqryLISTA_LOCAL_PREPAROLOC_EMPRESA: TIntegerField;
    fdqryLISTA_LOCAL_PREPAROLOC_ID: TIntegerField;
    fdqryLISTA_LOCAL_PREPAROLOC_DESCRICAO: TStringField;
    fdqryLISTA_LOCAL_PREPAROLOC_STATUS: TStringField;
    fdqryLISTA_LOCAL_PREPAROLOC_IMPRESSORA: TStringField;
    dsLISTA_LOCAL_PREPARO: TDataSource;
    fdqryTB_LOCAL_PREPAROLOC_MODELO: TStringField;
    fdqryTB_LOCAL_PREPAROLOC_MOSTRAR_IMPRESSORA: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMLocalPrepraro: TDMLocalPrepraro;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

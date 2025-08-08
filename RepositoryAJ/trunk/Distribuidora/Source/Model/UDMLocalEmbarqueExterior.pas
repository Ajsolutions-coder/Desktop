unit UDMLocalEmbarqueExterior;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMLocalEmbarqueExterior = class(TDataModule)
    fdtrnsLocalEmbarque: TFDTransaction;
    fdqryLISTA_LOCAL_EMBARQUE: TFDQuery;
    fdqryTB_LOCAL_EMBARQUE: TFDQuery;
    dsLISTA_LOCAL_EMBARQUE: TDataSource;
    dsTB_LOCAL_EMBARQUE: TDataSource;
    fdqryPESQUISA_LOCAL_EMBARQUE: TFDQuery;
    fdqryLISTA_LOCAL_EMBARQUELEM_ID: TIntegerField;
    fdqryLISTA_LOCAL_EMBARQUELEM_ESTADO: TStringField;
    fdqryLISTA_LOCAL_EMBARQUELEM_LOCALEMBARQUE: TStringField;
    fdqryTB_LOCAL_EMBARQUELEM_ID: TIntegerField;
    fdqryTB_LOCAL_EMBARQUELEM_ESTADO: TStringField;
    fdqryTB_LOCAL_EMBARQUELEM_LOCALEMBARQUE: TStringField;
    fdqryPESQUISA_LOCAL_EMBARQUELEM_ID: TIntegerField;
    fdqryPESQUISA_LOCAL_EMBARQUELEM_ESTADO: TStringField;
    fdqryPESQUISA_LOCAL_EMBARQUELEM_LOCALEMBARQUE: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMLocalEmbarqueExterior: TDMLocalEmbarqueExterior;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

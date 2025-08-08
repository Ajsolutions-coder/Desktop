unit UDMCest;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMCEST = class(TDataModule)
    fdtrnsCEST: TFDTransaction;
    fdqryLISTA_CEST: TFDQuery;
    fdqryTB_CEST: TFDQuery;
    dsLISTA_CEST: TDataSource;
    dsTB_CEST: TDataSource;
    fdqryPESQUISA_CEST: TFDQuery;
    fdqryLISTA_CESTCEST_CODIGO: TStringField;
    fdqryLISTA_CESTCEST_NCM: TStringField;
    fdqryLISTA_CESTCEST_DESCRICAO: TStringField;
    fdqryTB_CESTCEST_CODIGO: TStringField;
    fdqryTB_CESTCEST_NCM: TStringField;
    fdqryTB_CESTCEST_DESCRICAO: TStringField;
    fdqryPESQUISA_CESTCEST_CODIGO: TStringField;
    fdqryPESQUISA_CESTCEST_NCM: TStringField;
    fdqryPESQUISA_CESTCEST_DESCRICAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCEST: TDMCEST;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.

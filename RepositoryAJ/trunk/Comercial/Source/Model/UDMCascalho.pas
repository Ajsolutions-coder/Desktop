unit UDMCascalho;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMCascalho = class(TDataModule)
    fdtrnsCascalho: TFDTransaction;
    fdqryLISTA_CASCALHO: TFDQuery;
    fdqryTB_CASCALHO: TFDQuery;
    dsLISTA_CASCALHO: TDataSource;
    dsTB_CASCALHO: TDataSource;
    fdqryTB_CASCALHOCAS_EMPRESA: TIntegerField;
    fdqryTB_CASCALHOCAS_CASCALHO_ID: TIntegerField;
    fdqryTB_CASCALHOCAS_DESCRICAO: TStringField;
    fdqryTB_CASCALHOCAS_STATUS: TStringField;
    fdqryLISTA_CASCALHOCAS_EMPRESA: TIntegerField;
    fdqryLISTA_CASCALHOCAS_CASCALHO_ID: TIntegerField;
    fdqryLISTA_CASCALHOCAS_DESCRICAO: TStringField;
    fdqryLISTA_CASCALHOCAS_STATUS: TStringField;
    fdqryPESQUISA_CASCALHO: TFDQuery;
    dsPESQUISA_CASCALHO: TDataSource;
    fdqryPESQUISA_CASCALHOCAS_CASCALHO_ID: TIntegerField;
    fdqryPESQUISA_CASCALHOCAS_DESCRICAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCascalho: TDMCascalho;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

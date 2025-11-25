unit UDMTipoServico;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TDMTipoServico = class(TDataModule)
    fdtrnsTipoServico: TFDTransaction;
    fdqryLISTA_TIPO_SERVICO: TFDQuery;
    fdqryTB_TIPO_SERVICO: TFDQuery;
    dsLISTA_TIPO_SERVICO: TDataSource;
    dsTB_TIPO_SERVICO: TDataSource;
    fdqryLISTA_TIPO_SERVICOTPS_EMPRESA: TIntegerField;
    fdqryLISTA_TIPO_SERVICOTPS_ID: TIntegerField;
    fdqryLISTA_TIPO_SERVICOTPS_DESCRICAO: TStringField;
    fdqryTB_TIPO_SERVICOTPS_EMPRESA: TIntegerField;
    fdqryTB_TIPO_SERVICOTPS_ID: TIntegerField;
    fdqryTB_TIPO_SERVICOTPS_DESCRICAO: TStringField;
    fdqryPESQUISA_TIPO_SERVICO: TFDQuery;
    fdqryPESQUISA_TIPO_SERVICOTPS_EMPRESA: TIntegerField;
    fdqryPESQUISA_TIPO_SERVICOTPS_ID: TIntegerField;
    fdqryPESQUISA_TIPO_SERVICOTPS_DESCRICAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMTipoServico: TDMTipoServico;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

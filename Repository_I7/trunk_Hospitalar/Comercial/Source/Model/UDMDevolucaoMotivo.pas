unit UDMDevolucaoMotivo;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMDevolucaoMotivo = class(TDataModule)
    fdtrnsDevolucaoMotivo: TFDTransaction;
    fdqryTB_DEVOLUCAO_MOTIVO: TFDQuery;
    fdqryTB_DEVOLUCAO_MOTIVODEVM_EMPRESA: TIntegerField;
    fdqryTB_DEVOLUCAO_MOTIVODEVM_ID: TIntegerField;
    fdqryTB_DEVOLUCAO_MOTIVODEVM_DESCRICAO: TStringField;
    dsTB_DEVOLUCAO_MOTIVO: TDataSource;
    fdqryPESQUISA_MOTIVO: TFDQuery;
    fdqryPESQUISA_MOTIVODEVM_EMPRESA: TIntegerField;
    fdqryPESQUISA_MOTIVODEVM_ID: TIntegerField;
    fdqryPESQUISA_MOTIVODEVM_DESCRICAO: TStringField;
    fdqryTB_DEVOLUCAO_MOTIVODEVM_PLANO_CONTA: TIntegerField;
    fdqryLISTA_DEVOLUCAO_MOTIVO: TFDQuery;
    dsLISTA_DEVOLUCAO_MOTIVO: TDataSource;
    fdqryLISTA_DEVOLUCAO_MOTIVODEVM_ID: TIntegerField;
    fdqryLISTA_DEVOLUCAO_MOTIVODEVM_DESCRICAO: TStringField;
    fdqryLISTA_DEVOLUCAO_MOTIVOPLC_CODIGO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMDevolucaoMotivo: TDMDevolucaoMotivo;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.

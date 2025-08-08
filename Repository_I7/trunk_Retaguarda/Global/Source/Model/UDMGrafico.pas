unit UDMGrafico;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMGrafico = class(TDataModule)
    fdtrnsGrafico: TFDTransaction;
    fdmGrafico: TFDMemTable;
    fdqryGraficoGRA_LABELS: TStringField;
    fdqryGraficoGRA_BAR: TCurrencyField;
    fdqryGraficoGRA_PIE: TCurrencyField;
    fdqryGraficoGRA_X: TCurrencyField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMGrafico: TDMGrafico;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.

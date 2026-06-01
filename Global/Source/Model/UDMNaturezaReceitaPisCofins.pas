unit UDMNaturezaReceitaPisCofins;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMNaturezaReceitaPisCofins = class(TDataModule)
    fdtrnsNaturezaReceitaPisCofins: TFDTransaction;
    fdqryPESQUISA_NAT_RECEITA: TFDQuery;
    dsPESQUISA_NAT_RECEITA: TDataSource;
    fdqryPESQUISA_NAT_RECEITAID: TIntegerField;
    fdqryPESQUISA_NAT_RECEITACODIGO: TStringField;
    fdqryPESQUISA_NAT_RECEITADESCRICAO: TStringField;
    fdqryPESQUISA_NAT_RECEITACST: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMNaturezaReceitaPisCofins: TDMNaturezaReceitaPisCofins;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.

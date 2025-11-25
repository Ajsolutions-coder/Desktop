unit UDMECF;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMECF = class(TDataModule)
    fdtrnsEcf: TFDTransaction;
    fdqryPESQUISA_ECF: TFDQuery;
    fdqryPESQUISA_ECFECF_ID: TIntegerField;
    fdqryPESQUISA_ECFECF_DESCRICAO: TStringField;
    fdqryPESQUISA_ECFECF_NUMERO_CX: TStringField;
    fdqryPESQUISA_ECFECF_MODELO: TStringField;
    fdqryPESQUISA_ECFECF_NUMERO_SERIE: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMECF: TDMECF;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

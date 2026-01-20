unit UDMUnidadeMedida;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMUnidadeMedida = class(TDataModule)
    fdtrnsUnidadeMedida: TFDTransaction;
    fdqryLISTA_UNIDADE_MEDIDA: TFDQuery;
    fdqryTB_UNIDADE_MEDIDA: TFDQuery;
    dsLISTA_UNIDADE_MEDIDA: TDataSource;
    dsTB_UNIDADE_MEDIDA: TDataSource;
    fdqryLISTA_UNIDADE_MEDIDAUN_SIGLA: TStringField;
    fdqryLISTA_UNIDADE_MEDIDAUN_DESCRICAO: TStringField;
    fdqryTB_UNIDADE_MEDIDAUN_SIGLA: TStringField;
    fdqryTB_UNIDADE_MEDIDAUN_DESCRICAO: TStringField;
    fdqryPESQUISA_UNIDADE_MEDIDA: TFDQuery;
    dsPESQUISA_UNIDADE_MEDIDA: TDataSource;
    fdqryPESQUISA_UNIDADE_MEDIDAUN_SIGLA: TStringField;
    fdqryPESQUISA_UNIDADE_MEDIDAUN_DESCRICAO: TStringField;
    fdqryLISTA_UNIDADE_MEDIDAUN_FRACIONADO: TStringField;
    fdqryTB_UNIDADE_MEDIDAUN_FRACIONADO: TStringField;
    fdqryTB_UNIDADE_MEDIDAUN_PESAVEL: TStringField;
    fdqryLISTA_UNIDADE_MEDIDAUN_PESAVEL: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMUnidadeMedida: TDMUnidadeMedida;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.

unit UDMFeriado;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMFeriado = class(TDataModule)
    fdtrnsFeriado: TFDTransaction;
    fdqryLISTA_FERIADOS: TFDQuery;
    dsLISTA_FERIADOS: TDataSource;
    dsTB_FERIADOS: TDataSource;
    fdqryTB_FERIADOS: TFDQuery;
    fdqryLISTA_FERIADOSFER_ID: TIntegerField;
    fdqryLISTA_FERIADOSFER_DIA: TIntegerField;
    fdqryLISTA_FERIADOSFER_MES: TIntegerField;
    fdqryLISTA_FERIADOSFER_ANO: TIntegerField;
    fdqryLISTA_FERIADOSFER_DESCRICAO: TStringField;
    fdqryLISTA_FERIADOSFER_REPETIR_ANOS: TStringField;
    fdqryLISTA_FERIADOSFER_TIPO: TStringField;
    fdqryTB_FERIADOSFER_ID: TIntegerField;
    fdqryTB_FERIADOSFER_DIA: TIntegerField;
    fdqryTB_FERIADOSFER_MES: TIntegerField;
    fdqryTB_FERIADOSFER_ANO: TIntegerField;
    fdqryTB_FERIADOSFER_DESCRICAO: TStringField;
    fdqryTB_FERIADOSFER_REPETIR_ANOS: TStringField;
    fdqryTB_FERIADOSFER_TIPO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMFeriado: TDMFeriado;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.

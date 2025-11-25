unit UDMOcorrencia;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMOcorrencia = class(TDataModule)
    fdtrnsOcorrencia: TFDTransaction;
    fdqryLISTA_OCORRENCIA: TFDQuery;
    dsLISTA_OCORRENCIA: TDataSource;
    dsTB_OCORRENCIA: TDataSource;
    fdqryTB_OCORRENCIA: TFDQuery;
    fdqryLISTA_OCORRENCIAOCO_EMPRESA: TIntegerField;
    fdqryLISTA_OCORRENCIAOCO_ID: TIntegerField;
    fdqryLISTA_OCORRENCIAOCO_DESCRICAO: TStringField;
    fdqryLISTA_OCORRENCIAOCO_TIPO: TStringField;
    fdqryLISTA_OCORRENCIAOCO_FATOR: TStringField;
    fdqryLISTA_OCORRENCIAOCO_VALOR: TBCDField;
    fdqryTB_OCORRENCIAOCO_EMPRESA: TIntegerField;
    fdqryTB_OCORRENCIAOCO_ID: TIntegerField;
    fdqryTB_OCORRENCIAOCO_DESCRICAO: TStringField;
    fdqryTB_OCORRENCIAOCO_TIPO: TStringField;
    fdqryTB_OCORRENCIAOCO_FATOR: TStringField;
    fdqryTB_OCORRENCIAOCO_VALOR: TBCDField;
    fdqryLISTA_OCORRENCIAOCO_STATUS: TStringField;
    fdqryTB_OCORRENCIAOCO_STATUS: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMOcorrencia: TDMOcorrencia;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

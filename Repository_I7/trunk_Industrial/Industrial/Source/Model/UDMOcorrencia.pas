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
    fdqryPESQUISAR_OCORRENCIA: TFDQuery;
    fdqryPESQUISAR_OCORRENCIAOCO_ID: TIntegerField;
    fdqryPESQUISAR_OCORRENCIAOCO_DESCRICAO: TStringField;
    fdqryPESQUISAR_OCORRENCIAOCO_TIPO: TStringField;
    fdqryPESQUISAR_OCORRENCIAOCO_FATOR: TStringField;
    fdqryPESQUISAR_OCORRENCIAOCO_VALOR: TBCDField;
    fdqryPESQUISAR_OCORRENCIAOCO_EMPRESA: TIntegerField;
    fdqryPESQUISAR_OCORRENCIAOCO_STATUS: TStringField;
    fdqryTB_OCORRENCIAOCO_REPETIR_ANUAL: TStringField;
    fdqryTB_OCORRENCIAOCO_TODOS_COL: TStringField;
    fdqryTB_OCORRENCIAOCO_JANEIRO: TStringField;
    fdqryTB_OCORRENCIAOCO_FEVEREIRO: TStringField;
    fdqryTB_OCORRENCIAOCO_MARCO: TStringField;
    fdqryTB_OCORRENCIAOCO_ABRIL: TStringField;
    fdqryTB_OCORRENCIAOCO_MAIO: TStringField;
    fdqryTB_OCORRENCIAOCO_JUNHO: TStringField;
    fdqryTB_OCORRENCIAOCO_JULHO: TStringField;
    fdqryTB_OCORRENCIAOCO_AGOSTO: TStringField;
    fdqryTB_OCORRENCIAOCO_SETEMBRO: TStringField;
    fdqryTB_OCORRENCIAOCO_OUTUBRO: TStringField;
    fdqryTB_OCORRENCIAOCO_NOVEMBRO: TStringField;
    fdqryTB_OCORRENCIAOCO_DEZEMBRO: TStringField;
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

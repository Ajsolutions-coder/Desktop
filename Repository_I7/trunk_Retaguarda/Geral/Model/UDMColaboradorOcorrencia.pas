unit UDMColaboradorOcorrencia;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMColaboradorOcorrencia = class(TDataModule)
    fdtrnsColaboradorOcorrencia: TFDTransaction;
    fdqryLISTA_COL_OCOR: TFDQuery;
    fdqryTB_COL_OCOR: TFDQuery;
    dsLISTA_COL_OCOR: TDataSource;
    dsTB_COL_OCOR: TDataSource;
    fdqryLISTA_COL_OCORCOC_EMPRESA: TIntegerField;
    fdqryLISTA_COL_OCORCOC_ID: TIntegerField;
    fdqryLISTA_COL_OCORCOC_COLABORADOR: TIntegerField;
    fdqryLISTA_COL_OCORCOC_DT_EMISSAO: TDateField;
    fdqryLISTA_COL_OCORCOC_VALOR: TBCDField;
    fdqryLISTA_COL_OCORCOC_OBSERVACAO: TBlobField;
    fdqryLISTA_COL_OCORCOC_STATUS: TStringField;
    fdqryLISTA_COL_OCORCOC_USUARIO: TIntegerField;
    fdqryLISTA_COL_OCORCOC_TIPO: TStringField;
    fdqryLISTA_COL_OCORCOC_OCORRENCIA: TIntegerField;
    fdqryLISTA_COL_OCORCOL_NOME: TStringField;
    fdqryLISTA_COL_OCORUSU_NOME: TStringField;
    fdqryTB_COL_OCORCOC_EMPRESA: TIntegerField;
    fdqryTB_COL_OCORCOC_ID: TIntegerField;
    fdqryTB_COL_OCORCOC_COLABORADOR: TIntegerField;
    fdqryTB_COL_OCORCOC_DT_EMISSAO: TDateField;
    fdqryTB_COL_OCORCOC_VALOR: TBCDField;
    fdqryTB_COL_OCORCOC_OBSERVACAO: TBlobField;
    fdqryTB_COL_OCORCOC_STATUS: TStringField;
    fdqryTB_COL_OCORCOC_USUARIO: TIntegerField;
    fdqryTB_COL_OCORCOC_TIPO: TStringField;
    fdqryTB_COL_OCORCOC_OCORRENCIA: TIntegerField;
    fdqryTB_COL_OCORCOC_DESCRICAO: TStringField;
    fdqryTB_COL_OCORCOC_FATOR: TStringField;
    fdqryTB_COL_OCORCOC_JANEIRO: TStringField;
    fdqryTB_COL_OCORCOC_FEVEREIRO: TStringField;
    fdqryTB_COL_OCORCOC_MARCO: TStringField;
    fdqryTB_COL_OCORCOC_MAIO: TStringField;
    fdqryTB_COL_OCORCOC_JUNHO: TStringField;
    fdqryTB_COL_OCORCOC_JULHO: TStringField;
    fdqryTB_COL_OCORCOC_AGOSTO: TStringField;
    fdqryTB_COL_OCORCOC_SETEMBRO: TStringField;
    fdqryTB_COL_OCORCOC_OUTUBRO: TStringField;
    fdqryTB_COL_OCORCOC_NOVEMBRO: TStringField;
    fdqryTB_COL_OCORCOC_DEZEMBRO: TStringField;
    fdqryTB_COL_OCORCOC_REPETIR_ANUAL: TStringField;
    fdqryTB_COL_OCORCOC_ABRIL: TStringField;
    fdqryLISTA_COL_OCORCOC_DESCRICAO: TStringField;
    fdqryLISTA_COL_OCORCOC_FATOR: TStringField;
    fdqryLISTA_COL_OCORCOC_JANEIRO: TStringField;
    fdqryLISTA_COL_OCORCOC_FEVEREIRO: TStringField;
    fdqryLISTA_COL_OCORCOC_MARCO: TStringField;
    fdqryLISTA_COL_OCORCOC_ABRIL: TStringField;
    fdqryLISTA_COL_OCORCOC_MAIO: TStringField;
    fdqryLISTA_COL_OCORCOC_JUNHO: TStringField;
    fdqryLISTA_COL_OCORCOC_JULHO: TStringField;
    fdqryLISTA_COL_OCORCOC_AGOSTO: TStringField;
    fdqryLISTA_COL_OCORCOC_SETEMBRO: TStringField;
    fdqryLISTA_COL_OCORCOC_OUTUBRO: TStringField;
    fdqryLISTA_COL_OCORCOC_NOVEMBRO: TStringField;
    fdqryLISTA_COL_OCORCOC_DEZEMBRO: TStringField;
    fdqryLISTA_COL_OCORCOC_REPETIR_ANUAL: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMColaboradorOcorrencia: TDMColaboradorOcorrencia;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase, UClassGlobal;

{$R *.dfm}

end.

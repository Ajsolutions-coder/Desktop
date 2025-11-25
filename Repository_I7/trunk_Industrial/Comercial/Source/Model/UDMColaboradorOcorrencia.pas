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
    fdqryLISTA_COL_OCOROCO_DESCRICAO: TStringField;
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

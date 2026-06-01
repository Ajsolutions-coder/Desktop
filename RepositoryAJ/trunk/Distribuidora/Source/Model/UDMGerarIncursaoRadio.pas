unit UDMGerarIncursaoRadio;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMGerarIncursaoRadio = class(TDataModule)
    fdqryLISTA_INCURSAO_RADIO: TFDQuery;
    dsLISTA_INCURSAO_RADIO: TDataSource;
    fdqryLISTA_INCURSAO_RADIOGRM_TIPO: TStringField;
    fdqryLISTA_INCURSAO_RADIOGRM_EMPRESA: TIntegerField;
    fdqryLISTA_INCURSAO_RADIOGRM_ID: TIntegerField;
    fdqryLISTA_INCURSAO_RADIOGRM_ID_PROGRAMA: TIntegerField;
    fdqryLISTA_INCURSAO_RADIOGRM_INTERVALO: TIntegerField;
    fdqryLISTA_INCURSAO_RADIOGRM_DIAS: TIntegerField;
    fdqryLISTA_INCURSAO_RADIOGRM_DT_MONTAGEM: TSQLTimeStampField;
    fdqryLISTA_INCURSAO_RADIOGRM_USUARIO: TIntegerField;
    fdqryLISTA_INCURSAO_RADIOGRM_CLIENTE: TIntegerField;
    fdqryLISTA_INCURSAO_RADIOGRM_TIPO_1: TStringField;
    fdqryLISTA_INCURSAO_RADIOGRM_JINGLE: TIntegerField;
    fdqryLISTA_INCURSAO_RADIOGRM_DATA_EXEC: TDateField;
    fdqryLISTA_INCURSAO_RADIOGRM_HORA_EXEC: TTimeField;
    fdqryLISTA_INCURSAO_RADIOCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_INCURSAO_RADIOGRR_DESCRICAO: TStringField;
    fdqryLISTA_INCURSAO_RADIOGRM_DIA_SEMANA: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMGerarIncursaoRadio: TDMGerarIncursaoRadio;

implementation

uses
  UDMProgramasRadio;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

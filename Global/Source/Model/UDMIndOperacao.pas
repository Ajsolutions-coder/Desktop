unit UDMIndOperacao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMIndOperacao = class(TDataModule)
    fdtrnsIndOperacao: TFDTransaction;
    fdqryLISTA_IND_OPERACAO: TFDQuery;
    dsLISTA_IND_OPERACAO: TDataSource;
    fdqryLISTA_IND_OPERACAOIND_CODIGO: TStringField;
    fdqryLISTA_IND_OPERACAOIND_NOME: TStringField;
    fdqryLISTA_IND_OPERACAOIND_DISP_LEGAL: TStringField;
    fdqryLISTA_IND_OPERACAOIND_LOCAL_OPERACAO: TStringField;
    fdqryLISTA_IND_OPERACAOIND_LOCAL_FORNEC: TStringField;
    fdqryLISTA_IND_OPERACAOIND_CARACT_FORNEC: TStringField;
    fdqryLISTA_IND_OPERACAOIND_DT_PUBLICACAO: TSQLTimeStampField;
    fdqryLISTA_IND_OPERACAOIND_DT_INICIO: TSQLTimeStampField;
    fdqryLISTA_IND_OPERACAOIND_DT_FIM: TSQLTimeStampField;
    fdqryLISTA_IND_OPERACAOIND_STATUS: TStringField;
    fdqryTB_IND_OPERACAO: TFDQuery;
    fdqryTB_IND_OPERACAOIND_CODIGO: TStringField;
    fdqryTB_IND_OPERACAOIND_NOME: TStringField;
    fdqryTB_IND_OPERACAOIND_DISP_LEGAL: TStringField;
    fdqryTB_IND_OPERACAOIND_LOCAL_OPERACAO: TStringField;
    fdqryTB_IND_OPERACAOIND_LOCAL_FORNEC: TStringField;
    fdqryTB_IND_OPERACAOIND_CARACT_FORNEC: TStringField;
    fdqryTB_IND_OPERACAOIND_DT_PUBLICACAO: TSQLTimeStampField;
    fdqryTB_IND_OPERACAOIND_DT_INICIO: TSQLTimeStampField;
    fdqryTB_IND_OPERACAOIND_DT_FIM: TSQLTimeStampField;
    fdqryTB_IND_OPERACAOIND_STATUS: TStringField;
    dsTB_IND_OPERACAO: TDataSource;
    dsPESQUISAR_IND_OPERACAO: TDataSource;
    fdqryPESQUISAR_IND_OPERACAO: TFDQuery;
    fdqryPESQUISAR_IND_OPERACAOIND_CODIGO: TStringField;
    fdqryPESQUISAR_IND_OPERACAOIND_NOME: TStringField;
    fdqryPESQUISAR_IND_OPERACAOIND_DISP_LEGAL: TStringField;
    fdqryPESQUISAR_IND_OPERACAOIND_LOCAL_OPERACAO: TStringField;
    fdqryPESQUISAR_IND_OPERACAOIND_LOCAL_FORNEC: TStringField;
    fdqryPESQUISAR_IND_OPERACAOIND_CARACT_FORNEC: TStringField;
    fdqryPESQUISAR_IND_OPERACAOIND_DT_PUBLICACAO: TSQLTimeStampField;
    fdqryPESQUISAR_IND_OPERACAOIND_DT_INICIO: TSQLTimeStampField;
    fdqryPESQUISAR_IND_OPERACAOIND_DT_FIM: TSQLTimeStampField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMIndOperacao: TDMIndOperacao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.

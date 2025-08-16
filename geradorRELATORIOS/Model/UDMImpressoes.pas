unit UDMImpressoes;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMImpressoes = class(TDataModule)
    fdtrnsImpressoes: TFDTransaction;
    fdqryTB_IMPRESSAO: TFDQuery;
    fdqryTB_IMPRESSAOIMP_ID: TIntegerField;
    fdqryTB_IMPRESSAOIMP_ARQUIVO: TStringField;
    fdqryTB_IMPRESSAOIMP_PRINCIPAL: TStringField;
    fdqryTB_IMPRESSAOIMP_TELA: TStringField;
    fdqryTB_IMPRESSAOIMP_DESCRICAO_TELA: TStringField;
    fdqryTB_IMPRESSAOIMP_USUARIO_ADM: TIntegerField;
    fdqryTB_IMPRESSAOIMP_USUARIO: TIntegerField;
    dsTB_IMPRESSAO: TDataSource;
    fdqryLISTA_IMPRESSAO: TFDQuery;
    fdqryLISTA_IMPRESSAOIMP_ID: TIntegerField;
    fdqryLISTA_IMPRESSAOIMP_ARQUIVO: TStringField;
    fdqryLISTA_IMPRESSAOREL_NOME: TStringField;
    fdqryLISTA_IMPRESSAOREL_DESCRICAO: TStringField;
    fdqryLISTA_IMPRESSAOIMP_PRINCIPAL: TStringField;
    fdqryLISTA_IMPRESSAOIMP_TELA: TStringField;
    fdqryLISTA_IMPRESSAOIMP_DESCRICAO_TELA: TStringField;
    fdqryLISTA_IMPRESSAOIMP_USUARIO_ADM: TIntegerField;
    fdqryLISTA_IMPRESSAOIMP_USUARIO: TIntegerField;
    fdqryLISTA_IMPRESSAOUSU_NOME: TStringField;
    fdqryLISTA_IMPRESSAOUSU_NOME_ADM: TStringField;
    fdqryLISTA_IMPRESSAONOME_PASTA: TStringField;
    dsLISTA_IMPRESSAO: TDataSource;
    fdqryTB_IMPRESSAOIMP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_IMPRESSAOIMP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_IMPRESSAOIMP_TODOS: TStringField;
    fdqryLISTA_IMPRESSAOIMP_TODOS: TStringField;
    fdqryTB_IMPRESSAOIMP_SQL: TStringField;
    fdqryTB_IMPRESSAOIMP_SQL_DESCRICAO: TStringField;
    fdqryPESQUISA_IMPRESSAO: TFDQuery;
    fdqryPESQUISA_IMPRESSAOIMP_ID: TIntegerField;
    fdqryPESQUISA_IMPRESSAOIMP_ARQUIVO: TStringField;
    fdqryPESQUISA_IMPRESSAOIMP_PRINCIPAL: TStringField;
    fdqryPESQUISA_IMPRESSAOIMP_TELA: TStringField;
    fdqryPESQUISA_IMPRESSAOIMP_DESCRICAO_TELA: TStringField;
    fdqryPESQUISA_IMPRESSAOIMP_USUARIO_ADM: TIntegerField;
    fdqryPESQUISA_IMPRESSAOIMP_USUARIO: TIntegerField;
    fdqryPESQUISA_IMPRESSAOIMP_TODOS: TStringField;
    fdqryPESQUISA_IMPRESSAOIMP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryPESQUISA_IMPRESSAOREL_NOME: TStringField;
    fdqryPESQUISA_IMPRESSAOREL_DESCRICAO: TStringField;
    fdqryPESQUISA_IMPRESSAONOME_PASTA: TStringField;
    fdqryPESQUISA_IMPRESSAOTIPO_IMPRESSAO: TStringField;
    fdqryPESQUISA_IMPRESSAOIMP_IMPRESSORA: TIntegerField;
    fdqryPESQUISA_IMPRESSAOIMP_DIALOG: TStringField;
    fdqryPESQUISA_IMPRESSAOIMP_PREVIEW: TStringField;
    dsPESQUISA_IMPRESSAO: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMImpressoes: TDMImpressoes;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.

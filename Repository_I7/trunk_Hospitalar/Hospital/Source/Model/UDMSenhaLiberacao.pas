unit UDMSenhaLiberacao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, frxClass, frxDBSet;

type
  TDMSenhaLiberacao = class(TDataModule)
    transSenhaLiberacao: TFDTransaction;
    fdqryLISTA_LIB_SENHA: TFDQuery;
    dtsLISTA_LIB_SENHA: TDataSource;
    dtsTB_LIB_SENHA: TDataSource;
    fdqryPESQUISA_LIB_SENHA: TFDQuery;
    dtsPESQUISA_LIB_SENHA: TDataSource;
    fdqryTB_LIB_SENHA: TFDQuery;
    fdqryLISTA_LIB_SENHASEN_LIB_EMPRESA: TIntegerField;
    fdqryLISTA_LIB_SENHASEN_LIB_ID: TIntegerField;
    fdqryLISTA_LIB_SENHASEN_LIB_NOME_RESPONSAVEL: TStringField;
    fdqryLISTA_LIB_SENHASEN_LIB_SENHA: TStringField;
    fdqryPESQUISA_LIB_SENHASEN_LIB_EMPRESA: TIntegerField;
    fdqryPESQUISA_LIB_SENHASEN_LIB_ID: TIntegerField;
    fdqryPESQUISA_LIB_SENHASEN_LIB_NOME_RESPONSAVEL: TStringField;
    fdqryPESQUISA_LIB_SENHASEN_LIB_SENHA: TStringField;
    fdqryTB_LIB_SENHASEN_LIB_EMPRESA: TIntegerField;
    fdqryTB_LIB_SENHASEN_LIB_ID: TIntegerField;
    fdqryTB_LIB_SENHASEN_LIB_NOME_RESPONSAVEL: TStringField;
    fdqryTB_LIB_SENHASEN_LIB_SENHA: TStringField;
    fdqryLISTA_LIB_SENHASEN_LIB_DATA_CADASTRO: TDateField;
    fdqryLISTA_LIB_SENHASEN_LIB_CONFIRMACAO_SENHA: TStringField;
    fdqryLISTA_LIB_SENHASEN_LIB_STATUS: TStringField;
    fdqryTB_LIB_SENHASEN_LIB_DATA_CADASTRO: TDateField;
    fdqryTB_LIB_SENHASEN_LIB_CONFIRMACAO_SENHA: TStringField;
    fdqryTB_LIB_SENHASEN_LIB_STATUS: TStringField;
    fdqryPESQUISA_LIB_SENHASEN_LIB_DATA_CADASTRO: TDateField;
    fdqryPESQUISA_LIB_SENHASEN_LIB_CONFIRMACAO_SENHA: TStringField;
    fdqryPESQUISA_LIB_SENHASEN_LIB_STATUS: TStringField;
    fdmtbLISTA_LIB_SENHAUSU_NOME: TStringField;
    fdqryTB_LIB_SENHASEN_LIB_USUARIO: TIntegerField;
    frxdbdtstCARTAO_SENHA: TfrxDBDataset;
    fdqryCARTAO_SENHA: TFDQuery;
    fdqryCARTAO_SENHAUSU_NOME: TStringField;
    fdqryCARTAO_SENHASEN_LIB_SENHA: TStringField;
    frxrprtCARTAO_SENHA: TfrxReport;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMSenhaLiberacao: TDMSenhaLiberacao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMEmpresa;

{$R *.dfm}

end.

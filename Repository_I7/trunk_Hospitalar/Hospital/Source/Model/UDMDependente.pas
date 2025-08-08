unit UDMDependente;

interface

uses
  System.Classes, UDMBase, Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet;

type
  TDMDependente = class(TDataModule)
    fdtrnsDependente: TFDTransaction;
    fdqryLISTA_DEPENDENTE: TFDQuery;
    fdqryLISTA_DEPENDENTEDEP_ID: TIntegerField;
    fdqryLISTA_DEPENDENTEDEP_NOME: TStringField;
    fdqryLISTA_DEPENDENTEDEP_DT_NASCIMENTO: TDateField;
    fdqryLISTA_DEPENDENTEDEP_ENDERECO: TStringField;
    fdqryLISTA_DEPENDENTEDEP_BAIRRO: TStringField;
    fdqryLISTA_DEPENDENTEDEP_NUMERO: TStringField;
    fdqryLISTA_DEPENDENTEDEP_COMPLEMENTO: TStringField;
    fdqryLISTA_DEPENDENTEDEP_CEP: TStringField;
    fdqryLISTA_DEPENDENTEDEP_STATUS: TStringField;
    fdqryLISTA_DEPENDENTEDEP_CPF: TStringField;
    fdqryLISTA_DEPENDENTEDEP_RG: TStringField;
    fdqryLISTA_DEPENDENTEDEP_DT_CADASTRO: TDateField;
    dsLISTA_DEPENDENTE: TDataSource;
    fdqryPESQUISA_DEPENDENTE: TFDQuery;
    fdqryPESQUISA_DEPENDENTEDEP_ID: TIntegerField;
    fdqryPESQUISA_DEPENDENTEDEP_NOME: TStringField;
    fdqryPESQUISA_DEPENDENTEDEP_APELIDO: TStringField;
    dsPESQUISA_DEPENDENTE: TDataSource;
    fdqryTB_DEPENDENTE: TFDQuery;
    fdqryTB_DEPENDENTEDEP_EMPRESA: TIntegerField;
    fdqryTB_DEPENDENTEDEP_ID: TIntegerField;
    fdqryTB_DEPENDENTEDEP_NOME: TStringField;
    fdqryTB_DEPENDENTEDEP_DT_NASCIMENTO: TDateField;
    fdqryTB_DEPENDENTEDEP_ENDERECO: TStringField;
    fdqryTB_DEPENDENTEDEP_BAIRRO: TStringField;
    fdqryTB_DEPENDENTEDEP_NUMERO: TStringField;
    fdqryTB_DEPENDENTEDEP_COMPLEMENTO: TStringField;
    fdqryTB_DEPENDENTEDEP_CIDADE: TIntegerField;
    fdqryTB_DEPENDENTEDEP_CEP: TStringField;
    fdqryTB_DEPENDENTEDEP_STATUS: TStringField;
    fdqryTB_DEPENDENTEDEP_CPF: TStringField;
    fdqryTB_DEPENDENTEDEP_RG: TStringField;
    fdqryTB_DEPENDENTEDEP_DT_CADASTRO: TDateField;
    dsTB_DEPENDENTE: TDataSource;
    fdqryTB_DEPENDENTEDEP_PROFISSAO: TStringField;
    fdqryTB_DEPENDENTEDEP_CARTEIRA: TStringField;
    fdqryTB_DEPENDENTEDEP_NOME_MAE: TStringField;
    fdqryTB_DEPENDENTEDEP_CARTEIRA_TRABALHO: TStringField;
    fdqryTB_DEPENDENTEDEP_SERIE: TStringField;
    fdqryTB_DEPENDENTEDEP_EMAIL: TStringField;
    fdqryTB_DEPENDENTEDEP_OBSERVACAO: TStringField;
    fdqryLISTA_DEPENDENTEDEP_PROFISSAO: TStringField;
    fdqryLISTA_DEPENDENTEDEP_CARTEIRA: TStringField;
    fdqryLISTA_DEPENDENTEDEP_NOME_MAE: TStringField;
    fdqryLISTA_DEPENDENTEDEP_CARTEIRA_TRABALHO: TStringField;
    fdqryLISTA_DEPENDENTEDEP_SERIE: TStringField;
    fdqryLISTA_DEPENDENTEDEP_EMAIL: TStringField;
    fdqryLISTA_DEPENDENTEDEP_OBSERVACAO: TStringField;
    fdqryLISTA_DEPENDENTECID_NOME: TStringField;
    fdqryLISTA_DEPENDENTEEST_SIGLA: TStringField;
    fdqryTB_DEPENDENTEDEP_EST_CIVIL: TStringField;
    fdqryLISTA_DEPENDENTEDEP_EST_CIVIL: TStringField;
    fdqryTB_DEPENDENTEDEP_PARENTESCO: TStringField;
    fdqryLISTA_DEPENDENTEDEP_PARENTESCO: TStringField;
    fdqryTB_DEPENDENTEDEP_SEXO: TStringField;
    fdqryLISTA_DEPENDENTEDEP_SEXO: TStringField;
    fdqryTB_DEPENDENTEDEP_EMITIDA: TStringField;
    fdqryLISTA_DEPENDENTEDEP_EMITIDA: TStringField;
    fdqryLISTA_DEPENDENTEDEP_CELULAR: TStringField;
    fdqryTB_DEPENDENTEDEP_CELULAR: TStringField;
    fdqryTB_DEPENDENTEDEP_CLIENTE: TIntegerField;
    fdqryLISTA_DEPENDENTEDEP_CLIENTE: TIntegerField;
    fdqryLISTA_DEPENDENTECLI_RSOCIAL_NOME: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMDependente: TDMDependente;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

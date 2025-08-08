unit UDMUsuario;

interface

uses
  System.Classes,

  Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet;

type
  TDMUsuario = class(TDataModule)
    fdtrnsUsuario: TFDTransaction;
    fdqryTB_USUARIO: TFDQuery;
    fdqryLISTA_USUARIO: TFDQuery;
    dsLISTA_USUARIO: TDataSource;
    dsTB_USUARIO: TDataSource;
    fdqryLISTA_USUARIOUSU_ID: TIntegerField;
    fdqryLISTA_USUARIOUSU_NOME: TStringField;
    fdqryLISTA_USUARIOUSU_LOGIN: TStringField;
    fdqryLISTA_USUARIOUSU_SENHA: TStringField;
    fdqryTB_USUARIOUSU_ID: TIntegerField;
    fdqryTB_USUARIOUSU_NOME: TStringField;
    fdqryTB_USUARIOUSU_LOGIN: TStringField;
    fdqryTB_USUARIOUSU_SENHA: TStringField;
    fdqryLISTA_USU_PERMISSOES: TFDQuery;
    dsLISTA_USU_PERMISSOES: TDataSource;
    fdqryLISTA_USU_PERMISSOESUPER_USUARIO: TIntegerField;
    fdqryLISTA_USU_PERMISSOESUPER_EMPRESA: TIntegerField;
    fdqryLISTA_USU_PERMISSOESUPER_FORMULARIO: TIntegerField;
    fdqryLISTA_USU_PERMISSOESUPER_INCLUIR: TStringField;
    fdqryLISTA_USU_PERMISSOESUPER_ALTERAR: TStringField;
    fdqryLISTA_USU_PERMISSOESUPER_EXCLUIR: TStringField;
    fdqryLISTA_USU_PERMISSOESUPER_CANCELAR: TStringField;
    fdqryLISTA_USU_PERMISSOESEMP_RAZAO_SOCIAL: TStringField;
    fdqryLISTA_USU_PERMISSOESFORM_DESCRICAO: TStringField;
    dsTB_USU_PERMISSOES: TDataSource;
    fdqryTB_USU_PERMISSOES: TFDQuery;
    fdqryTB_USU_PERMISSOESUPER_USUARIO: TIntegerField;
    fdqryTB_USU_PERMISSOESUPER_EMPRESA: TIntegerField;
    fdqryTB_USU_PERMISSOESUPER_FORMULARIO: TIntegerField;
    fdqryTB_USU_PERMISSOESUPER_INCLUIR: TStringField;
    fdqryTB_USU_PERMISSOESUPER_ALTERAR: TStringField;
    fdqryTB_USU_PERMISSOESUPER_EXCLUIR: TStringField;
    fdqryTB_USU_PERMISSOESUPER_CANCELAR: TStringField;
    fdqryTB_USU_PERMISSOESFORM_DESCRICAO: TStringField;
    fdqryTB_USU_PERMISSOESUSU_NOME: TStringField;
    fdqryTB_FORMULARIO_HABILITADO: TFDQuery;
    fdqryTB_FORMULARIO_HABILITADOFORM_ID: TIntegerField;
    fdqryTB_FORMULARIO_HABILITADOFORM_ACAO: TStringField;
    fdqryTB_FORMULARIO_HABILITADOFORM_DESCRICAO: TStringField;
    fdqryTB_FORMULARIO_HABILITADOFORM_HABILITAR: TStringField;
    fdqryTB_FORMULARIO_HABILITADOFORM_ESCOLHER: TStringField;
    dsTB_FORMULARIO_HABILITADO: TDataSource;
    fdqryTB_USUARIOUSU_PERFIL: TIntegerField;
    fdqryLISTA_USUARIOUSU_PERFIL: TIntegerField;
    fdqryLISTA_USUARIOUPL_DESCRICAO: TStringField;
    fdqryLISTA_USU_PERMISSOESEMP_FANTASIA: TStringField;
    fdqryPESQUISA_USUARIO: TFDQuery;
    dsPESQUISA_USUARIO: TDataSource;
    fdqryPESQUISA_USUARIOUSU_ID: TIntegerField;
    fdqryPESQUISA_USUARIOUSU_NOME: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMUsuario: TDMUsuario;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.

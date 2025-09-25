unit UDMUsuPerfil;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMUsuarioPerfil = class(TDataModule)
    fdtrnsUsuPerfil: TFDTransaction;
    fdqryLISTA_USU_PERFIL: TFDQuery;
    dsLISTA_USU_PERFIL: TDataSource;
    dsTB_USU_PERFIL: TDataSource;
    fdqryTB_USU_PERFIL: TFDQuery;
    fdqryTB_USU_PERFILUPL_ID: TIntegerField;
    fdqryTB_USU_PERFILUPL_DESCRICAO: TStringField;
    fdqryLISTA_USU_PERFILUPL_ID: TIntegerField;
    fdqryLISTA_USU_PERFILUPL_DESCRICAO: TStringField;
    dsTB_USU_PERFIL_FORM: TDataSource;
    fdqryTB_USU_PERFIL_FORM: TFDQuery;
    fdqryTB_USU_PERFIL_FORMUPLF_USU_PERFIL: TIntegerField;
    fdqryTB_USU_PERFIL_FORMUPLF_FORMULARIO: TIntegerField;
    fdqryTB_USU_PERFIL_FORMUPLF_INCLUIR: TStringField;
    fdqryTB_USU_PERFIL_FORMUPLF_ALTERAR: TStringField;
    fdqryTB_USU_PERFIL_FORMUPLF_EXCLUIR: TStringField;
    fdqryTB_USU_PERFIL_FORMUPLF_CANCELAR: TStringField;
    fdqryTB_USU_PERFIL_FORMFORM_DESCRICAO: TStringField;
    fdqryTB_FORMULARIO_HABILITADO: TFDQuery;
    fdqryTB_FORMULARIO_HABILITADOFORM_ID: TIntegerField;
    fdqryTB_FORMULARIO_HABILITADOFORM_ACAO: TStringField;
    fdqryTB_FORMULARIO_HABILITADOFORM_DESCRICAO: TStringField;
    fdqryTB_FORMULARIO_HABILITADOFORM_HABILITAR: TStringField;
    fdqryTB_FORMULARIO_HABILITADOFORM_ESCOLHER: TStringField;
    dsTB_FORMULARIO_HABILITADO: TDataSource;
    fdqryLISTA_USU_PERFILPERFIL: TStringField;
    fdqryLISTA_USU_PERFILFORM_DESCRICAO: TStringField;
    fdqryLISTA_USU_PERFILUPLF_FORMULARIO: TIntegerField;
    fdqryLISTA_USU_PERFILUPLF_INCLUIR: TStringField;
    fdqryLISTA_USU_PERFILUPLF_ALTERAR: TStringField;
    fdqryLISTA_USU_PERFILUPLF_EXCLUIR: TStringField;
    fdqryLISTA_USU_PERFILUPLF_CANCELAR: TStringField;
    dsTB_USU_PERFIL_PESQUISA: TDataSource;
    fdqryTB_USU_PERFIL_PESQUISA: TFDQuery;
    IntegerField1: TIntegerField;
    StringField1: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMUsuarioPerfil: TDMUsuarioPerfil;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.


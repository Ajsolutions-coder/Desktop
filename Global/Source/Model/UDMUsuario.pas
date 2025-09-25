unit UDMUsuario;

interface

uses
  System.Classes,

  Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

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
    fdqryLISTA_USU_LOGIN: TFDQuery;
    dsLISTA_USU_LOGIN: TDataSource;
    fdqryLISTA_USU_LOGINUSUL_EMPRESA: TIntegerField;
    fdqryLISTA_USU_LOGINUSUL_ID: TIntegerField;
    fdqryLISTA_USU_LOGINUSUL_USUARIO: TIntegerField;
    fdqryLISTA_USU_LOGINUSUL_DT_LOGIN: TSQLTimeStampField;
    fdqryLISTA_USU_LOGINUSUL_DT_SAIDA: TSQLTimeStampField;
    fdqryLISTA_USU_LOGINUSUL_NOME_PC: TStringField;
    fdqryLISTA_USU_LOGINUSUL_SERIE_HD: TStringField;
    fdqryLISTA_USU_LOGINUSUL_IP: TStringField;
    fdqryLISTA_USU_LOGINUSUL_STATUS: TStringField;
    fdqryLISTA_USU_LOGINEMP_RAZAO_SOCIAL: TStringField;
    fdqryTB_USUARIOUSU_VER_CUSTO: TStringField;
    fdqryTB_USUARIOUSU_FINALIZAR_ORCAMENTO: TStringField;
    fdqryTB_USUARIOUSU_DEMO: TStringField;
    fdqryLISTA_USUARIOUSU_DEMO: TStringField;
    fdqryTB_USUARIOUSU_FILTRAR_ORCAMENTO: TStringField;
    fdqryTB_USUARIOUSU_FILTRAR_FINANCEIRO: TStringField;
    fdqryTB_USUARIOUSU_PROD_ACABADO: TStringField;
    fdqryTB_USUARIOUSU_MAT_PRIMA: TStringField;
    fdqryTB_USUARIOUSU_EMBALAGEM: TStringField;
    fdqryTB_USUARIOUSU_USO_CONSUMO: TStringField;
    fdqryTB_USUARIOUSU_BALANCA: TStringField;
    fdqryTB_USUARIOUSU_SERVICO: TStringField;
    fdqryTB_USUARIOUSU_PEDIDO_QUANTIDADE: TStringField;
    fdqryTB_USUARIOUSU_PEDIDO_VALOR_UNITARIO: TStringField;
    fdqryTB_USUARIOUSU_PEDIDO_COMISSAO: TStringField;
    fdqryTB_USUARIOUSU_PEDIDO_FORMA_PGTO: TStringField;
    fdqryTB_USUARIOUSU_PRIVILEGIO_ADMINISTRADOR: TStringField;
    fdqryTB_USUARIOUSU_CLIENTE_F6: TStringField;
    fdqryTB_USUARIOUSU_CLIENTE_STATUS: TStringField;
    fdqryTB_USUARIOUSU_SIMULAR_TABLET: TStringField;
    fdqryTB_USUARIOUSU_VENDEDOR: TIntegerField;
    fdqryTB_USUARIOUSU_VER_CUSTO_PRE_VENDA: TStringField;
    fdqryTB_USUARIOUSU_PEDIDO_ALTERAR_VEND: TStringField;
    fdqryTB_USUARIOUSU_SETOR_MOV: TIntegerField;
    fdqryTB_USUARIOUSU_PRE_VENDA_F6: TStringField;
    fdqryTB_USUARIOUSU_PRE_VENDA_CAN_ITEM: TStringField;
    fdqryTB_USUARIOUSU_PRE_VENDA_SEL_VARIAS: TStringField;
    fdqryTB_USUARIOUSU_STATUS: TStringField;
    fdqryLISTA_USUARIOUSU_STATUS: TStringField;
    fdqryTB_USUARIOUSU_IMPRESSORA: TIntegerField;
    fdqryTB_USUARIOUSU_EMAIL_HOST: TStringField;
    fdqryTB_USUARIOUSU_EMAIL_PORTA: TStringField;
    fdqryTB_USUARIOUSU_EMAIL_LOGIN: TStringField;
    fdqryTB_USUARIOUSU_EMAIL_NOME: TStringField;
    fdqryTB_USUARIOUSU_EMAIL_SENHA: TStringField;
    fdqryTB_USUARIOUSU_EMAIL_ASSUNTO: TStringField;
    fdqryTB_USUARIOUSU_EMAIL_SSL: TStringField;
    fdqryTB_USUARIOUSU_EMAIL_TSL: TStringField;
    fdqryTB_USUARIOUSU_EMAIL_CONFIRMA: TStringField;
    fdqryTB_USUARIOUSU_EMAIL_THREAD: TStringField;
    fdqryTB_USUARIOUSU_EMAIL_REPLAY: TStringField;
    fdqryTB_USUARIOUSU_EMAIL_REPLAY_NOME: TStringField;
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

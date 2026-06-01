unit UNCMManController;

interface

uses
  FireDAC.Comp.Client, UBaseManController, UBaseCadastroTypes, UClassGlobal, UParametro;

type
  TNCMManController = class(TBaseManController)
  private
    FQueryAnterior: TFDQuery;
    FAcaoAtual: TAcaoCadastro;
    procedure LiberarQueryAuditoria;
    procedure CriarQueryAuditoria(const ACodigo: string);
    procedure AbrirQuery(const AParametro: TParametro);
    procedure FecharQuery;
  public
    constructor Create;
    destructor Destroy; override;
    procedure IniciarManutencao(const AAcao: TAcaoCadastro; var AParametro: TParametro);
    procedure ConfirmarManutencao(const AAcao: TAcaoCadastro);
    procedure CancelarManutencao;
  end;

implementation

uses
  SysUtils, DB, UDMNcm, UDMBase, UClassAuditoria,
  UNCMValidator;

constructor TNCMManController.Create;
begin
  inherited Create;
end;

destructor TNCMManController.Destroy;
begin
  LiberarQueryAuditoria;
  inherited;
end;

procedure TNCMManController.LiberarQueryAuditoria;
begin
  if Assigned(FQueryAnterior) then
    FreeAndNil(FQueryAnterior);
end;

procedure TNCMManController.CriarQueryAuditoria(const ACodigo: string);
begin
  LiberarQueryAuditoria;
  FQueryAnterior := TFDQuery.Create(nil);
  FQueryAnterior.Connection := DMBase.fdconBase;
  FQueryAnterior.Transaction := DMNCM.fdtrnsNCM;
  FQueryAnterior.SQL.Text := DMNCM.fdqryTB_NCM.SQL.Text;
  FQueryAnterior.ParamByName('ncm_codigo').AsString := ACodigo;
  FQueryAnterior.Open;
end;

procedure TNCMManController.AbrirQuery(const AParametro: TParametro);
begin
  DMNCM.fdqryTB_NCM.Close;
  DMNCM.fdqryTB_NCM.ParamByName('ncm_codigo').AsString := AParametro.pString01;
  DMNCM.fdqryTB_NCM.Open;
end;

procedure TNCMManController.FecharQuery;
begin
  DMNCM.fdqryTB_NCM.Close;
end;

procedure TNCMManController.IniciarManutencao(const AAcao: TAcaoCadastro;
  var AParametro: TParametro);
begin
  IniciarTransacao(DMNCM.fdtrnsNCM);
  LiberarQueryAuditoria;
  FAcaoAtual := AAcao;

  case AAcao of
    acIncluir:
      begin
        AParametro.pString01 := EmptyStr;
        AbrirQuery(AParametro);
        DMNCM.fdqryTB_NCM.Insert;
        DMNCM.fdqryTB_NCMNCM_ALIQ_NAC.AsFloat := 0;
        DMNCM.fdqryTB_NCMNCM_ALIQ_IMP.AsFloat := 0;
      end;
    acAlterar:
      begin
        AbrirQuery(AParametro);
        CriarQueryAuditoria(AParametro.pString01);
        DMNCM.fdqryTB_NCM.Edit;
      end;
    acExcluir,
    acVisualizar:
      AbrirQuery(AParametro);
  end;
end;

procedure TNCMManController.ConfirmarManutencao(const AAcao: TAcaoCadastro);
var
  LId: string;
  LDesc: string;
begin
  LId   := DMNCM.fdqryTB_NCMNCM_CODIGO.AsString;
  LDesc := DMNCM.fdqryTB_NCMNCM_DESCRICAO.AsString;

  if AAcao in [acIncluir, acAlterar] then
  begin
    TNCMValidator.ValidarParaConfirmar(DMNCM.fdqryTB_NCM);
    if DMNCM.fdqryTB_NCM.State in [dsEdit, dsInsert] then
      DMNCM.fdqryTB_NCM.Post;
  end
  else if AAcao = acExcluir then
    DMNCM.fdqryTB_NCM.Delete;

  if AAcao <> acVisualizar then
    UClassAuditoria.AuditarQuery(
      'TB_NCM', 'NCM', LId, LDesc,
      AcaoCadastroToLegacy(AAcao), GetNow,
      FQueryAnterior, DMNCM.fdqryTB_NCM,
      DMNCM.fdtrnsNCM,
      TGlobal.GetInstance.UsuId);

  ConfirmarTransacao(DMNCM.fdtrnsNCM);
  FecharQuery;
  LiberarQueryAuditoria;
end;

procedure TNCMManController.CancelarManutencao;
begin
  if DMNCM.fdqryTB_NCM.State in [dsInsert, dsEdit] then
    DMNCM.fdqryTB_NCM.Cancel;
  CancelarTransacao(DMNCM.fdtrnsNCM);
  FecharQuery;
  LiberarQueryAuditoria;
end;

end.


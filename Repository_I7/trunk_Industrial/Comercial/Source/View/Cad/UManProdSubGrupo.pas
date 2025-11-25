unit UManProdSubGrupo;

interface

uses
  Winapi.Messages, Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,

  cxContainer, cxTextEdit, cxDBEdit,
  cxDBLookupComboBox, UntPesquisar,
  UManProdGrupo, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ExtCtrls, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue;

type
  TFrmManProdSubGrupo = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    dbedtPSGR_DESCRICAO: TcxDBTextEdit;
    dbedtPSGR_ID: TcxDBTextEdit;
    Label10: TLabel;
    dbcbbPSGR_GRUPO: TcxDBLookupComboBox;
    btnAlterarSubgrupo: TSpeedButton;
    btnIncluirSubGrupo: TSpeedButton;
    btnPesquisarSubGrupo: TSpeedButton;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnPesquisarSubGrupoClick(Sender: TObject);
    procedure btnIncluirSubGrupoClick(Sender: TObject);
    procedure btnAlterarSubgrupoClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManProdSubGrupo: TFrmManProdSubGrupo;

implementation

{$R *.dfm}

uses UClassGlobal, UDMProdSubGrupo, UDMProdGrupo, UClassProdSubGrupo;

{ TFrmManProdSubGrupo }

procedure TFrmManProdSubGrupo.btnAlterarSubgrupoClick(Sender: TObject);
var
  vAberturaGrupo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProdSubGrupo.fdqryTB_SUB_GRUPOPSGR_GRUPO.AsInteger > 0))then
      Exit;
    vAberturaGrupo.pInteger01 := DMProdSubGrupo.fdqryTB_SUB_GRUPOPSGR_GRUPO.AsInteger;
    try
      FrmManProdGrupo := TFrmManProdGrupo.Create(Self, 'A', vAberturaGrupo);
      FrmManProdGrupo.ShowModal;
    finally
      FrmManProdGrupo.Release;
    end;
    DMProdGrupo.fdqryLISTA_GRUPO.Refresh;
  finally
    dbcbbPSGR_GRUPO.SetFocus;
  end;
end;

procedure TFrmManProdSubGrupo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Sub Grupo de Produtos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassProdSubGrupo.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdGrupo.fdqryTB_GRUPO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdSubGrupo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os produtos de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Sub Grupo de Produtos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProdSubGrupo.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdSubGrupo.fdqryTB_SUB_GRUPO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdSubGrupo.btnIncluirSubGrupoClick(Sender: TObject);
var
  vAberturaGrupo: TParametro;
begin
  inherited;
  vAberturaGrupo.pInteger01 := 0;
  try
    FrmManProdGrupo := TFrmManProdGrupo.Create(Self, 'I', vAberturaGrupo);
    FrmManProdGrupo.ShowModal;
  finally
    FrmManProdGrupo.Release;
  end;
  // Refresh SubGrupo Incluído ficar Acessivel no Produto
  DMProdGrupo.fdqryLISTA_GRUPO.Refresh;
end;

procedure TFrmManProdSubGrupo.btnPesquisarSubGrupoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMProdSubGrupo.fdqryTB_SUB_GRUPOPSGR_GRUPO.AsInteger := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsInteger;
      dbcbbPSGR_GRUPO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManProdSubGrupo.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Prod_Grupo';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_PROD_SUB_GRUPO', 'psgr_empresa');

    UClassProdSubGrupo.IniciarCadastro(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtPSGR_DESCRICAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdSubGrupo.fdqryTB_SUB_GRUPO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TFrmManProdSubGrupo.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtPSGR_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPSGR_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'GRUPO DE PRODUTOS', dbcbbPSGR_GRUPO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPSGR_GRUPO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.

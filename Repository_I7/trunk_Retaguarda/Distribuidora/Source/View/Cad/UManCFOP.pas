unit UManCFOP;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls,

  cxContainer, JvCombobox,
  JvDBCombobox, cxTextEdit, cxDBEdit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, JvExStdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, JvDBControls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmManCFOP = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    dbedtCFOP_DESCRICAO: TcxDBTextEdit;
    dbedtCFOP_CODIGO: TcxDBTextEdit;
    Label21: TLabel;
    dbcbbCFOP_ENTRADA_SAIDA: TJvDBComboBox;
    lbl49: TLabel;
    btnIncluirTabelaPreco: TSpeedButton;
    btnAlterarTabelaPreco: TSpeedButton;
    lbl50: TLabel;
    dbedtCFOP_GRUPO: TJvDBComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtCFOP_GRUPOButtonClick(Sender: TObject);
    procedure dbedtCFOP_GRUPOExit(Sender: TObject);
    procedure btnIncluirTabelaPrecoClick(Sender: TObject);
    procedure btnAlterarTabelaPrecoClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosGrupoCfop();
  public
    { Public declarations }
  end;

var
  FrmManCFOP: TFrmManCFOP;

implementation

{$R *.dfm}

uses UDMCfop, UClassGlobal, UClassCFOP, UClassCFOPGrupo, UntPesquisar,
  UDMCfopGrupo, UManCfopGrupo;

{ TFrmManCFOP }

procedure TFrmManCFOP.btnAlterarTabelaPrecoClick(Sender: TObject);
var
  vAberturaGrupo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCFOP.fdqryTB_CFOPCFOP_GRUPO.AsInteger > 0))then
    Exit;
  vAberturaGrupo.pInteger01 := DMCFOP.fdqryTB_CFOPCFOP_GRUPO.AsInteger;
  try
    FrmManCfopGrupo := TFrmManCfopGrupo.Create(Self, 'A', vAberturaGrupo);
    FrmManCfopGrupo.ShowModal;
  finally
    FrmManCfopGrupo.Release;
    dbedtCFOP_GRUPO.SetFocus;
  end;
end;

procedure TFrmManCFOP.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no CFOP?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassCFOP.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCFOP.fdqryTB_CFOP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCFOP.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o CFOP?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCFOP.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCFOP.fdqryTB_CFOP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCFOP.btnIncluirTabelaPrecoClick(Sender: TObject);
var
  vAberturaTransportador: TParametro;
begin
  inherited;
  vAberturaTransportador.pInteger01 := 0;
  try
    FrmManCfopGrupo := TFrmManCfopGrupo.Create(Self, 'I', vAberturaTransportador);
    FrmManCfopGrupo.ShowModal;
  finally
    FrmManCfopGrupo.Release;
    dbedtCFOP_GRUPO.SetFocus;
  end;
end;

procedure TFrmManCFOP.CarregarDadosGrupoCfop;
var
  vCfopGrupo : TCFOPGrupo;
begin
  if not(DMCFOP.fdqryTB_CFOPCFOP_GRUPO.AsInteger > 0) then
    Exit;
  vCfopGrupo := UClassCFOPGrupo.RetornarDadosCFOPGrupo(DMCFOP.fdqryTB_CFOPCFOP_GRUPO.AsInteger);
  edtDescricaoGrupo.Text := vCfopGrupo.CfopgDescricao;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vCfopGrupo.CfopgId = 0) then
    begin
      DMCFOP.fdqryTB_CFOPCFOP_GRUPO.Clear;
      edtDescricaoGrupo.Clear;
      dbedtCFOP_GRUPO.SetFocus;
      raise Exception.Create('Grupo de CFOP informada não existe.');
    end;
  end;
end;

procedure TFrmManCFOP.dbedtCFOP_GRUPOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCFOPGrupo.RetornarQueryPesquisa(DMCFOP.fdqryTB_CFOPCFOP_ENTRADA_SAIDA.AsString), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de CFOP';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCFOP.fdqryTB_CFOPCFOP_GRUPO.AsInteger := DMCfopGrupo.fdqryPESQUISA_CFOP_GRUPOCFOPG_ID.AsInteger;
        CarregarDadosGrupoCfop;
        dbedtCFOP_GRUPO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassCFOPGrupo.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCFOP.dbedtCFOP_GRUPOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupoCfop;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCFOP.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCFOP.IniciarCadastro(Acao, ParametroAbertura);
    CarregarDadosGrupoCfop;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtCFOP_CODIGO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCFOP.fdqryTB_CFOP), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManCFOP.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO', dbedtCFOP_CODIGO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCFOP_CODIGO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO', dbcbbCFOP_ENTRADA_SAIDA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbCFOP_ENTRADA_SAIDA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtCFOP_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCFOP_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.

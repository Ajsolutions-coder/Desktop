unit UManClienteGrupo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxDBEdit, UClassGlobal, dxSkinsCore,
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
  dxSkinXmas2008Blue, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls,
  UClassTabelaPreco, UntPesquisar, UDMTabelaPreco, JvBaseEdits,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid,
  UManClienteGrupoLimite;

type
  TfrmManClienteGrupo = class(TFrmManPadrao)
    Label1: TLabel;
    dbedtCLIG_ID: TcxDBTextEdit;
    Label2: TLabel;
    dbedtCLIG_DESCRICAO: TcxDBTextEdit;
    lbl59: TLabel;
    btnIncluirTabelaPreco: TSpeedButton;
    btnAlterarTabelaPreco: TSpeedButton;
    dbedtCLIG_TABELA_PRECO: TJvDBComboEdit;
    edtDescricaoTabelaPreco: TcxTextEdit;
    grpCredito: TGroupBox;
    cxgrdLimiteCredito: TcxGrid;
    cxgrdbtblvwLimiteCredito: TcxGridDBTableView;
    cxGridLevel8: TcxGridLevel;
    Panel6: TPanel;
    btnincluirLimite: TBitBtn;
    btnAlterarLimite: TBitBtn;
    btnExcluirLimite: TBitBtn;
    btnVisualizarLimite: TBitBtn;
    cxgrdbtblvwLimiteCreditoCLGL_EMPRESA: TcxGridDBColumn;
    cxgrdbtblvwLimiteCreditoCLGL_LIMITE_CREDITO: TcxGridDBColumn;
    cxgrdbtblvwLimiteCreditoEMP_FANTASIA: TcxGridDBColumn;
    cxgrdbtblvwLimiteCreditoLIMITE_DISPONIVEL: TcxGridDBColumn;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtCLIG_TABELA_PRECOButtonClick(Sender: TObject);
    procedure dbedtCLIG_TABELA_PRECOExit(Sender: TObject);
    procedure dbedtCLIG_TABELA_PRECOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtCLIG_LIMITE_CREDITOExit(Sender: TObject);
    procedure btnVisualizarLimiteClick(Sender: TObject);
    procedure btnincluirLimiteClick(Sender: TObject);
    procedure btnAlterarLimiteClick(Sender: TObject);
    procedure btnExcluirLimiteClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosTabelaPreco();
    procedure AbrirManutencaoLimite(Acao: string);

    var
      vLimiteCredito: Currency;

  public
    { Public declarations }
  end;

var
  frmManClienteGrupo: TfrmManClienteGrupo;

implementation

{$R *.dfm}

uses UClassClienteGrupo, UDMClienteGrupo;

{ TfrmManClienteGrupo }


procedure TfrmManClienteGrupo.AbrirManutencaoLimite(Acao: string);
var
  vParametro: TParametro;
begin
  if (DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO_LIMITE.RecordCount = 0) and (Acao <> 'I') then
    Exit;
  try
    vParametro.pInteger01 := DMClienteGrupo.fdqryTB_CLIENTE_GRUPOCLIG_ID.AsInteger;
    vParametro.pInteger02 := DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO_LIMITECLGL_EMPRESA.AsInteger;
    FrmManClienteGrupoLimite := TFrmManClienteGrupoLimite.Create(Self, Acao, vParametro);
    FrmManClienteGrupoLimite.ShowModal;
  finally
    FrmManClienteGrupoLimite.Release;
  end;
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO_LIMITE.Refresh;
end;

procedure TfrmManClienteGrupo.btnAlterarLimiteClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoLimite('A');
end;

procedure TfrmManClienteGrupo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Grupo do Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassClienteGrupo.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMClienteGrupo.fdqryTB_CLIENTE_GRUPO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteGrupo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Grupo de Clientes?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassClienteGrupo.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMClienteGrupo.fdqryTB_CLIENTE_GRUPO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteGrupo.btnExcluirLimiteClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoLimite('E');
end;

procedure TfrmManClienteGrupo.btnincluirLimiteClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoLimite('I');
end;

procedure TfrmManClienteGrupo.btnVisualizarLimiteClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoLimite('V');
end;

procedure TfrmManClienteGrupo.CarregarDadosTabelaPreco;
var
  vTabelaPreco : TTabelaPreco;
begin
  edtDescricaoTabelaPreco.Clear;
  if (dbedtCLIG_TABELA_PRECO.Text = EmptyStr) then
    Exit;
  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMClienteGrupo.fdqryTB_CLIENTE_GRUPOCLIG_TABELA_PRECO.AsInteger);
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTabelaPreco.TbpId = 0) then
    begin
      DMClienteGrupo.fdqryTB_CLIENTE_GRUPOCLIG_TABELA_PRECO.Clear;
      dbedtCLIG_TABELA_PRECO.SetFocus;
      raise Exception.Create('Tabela de Preço informada não existe.');
    end;
    if (vTabelaPreco.TbpStatus = 'I') then
    begin
      DMClienteGrupo.fdqryTB_CLIENTE_GRUPOCLIG_TABELA_PRECO.Clear;
      dbedtCLIG_TABELA_PRECO.SetFocus;
      raise Exception.Create('Tabela de Preço INATIVA não pode ser informada.');
    end;
  end;
  edtDescricaoTabelaPreco.Text := vTabelaPreco.TbpDescricao
end;

procedure TfrmManClienteGrupo.dbedtCLIG_LIMITE_CREDITOExit(Sender: TObject);
begin
  inherited;
  if (Acao = 'A') then
  begin
    DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.Refresh;
    DMClienteGrupo.fdqryTB_CLIENTE_GRUPO.Edit;
  end;
end;

procedure TfrmManClienteGrupo.dbedtCLIG_TABELA_PRECOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPreco.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tabela de Preço';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMClienteGrupo.fdqryTB_CLIENTE_GRUPOCLIG_TABELA_PRECO.AsInteger := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsInteger;
        CarregarDadosTabelaPreco;
        dbedtCLIG_TABELA_PRECO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassTabelaPreco.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteGrupo.dbedtCLIG_TABELA_PRECOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTabelaPreco;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMClienteGrupo.fdqryTB_CLIENTE_GRUPO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteGrupo.dbedtCLIG_TABELA_PRECOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCLIG_TABELA_PRECO.text = EmptyStr) then
    dbedtCLIG_TABELA_PRECOButtonClick(self);
end;

procedure TfrmManClienteGrupo.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F2) and (btnincluirLimite.Enabled) then
    btnincluirLimite.Click
  else
  if (Key = VK_F3) and (btnAlterarLimite.Enabled)then
    btnAlterarLimite.Click
  else
  if (Key = VK_F4) and (btnVisualizarLimite.Enabled) then
    btnVisualizarLimite.Click
  else
  if (Key = VK_F10) and (btnExcluirLimite.Enabled) then
    btnExcluirLimite.Click;
end;

procedure TfrmManClienteGrupo.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Cliente_Grupo';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_CLIENTE_GRUPO', 'clig_empresa');

    UClassClienteGrupo.IniciarCadastro(Acao, ParametroAbertura);
    vLimiteCredito := DMClienteGrupo.fdqryTB_CLIENTE_GRUPOCLIG_LIMITE_CREDITO.AsCurrency;
    CarregarDadosTabelaPreco;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtCLIG_DESCRICAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMClienteGrupo.fdqryTB_CLIENTE_GRUPO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TfrmManClienteGrupo.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtCLIG_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCLIG_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.

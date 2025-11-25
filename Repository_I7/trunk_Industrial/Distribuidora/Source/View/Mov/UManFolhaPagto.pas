unit UManFolhaPagto;

interface

uses
  FireDAC.Comp.Client, Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvDBControls, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit,
  cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxImageComboBox,
  cxCheckBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxCurrencyEdit, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter;

type
  TFrmManFolhaPagto = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    grpCompetencia: TGroupBox;
    lbl12: TLabel;
    dbcbbFLP_MES: TJvDBComboBox;
    grpCabecalho: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    dbcbbFLP_STATUS: TJvDBComboBox;
    dbedtFLP_ID: TcxDBTextEdit;
    dbedtFLP_DT_EMISSAO: TJvDBDateEdit;
    dbedtFLP_ANO: TcxDBTextEdit;
    Label6: TLabel;
    edtNomeColaborador: TcxTextEdit;
    Label7: TLabel;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    dbedtFLP_COLABORADOR: TJvDBComboEdit;
    Label8: TLabel;
    Label9: TLabel;
    dbedtFLP_DT_PAGAMENTO: TJvDBDateEdit;
    GroupBox1: TGroupBox;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdCadastroDBTableView1FLP_COL_OCORRENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_FATOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_OCORRENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VENCIMENTOS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DESCONTOS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_TIPO: TcxGridDBColumn;
    pnlControlesItens: TPanel;
    btnIncluirItem: TBitBtn;
    lbl6: TLabel;
    dbedtFLP_VALOR_TOTAL: TcxDBCurrencyEdit;
    Label1: TLabel;
    dbedtFLP_SALARIO_BASE: TcxDBCurrencyEdit;
    btnLimpar: TBitBtn;
    cxgrdCadastroDBTableView1COC_STATUS: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtFLP_COLABORADORExit(Sender: TObject);
    procedure dbedtFLP_COLABORADORButtonClick(Sender: TObject);
    procedure dbedtFLP_COLABORADORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure dbedtFLP_COLABORADOREnter(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure AjustarControleTela(pSituacao: string = '');
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosColaborador();
  public
    { Public declarations }
  end;

var
  FrmManFolhaPagto: TFrmManFolhaPagto;
  vAlteraColaborador: integer;

implementation

{$R *.dfm}

uses UDMFolhaPagamento, UClassFolhaPagamento, UClassGlobal, UClassColaborador,
  UntPesquisar, UDMColaborador, UManColaborador, UDMBase;

procedure TFrmManFolhaPagto.AjustarControleTela(pSituacao: string = '');
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  dbedtFLP_COLABORADOR.Enabled := not(DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.RecordCount > 0);
  dbcbbFLP_MES.Enabled         := not(DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.RecordCount > 0);
  dbedtFLP_ANO.Enabled         := not(DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.RecordCount > 0);

  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosColaborador;
    if ((Acao = 'I') or (Acao = 'A')) and (dbedtFLP_COLABORADOR.Enabled) then
      dbedtFLP_COLABORADOR.SetFocus;
  end;
end;

procedure TFrmManFolhaPagto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Folha de Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassFolhaPagamento.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFolhaPagto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Ocorrência?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassFolhaPagamento.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFolhaPagto.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    if (DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.RecordCount > 0) then
      if (MessageDlg('As ocorrências existentes serão excluídas. Deseja prosseguir?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        Exit;
    // importar as ocorrencias de copetência para a folha de pagamento
    UClassFolhaPagamento.CarregarOcorrencias;
    AjustarControleTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFolhaPagto.btnLimparClick(Sender: TObject);
begin
  inherited;
  try
    if not(DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.RecordCount > 0) then
      raise Exception.Create('Não existem ocorrências a serem excluídas');

    if (MessageDlg('Tem certeza que deseja excluir as Ocorrências?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      UClassFolhaPagamento.AtualizarStatusOcorrencia('A');
      UClassFolhaPagamento.ExcluirOcorrenciaFolhaPagto(DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_ID.AsInteger, TFDTransaction(DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Transaction));
      DMFolhaPagamento.fdqryLISTA_FOLHA_PAG_OCORRENCIA.Refresh;
      AjustarControleTela();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFolhaPagto.CarregarDadosColaborador;
var
  vColaborador : TColaborador;
begin
  if not(DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_COLABORADOR.AsInteger > 0) then
    Exit;
  vColaborador := UClassColaborador.RetornarDadosColaborador(DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_COLABORADOR.AsInteger);
  edtNomeColaborador.Text := vColaborador.ColNome;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vColaborador.ColId = 0) then
    begin
      DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_COLABORADOR.Clear;
      edtNomeColaborador.Clear;
      if (dbedtFLP_COLABORADOR.Enabled) then
        dbedtFLP_COLABORADOR.SetFocus;
      raise Exception.Create('Colaborador informado não existe.');
    end;
    if (vColaborador.ColStatus = 'I') then
    begin
      DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_COLABORADOR.Clear;
      edtNomeColaborador.Clear;
      if (dbedtFLP_COLABORADOR.Enabled) then
        dbedtFLP_COLABORADOR.SetFocus;
      raise Exception.Create('Colaborador INATIVO não pode ser informado.');
    end;
    if not(DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_SALARIO_BASE.AsCurrency > 0) then
      DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_SALARIO_BASE.AsCurrency := vColaborador.ColSalarioValor;
  end;
end;

procedure TFrmManFolhaPagto.dbedtFLP_COLABORADORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassColaborador.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Colaborador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_COLABORADOR.AsString := DMColaborador.fdqryPESQUISA_COLABORADORCOL_ID.AsString;
        CarregarDadosColaborador;
      end;
      dbedtFLP_COLABORADOR.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassColaborador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFolhaPagto.dbedtFLP_COLABORADOREnter(Sender: TObject);
begin
  inherited;
  vAlteraColaborador := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_COLABORADOR.AsInteger;
end;

procedure TFrmManFolhaPagto.dbedtFLP_COLABORADORExit(Sender: TObject);
begin
  inherited;
  if not(DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO.Active) then
    exit;
  try
    // se alterou colaborador zera Salário Base
    if (vAlteraColaborador <> DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_COLABORADOR.AsInteger) then
      DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_SALARIO_BASE.Clear;
    CarregarDadosColaborador;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManFolhaPagto.dbedtFLP_COLABORADORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtFLP_COLABORADOR.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtFLP_COLABORADORButtonClick(Sender);
end;

procedure TFrmManFolhaPagto.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = vk_F2) and (btnIncluirItem.Enabled)  then
    btnIncluirItem.Click
  else
  if (key = vk_F7) and (btnLimpar.Enabled)  then
    btnLimpar.Click;
end;

procedure TFrmManFolhaPagto.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassFolhaPagamento.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFolhaPagto.SpeedButton3Click(Sender: TObject);
var
  vAberturaColaborador: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_COLABORADOR.AsInteger > 0))then
    Exit;
  vAberturaColaborador.pInteger01 := DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_COLABORADOR.AsInteger;
  try
    FrmManColaborador := TFrmManColaborador.Create(Self, 'A', vAberturaColaborador);
    FrmManColaborador.ShowModal;
  finally
    FrmManColaborador.Release;
  end;
end;

procedure TFrmManFolhaPagto.SpeedButton4Click(Sender: TObject);
var
  vAberturaColaborador: TParametro;
begin
  inherited;
  vAberturaColaborador.pInteger01 := 0;
  try
    FrmManColaborador := TFrmManColaborador.Create(Self, 'I', vAberturaColaborador);
    FrmManColaborador.ShowModal;
  finally
    FrmManColaborador.Release;
  end;

end;

function TFrmManFolhaPagto.ValidarCampos(var mensagem: string): Boolean;
begin
  // Validar FATOR
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'COLABORADOR', DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_COLABORADOR.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFLP_COLABORADOR.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'MÊS DE COMPETÊNCA', DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_MES.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbFLP_MES.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ANO DE COMPETÊNCA', DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_MES.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFLP_ANO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := TRue;
end;

end.

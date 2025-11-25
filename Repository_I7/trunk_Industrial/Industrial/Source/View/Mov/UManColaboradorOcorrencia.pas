unit UManColaboradorOcorrencia;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxTextEdit, cxDBEdit, cxMemo,
  JvBaseEdits, cxCheckBox;

type
  TfrmManColaboradorOcorrencia = class(TFrmManPadrao)
    lbl1: TLabel;
    dbedtCOC_ID: TcxDBTextEdit;
    lbl2: TLabel;
    dbcbbCOC_STATUS: TJvDBComboBox;
    dbedtCOC_VALOR: TJvDBCalcEdit;
    lbl4: TLabel;
    dbedtCOC_OCORRENCIA: TJvDBComboEdit;
    lbl41: TLabel;
    lbl48: TLabel;
    dbcbbCOC_TIPO: TJvDBComboBox;
    lbl6: TLabel;
    dbedtCOC_COLABORADOR: TJvDBComboEdit;
    lbl7: TLabel;
    lbl8: TLabel;
    edtNomeColaborador: TcxTextEdit;
    btnAlterarColaborador: TSpeedButton;
    btnIncluirColaborador: TSpeedButton;
    btnAlterarOcorrencia: TSpeedButton;
    btnIncluirOcorrencia: TSpeedButton;
    Label1: TLabel;
    dbcbbCOC_FATOR: TJvDBComboBox;
    pnlBotton: TPanel;
    grpObservacao: TGroupBox;
    dbmmoCOC_OBSERVACAO: TcxDBMemo;
    dbedtCOC_DESCRICAO: TcxDBTextEdit;
    Panel1: TPanel;
    grpMeses: TGroupBox;
    Panel2: TPanel;
    Panel3: TPanel;
    pnlTodos: TPanel;
    chkMarcarTodos: TcxCheckBox;
    grpRepetir: TGroupBox;
    dbcbbCOC_REPETIR_ANUAL: TJvDBComboBox;
    dbchkCOC_JANEIRO: TcxDBCheckBox;
    dbchkCOC_FEVEREIRO: TcxDBCheckBox;
    dbchkCOC_MARCO: TcxDBCheckBox;
    dbchkCOC_MAIO: TcxDBCheckBox;
    dbchkCOC_ABRIL: TcxDBCheckBox;
    dbchkCOC_JUNHO: TcxDBCheckBox;
    dbchkCOC_JULHO: TcxDBCheckBox;
    dbchkCOC_AGOSTO: TcxDBCheckBox;
    dbchkCOC_SETEMBRO: TcxDBCheckBox;
    dbchkCOC_OUTUBRO: TcxDBCheckBox;
    dbchkCOC_NOVEMBRO: TcxDBCheckBox;
    dbchkCOC_DEZEMBRO: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtCOC_COLABORADORButtonClick(Sender: TObject);
    procedure dbedtCOC_COLABORADORExit(Sender: TObject);
    procedure dbedtCOC_COLABORADORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtCOC_OCORRENCIAEnter(Sender: TObject);
    procedure dbedtCOC_OCORRENCIAExit(Sender: TObject);
    procedure dbedtCOC_OCORRENCIAButtonClick(Sender: TObject);
    procedure dbedtCOC_OCORRENCIAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxCheckBox1PropertiesChange(Sender: TObject);
    procedure chkMarcarTodosPropertiesEditValueChanged(Sender: TObject);
    procedure dbcbbCOC_REPETIR_ANUALExit(Sender: TObject);
    procedure btnIncluirColaboradorClick(Sender: TObject);
    procedure btnAlterarColaboradorClick(Sender: TObject);
    procedure btnIncluirOcorrenciaClick(Sender: TObject);
    procedure btnAlterarOcorrenciaClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosColaborador();
    procedure CarregarDadosOcorrencia();

  public
    { Public declarations }
  end;

var
  frmManColaboradorOcorrencia: TfrmManColaboradorOcorrencia;
  vOcorrencia: integer;

implementation

{$R *.dfm}

uses UClassGlobal, UntPesquisar, UClassColaborador,
  UDMColaborador, UClassUsuario, UClassColaboradorOcorrencia,
  UDMColaboradorOcorrencia, UClassOcorrencia, UDMOcorrencia, UManColaborador,
  UManOcorrencia;

procedure TfrmManColaboradorOcorrencia.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  // Dados Principais
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));
  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosColaborador;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if (Acao = 'I') or (Acao = 'A') then
      dbedtCOC_COLABORADOR.SetFocus
  end;
end;

procedure TfrmManColaboradorOcorrencia.btnAlterarColaboradorClick(
  Sender: TObject);
var
  vAberturaColaborador: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_COLABORADOR.AsInteger > 0))then
    Exit;
  vAberturaColaborador.pInteger01 := DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_COLABORADOR.AsInteger;
  try
    FrmManColaborador := TFrmManColaborador.Create(Self, 'A', vAberturaColaborador);
    FrmManColaborador.ShowModal;
  finally
    FrmManColaborador.Release;
  end;
end;

procedure TfrmManColaboradorOcorrencia.btnAlterarOcorrenciaClick(
  Sender: TObject);
var
  vAberturaOcorrencia: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_OCORRENCIA.AsInteger > 0))then
    Exit;
  vAberturaOcorrencia.pInteger01 := DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_OCORRENCIA.AsInteger;
  try
    FrmManOcorrencia := TFrmManOcorrencia.Create(Self, 'A', vAberturaOcorrencia);
    FrmManOcorrencia.ShowModal;
  finally
    FrmManOcorrencia.Release;
  end;
end;

procedure TfrmManColaboradorOcorrencia.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Ocorrência?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassColaboradorOcorrencia.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMColaboradorOcorrencia.fdqryTB_COL_OCOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManColaboradorOcorrencia.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'C')and (MessageDlg('Deseja cancelar a Ocorrência?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if (((Acao = 'I') or (Acao = 'A')) and (MessageDlg('Tem certeza que deseja gravar a Ocorrência?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassColaboradorOcorrencia.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMColaboradorOcorrencia.fdqryTB_COL_OCOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManColaboradorOcorrencia.btnIncluirColaboradorClick(
  Sender: TObject);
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

procedure TfrmManColaboradorOcorrencia.btnIncluirOcorrenciaClick(
  Sender: TObject);
var
  vAberturaOcorrencia: TParametro;
begin
  inherited;
  vAberturaOcorrencia.pInteger01 := 0;
  try
    FrmManOcorrencia := TFrmManOcorrencia.Create(Self, 'I', vAberturaOcorrencia);
    FrmManOcorrencia.ShowModal;
  finally
    FrmManOcorrencia.Release;
  end;
end;

procedure TfrmManColaboradorOcorrencia.CarregarDadosColaborador;
var
  vColaborador : TColaborador;
begin
  if not(DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_COLABORADOR.AsInteger > 0) then
    Exit;
  vColaborador := UClassColaborador.RetornarDadosColaborador(DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_COLABORADOR.AsInteger);
  edtNomeColaborador.Text := vColaborador.ColNome;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vColaborador.ColId = 0) then
    begin
      DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_COLABORADOR.Clear;
      edtNomeColaborador.Clear;
      dbedtCOC_COLABORADOR.SetFocus;
      raise Exception.Create('Colaborador informado não existe.');
    end;
    if (vColaborador.ColStatus = 'I') then
    begin
      DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_COLABORADOR.Clear;
      edtNomeColaborador.Clear;
      dbedtCOC_COLABORADOR.SetFocus;
      raise Exception.Create('Colaborador INATIVO não pode ser informado.');
    end;
  end;
end;


procedure TfrmManColaboradorOcorrencia.CarregarDadosOcorrencia;
var
  vOcorrencia : TOcorrencia;
begin
  if not(DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_OCORRENCIA.AsInteger > 0) then
  begin
    DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_DESCRICAO.Clear;
    Exit;
  end;
  vOcorrencia := UClassOcorrencia.RetornarDadosOcorrencia(DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_OCORRENCIA.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vOcorrencia.OcoId = 0) then
      begin
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_OCORRENCIA.Clear;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_DESCRICAO.Clear;
        dbedtCOC_OCORRENCIA.SetFocus;
        raise Exception.Create('Ocorrência informado não existe.');
      end;
      if (vOcorrencia.OcoStatus = 'I') then
      begin
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_COLABORADOR.Clear;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_OCORRENCIA.Clear;
        dbedtCOC_OCORRENCIA.SetFocus;
        raise Exception.Create('Ocorrência INATIVO não pode ser informado.');
      end;
      if (DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_DESCRICAO.AsString = EmptyStr) then
      begin
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_DESCRICAO.AsString := vOcorrencia.OcoDescricao;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_TIPO.AsString := vOcorrencia.OcoTipo;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_FATOR.AsString := vOcorrencia.OcoFator;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_REPETIR_ANUAL.AsString := vOcorrencia.OcoRepetirAnual;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_JANEIRO.AsString := vOcorrencia.OcoJaneiro;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_FEVEREIRO.AsString := vOcorrencia.OcoFevereiro;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_MARCO.AsString := vOcorrencia.OcoMarco;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_ABRIL.AsString := vOcorrencia.OcoAbril;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_MAIO.AsString := vOcorrencia.OcoMaio;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_JUNHO.AsString := vOcorrencia.OcoJunho;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_JULHO.AsString := vOcorrencia.OcoJulho;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_AGOSTO.AsString := vOcorrencia.OcoAgosto;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_SETEMBRO.AsString := vOcorrencia.OcoSetembro;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_OUTUBRO.AsString := vOcorrencia.OcoOutubro;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_NOVEMBRO.AsString := vOcorrencia.OcoNovembro;
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_DEZEMBRO.AsString := vOcorrencia.OcoDezembro;
      end;
    end;
  finally
    FreeAndNil(vOcorrencia);
  end;
end;

procedure TfrmManColaboradorOcorrencia.chkMarcarTodosPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  //
end;

procedure TfrmManColaboradorOcorrencia.cxCheckBox1PropertiesChange(
  Sender: TObject);
begin
  inherited;
  UClassColaboradorOcorrencia.MarcarMesesOcorrencias(Tglobal.GetInstance.iif(chkMarcarTodos.Checked, 'S', 'N'));
end;

procedure TfrmManColaboradorOcorrencia.dbcbbCOC_REPETIR_ANUALExit(
  Sender: TObject);
begin
  inherited;
  DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_STATUS.AsString := TGlobal.GetInstance.iif(DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_REPETIR_ANUAL.AsString = 'S', 'F', 'A');
end;

procedure TfrmManColaboradorOcorrencia.dbedtCOC_COLABORADORButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassColaborador.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Colaborador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_COLABORADOR.AsString := DMColaborador.fdqryPESQUISA_COLABORADORCOL_ID.AsString;
        CarregarDadosColaborador;
      end;
      dbedtCOC_COLABORADOR.SetFocus;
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

procedure TfrmManColaboradorOcorrencia.dbedtCOC_COLABORADORExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosColaborador;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManColaboradorOcorrencia.dbedtCOC_COLABORADORKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtCOC_COLABORADOR.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtCOC_COLABORADORButtonClick(Sender);
end;

procedure TfrmManColaboradorOcorrencia.dbedtCOC_OCORRENCIAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassOcorrencia.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Ocorrência';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_OCORRENCIA.AsString := DMOcorrencia.fdqryPESQUISAR_OCORRENCIAOCO_ID.AsString;
        CarregarDadosOcorrencia;
      end;
      dbedtCOC_OCORRENCIA.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassOcorrencia.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManColaboradorOcorrencia.dbedtCOC_OCORRENCIAEnter(
  Sender: TObject);
begin
  inherited;
  vOcorrencia := DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_OCORRENCIA.AsInteger;
end;

procedure TfrmManColaboradorOcorrencia.dbedtCOC_OCORRENCIAExit(Sender: TObject);
begin
  inherited;
  try
    if (vOcorrencia <> DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_OCORRENCIA.AsInteger) then
      DMColaboradorOcorrencia.fdqryTB_COL_OCORCOC_DESCRICAO.Clear;
    CarregarDadosOcorrencia;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManColaboradorOcorrencia.dbedtCOC_OCORRENCIAKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtCOC_OCORRENCIA.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtCOC_OCORRENCIAButtonClick(Sender);
end;

procedure TfrmManColaboradorOcorrencia.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassColaboradorOcorrencia.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMColaboradorOcorrencia.fdqryLISTA_COL_OCORCOC_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMColaboradorOcorrencia.fdqryTB_COL_OCOR), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManColaboradorOcorrencia.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'COLABORADOR', dbedtCOC_COLABORADOR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCOC_COLABORADOR.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'OCORRÊNCIA', dbedtCOC_OCORRENCIA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCOC_OCORRENCIA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtCOC_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCOC_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VALOR ', dbedtCOC_VALOR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCOC_VALOR.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.

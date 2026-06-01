unit UManViagens;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  JvToolEdit, JvDBControls, cxTextEdit, Vcl.Mask, JvExMask, JvExStdCtrls,
  JvCombobox, JvDBCombobox, cxDBEdit, cxSpinEdit, cxTimeEdit, cxLabel,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxImageComboBox;

type
  TfrmManViagens = class(TFrmManPadrao)
    grpDados: TGroupBox;
    lbl1: TLabel;
    lbl17: TLabel;
    lbl2: TLabel;
    dbedtVGN_ID: TcxDBTextEdit;
    dbcbbVGN_STATUS: TJvDBComboBox;
    dbedtVGN_DT_LANCAMENTO: TcxDBTextEdit;
    dbcbbVGN_DESTINO: TcxDBLookupComboBox;
    lbl9: TLabel;
    lblUF: TcxLabel;
    lbl10: TLabel;
    lbl19: TLabel;
    dbedtVGN_DT_SAIDA: TJvDBDateEdit;
    dbedtVGN_HORA_SAIDA: TcxDBTimeEdit;
    Label20: TLabel;
    lbl12: TLabel;
    dbedtVGN_ENFERMEIRO: TJvDBComboEdit;
    edtNomeEnfermeiro: TcxTextEdit;
    Label1: TLabel;
    dbedtVGN_MOTORISTA: TJvDBComboEdit;
    edtNomeMotorista: TcxTextEdit;
    Label2: TLabel;
    dbedtVGN_VEICULO: TJvDBComboEdit;
    edtDescricaoVeiculo: TcxTextEdit;
    edtPlaca: TcxTextEdit;
    Label3: TLabel;
    lblUsuario: TLabel;
    edtNomeUsuario: TcxTextEdit;
    cxgrdTFD: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnExcluirItem: TBitBtn;
    cxgrdbclmnItensTFD_DT_CONSULTA: TcxGridDBColumn;
    cxgrdbclmnItensTFD_HORA_CONSULTA: TcxGridDBColumn;
    cxgrdbclmnItensPAC_NOME: TcxGridDBColumn;
    cxgrdbclmnItensACO_NOME: TcxGridDBColumn;
    cxgrdbclmnItensVGNT_TFD: TcxGridDBColumn;
    cxgrdbclmnItensTFD_TIPO_GUIA: TcxGridDBColumn;
    btnIncluirEnfermeiro: TSpeedButton;
    btnAlterarEnfermeiro: TSpeedButton;
    btnIncluirMotorista: TSpeedButton;
    btnAlterarMotorista: TSpeedButton;
    btnIncluirVeiculo: TSpeedButton;
    btnAlterarVeiculo: TSpeedButton;
    btnSelecionar: TBitBtn;
    btnAlterar: TBitBtn;
    cxdbtmdtVGN_HORA_CHEGADA: TcxDBTimeEdit;
    lbl3: TLabel;
    dbcbbVGN_TIPO_VIAGEM: TJvDBComboBox;
    lbl4: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnIncluirEnfermeiroClick(Sender: TObject);
    procedure btnIncluirVeiculoClick(Sender: TObject);
    procedure btnIncluirMotoristaClick(Sender: TObject);
    procedure btnAlterarEnfermeiroClick(Sender: TObject);
    procedure btnAlterarVeiculoClick(Sender: TObject);
    procedure btnAlterarMotoristaClick(Sender: TObject);
    procedure dbedtVGN_ENFERMEIROExit(Sender: TObject);
    procedure dbedtVGN_MOTORISTAExit(Sender: TObject);
    procedure dbedtVGN_VEICULOExit(Sender: TObject);
    procedure dbedtVGN_ENFERMEIROButtonClick(Sender: TObject);
    procedure dbedtVGN_MOTORISTAButtonClick(Sender: TObject);
    procedure dbedtVGN_VEICULOButtonClick(Sender: TObject);
    procedure dbedtVGN_ENFERMEIROKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtVGN_VEICULOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtVGN_MOTORISTAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lblUFExit(Sender: TObject);
    procedure btnSelecionarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure dbcbbVGN_DESTINOExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbcbbVGN_TIPO_VIAGEMChange(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela();
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosUsuario;
    procedure CarregarDadosEnfermeiro;
    procedure CarregarDadosMotorista;
    procedure CarregarDadosVeiculo;
    procedure CarregarDadosCidade;
    procedure AbrirManutencaoTFD();
    procedure HabilitaCamposViagem();
  public
    { Public declarations }
  end;

var
  frmManViagens: TfrmManViagens;

implementation

uses
  UDMViagens, UDMBase, UClassGlobal, UFtrViagens, UClassViagens, UClassUsuario, UDMEnfermeiro, UManEnfermeiro, UClassEnfermeiro, UDMVeiculo, UManVeiculo, UClassVeiculo, UDMMotorista, UManMotorista, UClassMotorista, UntPesquisar, UClassCidade, UManViagensSelecionarTFD, UManTFD;

{$R *.dfm}

procedure TfrmManViagens.AbrirManutencaoTFD;
var
  vAberturaTFD: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMViagens.fdqryLISTA_VIAGENS_ITEMVGNT_TFD.AsInteger > 0))then
    Exit;
  vAberturaTFD.pInteger01 := DMViagens.fdqryLISTA_VIAGENS_ITEMVGNT_TFD.AsInteger;
  try
    frmManTFD := TfrmManTFD.Create(Self, 'G', vAberturaTFD);
    frmManTFD.ShowModal;
  finally
    frmManTFD.Release;
    cxgrdTFD.SetFocus;
    // Abrir Query dos ítens
    UClassViagens.AbrirQueryItens(DMViagens.fdqryTB_VIAGENSVGN_ID.AsInteger);
  end;
end;

procedure TfrmManViagens.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');

  if (Acao = 'F') then
    DMViagens.fdqryTB_VIAGENSVGN_STATUS.AsString := 'F';

  if (TGlobal.GetInstance.UsuAdministrador = 'S') then
    dbcbbVGN_STATUS.Enabled := True
  else
    dbcbbVGN_STATUS.Enabled := False;

  CarregarDadosUsuario;
  CarregarDadosEnfermeiro;
  CarregarDadosMotorista;
  CarregarDadosVeiculo;
  CarregarDadosCidade
end;

procedure TfrmManViagens.btnSelecionarClick(Sender: TObject);
var
  pAberturaSelTFD: TParametro;
begin
  inherited;
  if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
    raise Exception.Create(mensagem);

  // Abre Formulário de Seleção de TFD
  if (DMViagens.fdqryTB_VIAGENSVGN_DESTINO.AsString <> EmptyStr) then
    pAberturaSelTFD.pString01 := DMViagens.fdqryTB_VIAGENSVGN_DESTINO.AsString;

  if (DMViagens.fdqryTB_VIAGENSVGN_DT_SAIDA.AsDateTime > 0) then
    pAberturaSelTFD.pData01 := DMViagens.fdqryTB_VIAGENSVGN_DT_SAIDA.AsDateTime;

  pAberturaSelTFD.pInteger01 := DMViagens.fdqryTB_VIAGENSVGN_ID.AsInteger;
  frmManViagensSelecionarTFD := TfrmManViagensSelecionarTFD.Create(Self, '', pAberturaSelTFD);
  try
    frmManViagensSelecionarTFD.ShowModal;
    // Abrir Query dos ítens
    UClassViagens.AbrirQueryItens(DMViagens.fdqryTB_VIAGENSVGN_ID.AsInteger);
    // Ajustar Controles Tela
    AjustarControlesTela;
  finally
    pAberturaSelTFD.pString01 := EmptyStr;
    pAberturaSelTFD.pData01 := 0;
    frmManViagensSelecionarTFD.Release;
  end;
  cxgrdTFD.SetFocus;
end;

procedure TfrmManViagens.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoTFD;
end;

procedure TfrmManViagens.btnAlterarEnfermeiroClick(Sender: TObject);
var
  vAberturaEnf: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMViagens.fdqryTB_VIAGENSVGN_ENFERMEIRO.AsInteger > 0))then
    Exit;
  vAberturaEnf.pInteger01 := DMViagens.fdqryTB_VIAGENSVGN_ENFERMEIRO.AsInteger;
  try
    frmManEnfermeiro := TfrmManEnfermeiro.Create(Self, 'A', vAberturaEnf);
    frmManEnfermeiro.ShowModal;
  finally
    frmManEnfermeiro.Release;
    dbedtVGN_ENFERMEIRO.SetFocus;
  end;
end;

procedure TfrmManViagens.btnAlterarMotoristaClick(Sender: TObject);
var
  vAberturaMot: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMViagens.fdqryTB_VIAGENSVGN_MOTORISTA.AsInteger > 0))then
    Exit;
  vAberturaMot.pInteger01 := DMViagens.fdqryTB_VIAGENSVGN_MOTORISTA.AsInteger;
  try
    frmManMotorista := TfrmManMotorista.Create(Self, 'A', vAberturaMot);
    frmManMotorista.ShowModal;
  finally
    frmManMotorista.Release;
    dbedtVGN_MOTORISTA.SetFocus;
  end;
end;

procedure TfrmManViagens.btnAlterarVeiculoClick(Sender: TObject);
var
  vAberturaVei: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMViagens.fdqryTB_VIAGENSVGN_VEICULO.AsInteger > 0))then
    Exit;
  vAberturaVei.pInteger01 := DMViagens.fdqryTB_VIAGENSVGN_VEICULO.AsInteger;
  try
    frmManVeiculo := TfrmManVeiculo.Create(Self, 'A', vAberturaVei);
    frmManVeiculo.ShowModal;
  finally
    frmManVeiculo.Release;
    dbedtVGN_VEICULO.SetFocus;
  end;
end;

procedure TfrmManViagens.btnCancelarClick(Sender: TObject);
begin
  inherited;
//  try
//    if (((Acao = 'A') or (Acao = 'I'))
//    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Viagem?', mtConfirmation, mbYesNo, 0) = mrNo)) then
//        Exit;
//
//    UClassViagens.FinalizarCadastro('CAN', Acao);
//    Self.Close;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMViagens.fdqryTB_VIAGENS), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TfrmManViagens.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Viagem?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassViagens.CalcularViagens(Acao);
    UClassViagens.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMViagens.fdqryTB_VIAGENS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManViagens.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  if not(MessageDlg('Deseja retirar o TFD da Viagem?', mtConfirmation, mbYesNo, 0) = mrNo) then
  begin
    UClassViagens.AlterarStatusTFD(DMViagens.fdqryLISTA_VIAGENS_ITEMVGNT_TFD.AsInteger, 'A');
    UClassViagens.ExcluirViagensItem(DMViagens.fdqryTB_VIAGENSVGN_ID.AsInteger,
                                     DMViagens.fdqryLISTA_VIAGENS_ITEMVGNT_TFD.AsInteger);
  end;
  //Atualiza grid
  //UClassViagens.AbrirQueryItens(ParametroAbertura);
  DMViagens.fdqryLISTA_VIAGENS_ITEM.Refresh();
end;

procedure TfrmManViagens.btnIncluirEnfermeiroClick(Sender: TObject);
var
  vAberturaPac: TParametro;
begin
  inherited;
  vAberturaPac.pInteger01 := 0;
  try
    frmManEnfermeiro := TfrmManEnfermeiro.Create(Self, 'I', vAberturaPac);
    frmManEnfermeiro.ShowModal;
  finally
    frmManEnfermeiro.Release;
    dbedtVGN_ENFERMEIRO.SetFocus;
  end;
end;

procedure TfrmManViagens.btnIncluirMotoristaClick(Sender: TObject);
var
  vAberturaMot: TParametro;
begin
  inherited;
  vAberturaMot.pInteger01 := 0;
  try
    frmManMotorista := TfrmManMotorista.Create(Self, 'I', vAberturaMot);
    frmManMotorista.ShowModal;
  finally
    frmManMotorista.Release;
    dbedtVGN_MOTORISTA.SetFocus;
  end;
end;

procedure TfrmManViagens.btnIncluirVeiculoClick(Sender: TObject);
var
  vAberturaVei: TParametro;
begin
  inherited;
  vAberturaVei.pInteger01 := 0;
  try
    frmManVeiculo := TfrmManVeiculo.Create(Self, 'I', vAberturaVei);
    frmManVeiculo.ShowModal;
  finally
    frmManVeiculo.Release;
    dbedtVGN_VEICULO.SetFocus;
  end;
end;

procedure TfrmManViagens.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  lblUF.Caption := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMViagens.fdqryTB_VIAGENSVGN_DESTINO.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMViagens.fdqryTB_VIAGENSVGN_DESTINO.AsInteger, EmptyStr);
    lblUF.Caption := vCidade.CidUF;

    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMViagens.fdqryTB_VIAGENSVGN_DESTINO.Clear;
      dbcbbVGN_DESTINO.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TfrmManViagens.CarregarDadosEnfermeiro;
var
  vEnfermeiro: TEnfermeiro;
begin
  edtNomeEnfermeiro.Clear;
  if not(DMViagens.fdqryTB_VIAGENSVGN_ENFERMEIRO.AsInteger > 0) then
    Exit;
  vEnfermeiro := UClassEnfermeiro.RetornaDadosEnfermeiro(DMViagens.fdqryTB_VIAGENSVGN_ENFERMEIRO.AsInteger);
  edtNomeEnfermeiro.Text := vEnfermeiro.PEnfNome;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vEnfermeiro.PEnfId = 0) then
    begin
      DMViagens.fdqryTB_VIAGENSVGN_ENFERMEIRO.Clear;
      dbedtVGN_ENFERMEIRO.SetFocus;
      raise Exception.Create('Enfermeiro informado não existe.');
    end;
    if (vEnfermeiro.PEnfStatus = 'I') then
    begin
      DMViagens.fdqryTB_VIAGENSVGN_ENFERMEIRO.Clear;
      dbedtVGN_ENFERMEIRO.SetFocus;
      raise Exception.Create('Enfermeiro INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TfrmManViagens.CarregarDadosMotorista;
var
  vMotorista: TMotorista;
begin
  edtNomeMotorista.Clear;
  if not(DMViagens.fdqryTB_VIAGENSVGN_MOTORISTA.AsInteger > 0) then
    Exit;
  vMotorista := UClassMotorista.RetornaDadosMotorista(DMViagens.fdqryTB_VIAGENSVGN_MOTORISTA.AsInteger);
  edtNomeMotorista.Text := vMotorista.PMotNome;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vMotorista.PMotId = 0) then
    begin
      DMViagens.fdqryTB_VIAGENSVGN_MOTORISTA.Clear;
      dbedtVGN_MOTORISTA.SetFocus;
      raise Exception.Create('Motorista informado não existe.');
    end;
    if (vMotorista.PMotStatus = 'I') then
    begin
      DMViagens.fdqryTB_VIAGENSVGN_MOTORISTA.Clear;
      dbedtVGN_MOTORISTA.SetFocus;
      raise Exception.Create('Motorista INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TfrmManViagens.CarregarDadosUsuario;
var
  vUsuario: TUsuario;
begin
  edtNomeUsuario.Clear;
  vUsuario := UClassUsuario.RetornarDadosUsuario(DMViagens.fdqryTB_VIAGENSVGN_USUARIO.AsInteger);
  try
    if ((Acao = 'I') or (Acao = 'A')) and (vUsuario.UsuId = 0) then
      raise Exception.Create('Usuário informado não existe!');
    edtNomeUsuario.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TfrmManViagens.CarregarDadosVeiculo;
var
  vVeiculo: TVeiculo;
begin
  edtDescricaoVeiculo.Clear;
  edtPlaca.Clear;
  if not(DMViagens.fdqryTB_VIAGENSVGN_VEICULO.AsInteger > 0) then
    Exit;
  vVeiculo := UClassVeiculo.RetornarDadosVeiculo(DMViagens.fdqryTB_VIAGENSVGN_VEICULO.AsInteger);
  edtDescricaoVeiculo.Text := vVeiculo.PVeiDescricao;
  edtPlaca.Text := vVeiculo.PVeiPlaca;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vVeiculo.PVeiId = 0) then
    begin
      DMViagens.fdqryTB_VIAGENSVGN_VEICULO.Clear;
      dbedtVGN_VEICULO.SetFocus;
      raise Exception.Create('Veículo informado não existe.');
    end;
    if (vVeiculo.PVeiStatus = 'I') then
    begin
      DMViagens.fdqryTB_VIAGENSVGN_VEICULO.Clear;
      dbedtVGN_VEICULO.SetFocus;
      raise Exception.Create('Veículo INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TfrmManViagens.dbcbbVGN_DESTINOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMViagens.fdqryTB_VIAGENS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManViagens.dbcbbVGN_TIPO_VIAGEMChange(Sender: TObject);
begin
  inherited;
  HabilitaCamposViagem;
end;

procedure TfrmManViagens.dbedtVGN_ENFERMEIROButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassEnfermeiro.RetornaQueryPesquisa, 1050, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Enfermeiros';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMViagens.fdqryTB_VIAGENSVGN_ENFERMEIRO.AsInteger := DMEnfermeiro.fdqryPESQUISA_ENFERMEIROENF_ID.AsInteger;
        CarregarDadosEnfermeiro;
        dbedtVGN_ENFERMEIRO.SetFocus;
      end
      else
        dbedtVGN_ENFERMEIRO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassEnfermeiro.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManViagens.dbedtVGN_ENFERMEIROExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEnfermeiro;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManViagens.dbedtVGN_ENFERMEIROKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtVGN_ENFERMEIRO.text = EmptyStr) then
    dbedtVGN_ENFERMEIROButtonClick(self);
end;

procedure TfrmManViagens.dbedtVGN_MOTORISTAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassMotorista.RetornaQueryPesquisa, 1080, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Motoristas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMViagens.fdqryTB_VIAGENSVGN_MOTORISTA.AsInteger := DMMotorista.fdqryPESQUISA_MOTORISTAMOT_ID.AsInteger;
        CarregarDadosMotorista;
        dbedtVGN_MOTORISTA.SetFocus;
      end
      else
        dbedtVGN_MOTORISTA.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassMotorista.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManViagens.dbedtVGN_MOTORISTAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosMotorista;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManViagens.dbedtVGN_MOTORISTAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtVGN_MOTORISTA.text = EmptyStr) then
    dbedtVGN_MOTORISTAButtonClick(self);
end;

procedure TfrmManViagens.dbedtVGN_VEICULOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVeiculo.RetornarQueryPesquisa, 820, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Veículos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMViagens.fdqryTB_VIAGENSVGN_VEICULO.AsInteger := DMVeiculo.fdqryPESQUISA_VEICULOVEI_ID.AsInteger;
        CarregarDadosVeiculo;
        dbedtVGN_VEICULO.SetFocus;
      end
      else
        dbedtVGN_VEICULO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVeiculo.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManViagens.dbedtVGN_VEICULOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVeiculo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManViagens.dbedtVGN_VEICULOKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtVGN_VEICULO.text = EmptyStr) then
    dbedtVGN_VEICULOButtonClick(self);
end;

procedure TfrmManViagens.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
//  if (Key = VK_F3) then
//  begin
//    btnAlterarClick(Self);
//  end
//  else
  if (Key = VK_F8) then
  begin
    btnSelecionarClick(Self);
  end
  else
  if (Key = VK_F9) then
  begin
    btnExcluirItemClick(Self);
  end;
end;

procedure TfrmManViagens.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Viagens';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_VIAGENS', 'vgn_empresa');

    UClassViagens.IniciarCadastro(Acao, ParametroAbertura);

    AjustarControlesTela;

    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbVGN_TIPO_VIAGEM.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMViagens.fdqryTB_VIAGENS), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

procedure TfrmManViagens.HabilitaCamposViagem;
begin
  //O = Oficial
  //P = Particular
  //A = Ajuda de Custo
  if ((DMViagens.fdqryTB_VIAGENSVGN_TIPO_VIAGEM.AsString = 'O') or (DMViagens.fdqryTB_VIAGENSVGN_TIPO_VIAGEM.AsString = EmptyStr)) then
  begin
    dbedtVGN_VEICULO.Enabled := True;
    btnIncluirVeiculo.Enabled := True;
    btnAlterarVeiculo.Enabled := True;
    dbedtVGN_MOTORISTA.Enabled := True;
    btnIncluirMotorista.Enabled := True;
    btnAlterarMotorista.Enabled := True;
  end
  else
  begin
    dbedtVGN_VEICULO.Enabled := False;
    btnIncluirVeiculo.Enabled := False;
    btnAlterarVeiculo.Enabled := False;
    dbedtVGN_MOTORISTA.Enabled := False;
    btnIncluirMotorista.Enabled := False;
    btnAlterarMotorista.Enabled := False;
  end;
end;

procedure TfrmManViagens.lblUFExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMViagens.fdqryTB_VIAGENS), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TfrmManViagens.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CIDADE DESTINO', dbcbbVGN_DESTINO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbVGN_DESTINO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(dbedtVGN_DT_SAIDA.Date > 0) then
  begin
    mensagem := 'DATA VIAGEM não pode ser vazio - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVGN_DT_SAIDA.SetFocus;
    Result := False;
    Exit;
  end;

  if (DMViagens.fdqryTB_VIAGENSVGN_TIPO_VIAGEM.AsString = 'O') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VEICULO', dbedtVGN_VEICULO.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtVGN_VEICULO.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'MOTORISTA', dbedtVGN_MOTORISTA.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtVGN_MOTORISTA.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

end.

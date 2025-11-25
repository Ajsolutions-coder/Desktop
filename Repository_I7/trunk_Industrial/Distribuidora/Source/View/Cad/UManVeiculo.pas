unit UManVeiculo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask,
  JvExMask, JvToolEdit, JvBaseEdits, JvDBControls, cxMemo, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxImageComboBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, dxGDIPlusClasses,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinscxPCPainter;

type
  TfrmManVeiculo = class(TFrmManPadrao)
    Label2: TLabel;
    dbedtVEI_DESCRICAO: TcxDBTextEdit;
    Label3: TLabel;
    dbedtVEI_MARCA: TcxDBTextEdit;
    Label4: TLabel;
    Label5: TLabel;
    dbedtVEI_ANO_MODELO: TcxDBTextEdit;
    Label6: TLabel;
    dbedtVEI_ANO_FAB: TcxDBTextEdit;
    Label7: TLabel;
    dbedtVEI_CHASSI: TcxDBTextEdit;
    Label8: TLabel;
    dbedtVEI_COR: TcxDBTextEdit;
    Label9: TLabel;
    dbedtVEI_ID: TcxDBTextEdit;
    Label1: TLabel;
    dbedtVEI_PLACA: TcxDBTextEdit;
    dbedtVEI_MODELO: TcxDBTextEdit;
    Label10: TLabel;
    dbedtVEI_PLACA_UF: TcxDBTextEdit;
    Label11: TLabel;
    dbedtVEI_RENAVAM: TcxDBTextEdit;
    Label22: TLabel;
    dbcbbVEI_TIPO: TJvDBComboBox;
    lbl45: TLabel;
    lbl46: TLabel;
    Label12: TLabel;
    dbedtVEI_PESO_BRUTO: TJvDBCalcEdit;
    dbedtVEI_PESO_CARGA: TJvDBCalcEdit;
    dbedtVEI_METRAGEM_CUBICA: TJvDBCalcEdit;
    Label13: TLabel;
    dbcbbVEI_STATUS: TJvDBComboBox;
    grpObservacao: TGroupBox;
    dbmmoVEI_OBSERVACAO: TcxDBMemo;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl5: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    cxGrid1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    Label14: TLabel;
    dbedtVEI_KM_LITRO: TJvDBCalcEdit;
    tsManutencao: TTabSheet;
    Panel1: TPanel;
    Panel2: TPanel;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    tsViagens: TTabSheet;
    cxgrdChequesRecBaixados: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView2VEIM_SEQUENCIA: TcxGridDBColumn;
    cxGridDBTableView2VEIM_DT_MANUTENCAO: TcxGridDBColumn;
    cxGridDBTableView2VEIM_USUARIO: TcxGridDBColumn;
    cxGridDBTableView2VEIM_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView2VEIM_VALOR: TcxGridDBColumn;
    cxGridDBTableView2VEIM_KM_VEICULO: TcxGridDBColumn;
    cxGridDBTableView2USU_NOME: TcxGridDBColumn;
    Panel3: TPanel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel3: TcxGridLevel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1CARG_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_DT_SAIDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_QTDE_PEDIDOS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_VOLUMES: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TRANSP_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    dbedtVEI_TARA: TJvDBCalcEdit;
    lbl1: TLabel;
    dbcbbVEI_TIPO_VEICULO: TJvDBComboBox;
    lbl6: TLabel;
    dbcbbVEI_TIPO_CARROCERIA: TJvDBComboBox;
    lbl7: TLabel;
    lbl8: TLabel;
    dbedtVEI_RNTRC: TcxDBTextEdit;
    lblCliente: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AbrirFormularioManutencao;
    procedure AjustarControleTela();
    procedure CarregarDadosCliente;
  public
    { Public declarations }
  end;

var
  frmManVeiculo: TfrmManVeiculo;
  vAcaoManutencao: string;

implementation

{$R *.dfm}

uses UClassGlobal, UClassVeiculo, UDMVeiculo, UClassAuditoria,
  UManVeiculoManutencao, UDMAuditoria, UClassCliente;

procedure TfrmManVeiculo.AbrirFormularioManutencao;
var
  ParametroManutencao: TParametro;
begin
  try
    ParametroManutencao.pInteger01 := DMVeiculo.fdqryTB_VEICULOVEI_ID.AsInteger;
    ParametroManutencao.pInteger02 := DMVeiculo.fdqryLISTA_VEICULO_MANUTENCAOVEIM_SEQUENCIA.AsInteger;
    FrmManVeiculoManutencao := TFrmManVeiculoManutencao.Create(Self, vAcaoManutencao, ParametroManutencao);
    FrmManVeiculoManutencao.ShowModal;
  finally
    FrmManVeiculoManutencao.Release;
  end;
  DMVeiculo.fdqryLISTA_VEICULO_MANUTENCAO.Refresh;
end;

procedure TfrmManVeiculo.AjustarControleTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  btnIncluirItem.Enabled :=  (Acao = 'I') or (Acao = 'A');
  btnAlterarItem.Enabled :=  (Acao = 'I') or (Acao = 'A');
  btnExcluirItem.Enabled :=  (Acao = 'I') or (Acao = 'A');

  if ((Acao = 'I') or (Acao = 'A')) then
    dbcbbVEI_STATUS.SetFocus;

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

  CarregarDadosCliente;
end;

procedure TfrmManVeiculo.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'A';
  AbrirFormularioManutencao;
end;

procedure TfrmManVeiculo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Veículo?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    UClassVeiculo.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVeiculo.fdqryTB_VEICULO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManVeiculo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Veículo?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassVeiculo.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVeiculo.fdqryTB_VEICULO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManVeiculo.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'E';
  AbrirFormularioManutencao;
end;

procedure TfrmManVeiculo.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'I';
  AbrirFormularioManutencao;
end;

procedure TfrmManVeiculo.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'V';
  AbrirFormularioManutencao;
end;

procedure TfrmManVeiculo.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  vCliente := UClassCliente.RetornarDadosCliente(0,
                                                 EmptyStr,
                                                 EmptyStr,
                                                 False,
                                                 DMVeiculo.fdqryTB_VEICULOVEI_ID.AsInteger);
  try
    if (vCliente.CliId > 0) then
    begin
      lblCliente.Caption := 'VEICULO PERTENCE AO CLIENTE: ' +
                            sLineBreak +
                            IntToStr(vCliente.CliId) +
                            ' - ' +
                            vCliente.CliRSocialNome;
      lblCliente.Refresh;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmManVeiculo.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Veiculo';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_VEICULO', 'vei_empresa');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVeiculo.fdqryTB_VEICULO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
  try
    UClassVeiculo.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVeiculo.fdqryTB_VEICULO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManVeiculo.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_VEICULO', DMVeiculo.fdqryTB_VEICULOVEI_ID.AsString, DMVeiculo.fdtrnsVeiculo);
  end
  else
  if (pgcManutencao.ActivePage = tsManutencao) then
  begin
    // Abrir Query Lista Manutenção
    UClassVeiculo.AbrirQueryListaManutencao(DMVeiculo.fdqryTB_VEICULOVEI_ID.AsInteger);
  end
  else
  if (pgcManutencao.ActivePage = tsViagens) then
  begin
    UClassVeiculo.AbrirQueryListaCarga(DMVeiculo.fdqryTB_VEICULOVEI_ID.AsInteger);
  end;
end;

function TfrmManVeiculo.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PLACA', dbedtVEI_PLACA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVEI_PLACA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'UF', dbedtVEI_PLACA_UF.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVEI_PLACA_UF.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtVEI_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVEI_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.

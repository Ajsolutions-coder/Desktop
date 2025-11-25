unit UManFinanceiroTekSystem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, JvBaseDlg,
  JvSelectDirectory, cxTextEdit, JvDBControls, Vcl.StdCtrls, JvExStdCtrls,
  JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit, cxDBEdit, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxGridExportLink;

type
  TfrmManFinanceiroTekSystem = class(TFrmManPadrao)
    dlgOpen: TOpenDialog;
    jvSelectDirectory: TJvSelectDirectory;
    btnGerarArquivo: TBitBtn;
    dbcbbETS_GERENCIAL: TJvDBComboBox;
    lbl9: TLabel;
    pnlConvenio: TPanel;
    grpCliente: TGroupBox;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    edtDescricaoConvenio: TcxTextEdit;
    edtConvenio: TcxTextEdit;
    edtAgencia: TcxTextEdit;
    edtConta: TcxTextEdit;
    pnlDadosFiltro: TPanel;
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl5: TLabel;
    lbl4: TLabel;
    lbl8: TLabel;
    dbedtETS_ID: TcxDBTextEdit;
    dbedtETS_DATA_INICIAL: TJvDBDateEdit;
    dbedtETS_DATA_FINAL: TJvDBDateEdit;
    dbcbbETS_TIPO: TJvDBComboBox;
    pnlDiversos: TPanel;
    grp2: TGroupBox;
    lbl6: TLabel;
    lbl2: TLabel;
    lbl7: TLabel;
    dbcbbETS_CAMINHO: TJvDBComboEdit;
    dbedtETS_USUARIO: TcxDBTextEdit;
    edtNomeUsuario: TcxTextEdit;
    dbedtETS_BANCO: TJvDBComboEdit;
    dbcbbETS_SITUACAO: TJvDBComboBox;
    lbl13: TLabel;
    lbl3: TLabel;
    dbedtETS_DATA_GERACAO: TcxDBTextEdit;
    dbcbbETS_TIPO_BAIXA: TJvDBComboBox;
    Label1: TLabel;
    cxgrdGrade: TcxGrid;
    cxgrdbtblvwCores: TcxGridDBTableView;
    cxgrdbclmnCoresCBC_PLANO_CONTAS: TcxGridDBColumn;
    cxgrdbclmnCoresETSC_CONTA_CAIXA: TcxGridDBColumn;
    cxgrdbclmnCoresBOLR_DT_BAIXA: TcxGridDBColumn;
    cxgrdbclmnCoresPAG_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCoresBOLR_VALOR_RECEBIDO: TcxGridDBColumn;
    cxgrdbclmnCoresCBC_PLANO_CONTAS_PADRAO: TcxGridDBColumn;
    cxgrdbclmnCoresFOR_CNPJ_CPF: TcxGridDBColumn;
    cxgrdlvl3: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure btnGerarArquivoClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtETS_BANCOButtonClick(Sender: TObject);
    procedure dbedtETS_BANCOExit(Sender: TObject);
    procedure dbedtETS_BANCOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbETS_TIPO_BAIXAChange(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosConvenio();
  public
    { Public declarations }
  end;

var
  frmManFinanceiroTekSystem: TfrmManFinanceiroTekSystem;

implementation

{$R *.dfm}

uses UClassGlobal, UClassFinanceiroTekSystem, UClassUsuario,
  UDMFinanceiroTekSystem, UntPesquisar, UClassBoleto;

{ TfrmManFinanceiroTekSystem }

procedure TfrmManFinanceiroTekSystem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Exportação do Arquivo de Financeiro?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassFinanceiroTekSystem.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFinanceiroTekSystem.fdqryTB_EXPORTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManFinanceiroTekSystem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassFinanceiroTekSystem.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFinanceiroTekSystem.fdqryTB_EXPORTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManFinanceiroTekSystem.btnGerarArquivoClick(Sender: TObject);
var
  vTipo, vSituacao: string;
begin
  inherited;
  try
    if (dbcbbETS_TIPO.Text = EmptyStr) then
    begin
      dbcbbETS_TIPO.SetFocus;
      raise Exception.Create('Filtro não informado.');
    end;

    if (dbedtETS_DATA_INICIAL.Date > dbedtETS_DATA_FINAL.Date) then
    begin
      dbedtETS_DATA_INICIAL.SetFocus;
      raise Exception.Create('Data inicial não pode ser maior que a Final');
    end;

    if (DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_TIPO.AsString = 'R') then
      vTipo := 'LCR'
    else
      vTipo := 'LCP';

    if (DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_TIPO.AsString = 'R') then
    begin
      UClassFinanceiroTekSystem.GerarArquivo(dbcbbETS_CAMINHO.Text,
                                             DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_TIPO.AsString,
                                             DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_GERENCIAL.AsString,
                                             DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_SITUACAO.AsString,
                                             DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_TIPO_BAIXA.AsString,
                                             DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_DATA_INICIAL.AsDateTime,
                                             DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_DATA_FINAL.AsDateTime,
                                             DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_BANCO.AsInteger);
    end
    else
    begin
      UClassFinanceiroTekSystem.AbrirQueryPagamentos(pSituacaoRec,
                                                     EmptyStr,
                                                     DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_DATA_INICIAL.AsDateTime,
                                                     DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_DATA_FINAL.AsDateTime);

      DMFinanceiroTekSystem.fdqryLISTA_PGTO.Refresh;
      ExportGridToExcel(dbcbbETS_CAMINHO.Text + '\' + 'LCP' + TGlobal.GetInstance.EmpCnpj + '.xls', cxgrdGrade, True);
      MessageDlg('Arquivo gerado com sucesso!' +
                 sLineBreak +
                 dbcbbETS_CAMINHO.Text + '\' + 'LCP' + TGlobal.GetInstance.EmpCnpj + '.xls',
                 mtInformation, [mbOK], 0);
    end;

    UClassFinanceiroTekSystem.AtualizarDadosGeracao;
    pnlDadosPrincipais.Enabled := False;
    btnCancelar.Visible := False;
    btnGerarArquivo.Visible := False;
    btnFechar.Visible   := True;
    if (DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_TIPO.AsString = 'R') then
    begin
      vNomeArquivo := (dbcbbETS_CAMINHO.Text + '\' + sLineBreak + vTipo + TGlobal.GetInstance.EmpCnpj + vSituacao + '.CTB');
      MessageDlg('Arquivo gerado com sucesso!' + sLineBreak + vNomeArquivo , mtInformation, [mbOK], 0);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFinanceiroTekSystem.fdqryTB_EXPORTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManFinanceiroTekSystem.CarregarDadosConvenio;
var
  vBoletoConfig: TBoletoConfig;
begin
  if (DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_BANCO.AsString = EmptyStr) then
  begin
    edtDescricaoConvenio.Clear;
    edtConvenio.Clear;
    edtAgencia.Clear;
    edtConta.Clear;
    Exit;
  end;
  vBoletoConfig := UClassBoleto.RetornarDadosBoletoConfig(DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_BANCO.AsInteger);
  try
    edtDescricaoConvenio.Text := vBoletoConfig.BolBoletoBanco + ' - ' + vBoletoConfig.BolBoletoNomeBanco;
    edtConvenio.Text          := vBoletoConfig.BolBoletoConvenio;
    edtAgencia.Text           := vBoletoConfig.BolBoletoAgencia;
    edtConta.Text             := vBoletoConfig.BolBoletoConta;
    if (vBoletoConfig.BolBoletoConf = 0) then
    begin
      dbedtETS_BANCO.Clear;
      edtDescricaoConvenio.Clear;
      edtConvenio.Clear;
      edtAgencia.Clear;
      edtConta.Clear;
      dbedtETS_BANCO.SetFocus;
      raise Exception.Create('Convênio informado não existe.');
    end;
  finally
    FreeAndNil(vBoletoConfig);
  end;
end;

procedure TfrmManFinanceiroTekSystem.dbcbbETS_TIPO_BAIXAChange(Sender: TObject);
begin
  inherited;
  if (dbcbbETS_TIPO_BAIXA.ItemIndex = 0) OR (dbcbbETS_TIPO_BAIXA.ItemIndex = 1) then
  begin
    dbcbbETS_SITUACAO.Enabled := False;
    dbedtETS_BANCO.Enabled := False;
  end
  else
  begin
    dbcbbETS_SITUACAO.Enabled := True;
    dbedtETS_BANCO.Enabled := True;
  end;
end;

procedure TfrmManFinanceiroTekSystem.dbedtETS_BANCOButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassBoleto.RetornaQueryPesquisaConfig, 990, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Convênios';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_BANCO.AsInteger := UClassBoleto.RetornaQueryPesquisaConfig.FieldByName('BOLC_ID').AsInteger;
        CarregarDadosConvenio;
        dbedtETS_BANCO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassBoleto.FecharQueryPesquisaConfig;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManFinanceiroTekSystem.dbedtETS_BANCOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosConvenio;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManFinanceiroTekSystem.dbedtETS_BANCOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_BANCO.AsString = EmptyStr) then
    dbedtETS_BANCOButtonClick(self);
end;

procedure TfrmManFinanceiroTekSystem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  //Fecha query configuração
  DMFinanceiroTekSystem.fdqryTB_CONFIGURACAO.Close;
  DMFinanceiroTekSystem.fdqryLISTA_PGTO.Close;
end;

procedure TfrmManFinanceiroTekSystem.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ((Key = VK_F12) and (btnGerarArquivo.Visible)) then
    btnGerarArquivoClick(Sender);
  inherited;
end;

procedure TfrmManFinanceiroTekSystem.FormShow(Sender: TObject);
begin
  inherited;
  try
    btnConfirmar.Visible := False;
    btnGerarArquivo.Visible := (Acao = 'I') or (Acao = 'A');
    UClassFinanceiroTekSystem.IniciarCadastro(Acao, ParametroAbertura);
    edtNomeUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMFinanceiroTekSystem.fdqryTB_EXPORTACAOETS_USUARIO.AsInteger).UsuNome;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtETS_DATA_INICIAL.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFinanceiroTekSystem.fdqryTB_EXPORTACAO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManFinanceiroTekSystem.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA INICIAL', dbedtETS_DATA_INICIAL.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtETS_DATA_INICIAL.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA FINAL', dbedtETS_DATA_FINAL.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtETS_DATA_FINAL.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.

unit UConfIFood;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinsDefaultPainters,
  cxControls, cxContainer, cxEdit, cxMemo, cxDBEdit, Vcl.StdCtrls, cxTextEdit,
  cxButtons, Vcl.ExtCtrls, cxCurrencyEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.Mask, JvExMask,
  JvToolEdit, JvDBControls, cxHyperLinkEdit, JvExControls, JvLinkLabel, cxLabel,
  cxDBLabel, Winapi.ShellAPI, cxCheckBox, JvExStdCtrls, JvCombobox, JvDBCombobox,
  ACBrBase, ACBrEnterTab, UFrmPrincipal;

type
  TFrmConfIFood = class(TForm)
    pnlPrincipal: TPanel;
    pnlControles: TPanel;
    btnFechar: TcxButton;
    btnConfirmar: TcxButton;
    grpConfiguracoes: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    lbl49: TLabel;
    dbedtIFOOD_MONITORAR: TcxDBCurrencyEdit;
    dbedtPEV_TABELA_PRECO: TJvDBComboEdit;
    dbcbbIFOOD_TABELA_PRECO: TcxDBLookupComboBox;
    pnlToken: TPanel;
    btnObterToken: TcxButton;
    lblUrl: TLabel;
    lblIFOOD_URL_COMPLETA: TcxDBLabel;
    lblTOKEN: TLabel;
    Label2: TLabel;
    dbedtIFOOD_AUTHORIZATION_CODE: TcxDBTextEdit;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    dbedtIFOOD_MERCHANTID: TcxDBTextEdit;
    Label3: TLabel;
    dbedtIFOOD_NOME_RESTAURANTE: TcxDBTextEdit;
    btnAttToken: TcxButton;
    Label6: TLabel;
    dbedtIFOOD_FUSO_HORARIO: TcxDBTextEdit;
    Label10: TLabel;
    edtImpressao: TcxTextEdit;
    pnlTopo: TPanel;
    lblClientID: TLabel;
    lblClientSecret: TLabel;
    Label9: TLabel;
    Label5: TLabel;
    dbedtIFOOD_CLIENTEID: TcxDBTextEdit;
    dbedtIFOOD_CLIENTSECRET: TcxDBTextEdit;
    btnAutorizar: TcxButton;
    dbedtIFOOD_USER_CODE: TcxDBTextEdit;
    dbedtIFOOD_AUTHORIZAION_VERIFIER: TcxDBTextEdit;
    dbedtIFOOD_ARQUIVO_IMPRESSAO: TJvDBComboEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    dbchkIFOOD_IMPRIMIR_AUTOMATICO: TcxDBCheckBox;
    Label11: TLabel;
    dbcbbIFOOD_AMBIENTE: TJvDBComboBox;
    acbrntrtb1: TACBrEnterTab;
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnObterTokenClick(Sender: TObject);
    procedure dbedtPEV_TABELA_PRECOExit(Sender: TObject);
    procedure dbedtPEV_TABELA_PRECOButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAutorizarClick(Sender: TObject);
    procedure lblIFOOD_URL_COMPLETAClick(Sender: TObject);
    procedure btnDadosRestauranteClick(Sender: TObject);
    procedure btnAttTokenClick(Sender: TObject);
    procedure dbedtIFOOD_ARQUIVO_IMPRESSAOButtonClick(Sender: TObject);
    procedure dbedtIFOOD_ARQUIVO_IMPRESSAOExit(Sender: TObject);
    procedure dbcbbIFOOD_AMBIENTEExit(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosTabela;
    procedure PreencherToken();
    procedure CarregarImpressao();
    procedure HabilitarTeste(pTeste: Boolean);
  public
    { Public declarations }
  end;

var
  FrmConfIFood: TFrmConfIFood;

implementation

{$R *.dfm}

uses UDMIFood, UClassIfood, UClassTabelaPreco, UntPesquisar, UDMTabelaPreco,
  UDMBase, UGeradorRelatorio, frm_relatorios;

procedure TFrmConfIFood.btnAttTokenClick(Sender: TObject);
begin
  begin
    try
      if (UClassIFood.ObterToken(True)) then
      begin
        PreencherToken;
        ShowMessage('Token atualizado com sucesso!');
        btnFechar.Visible := False;
      end
      else
        ShowMessage(IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' +
        DMIFOOD.MyiFood.RetornoUltReq.Retorno);
    except
      on E : Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TFrmConfIFood.btnAutorizarClick(Sender: TObject);
begin
  begin
    try
      if (UClassIFood.ObterCodigoAutorizacao) then
      begin
        btnFechar.Visible := False;
      end
      else
        ShowMessage(IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' +
        DMIFOOD.MyiFood.RetornoUltReq.Retorno);
    except
      on E : Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TFrmConfIFood.btnConfirmarClick(Sender: TObject);
begin
  try
    UClassIFood.FinalizarCadastroIfoodConf('CON');
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmConfIFood.btnFecharClick(Sender: TObject);
begin
  try
    UClassIFood.FinalizarCadastroIfoodConf('CAN');
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmConfIFood.btnObterTokenClick(Sender: TObject);
begin
  begin
    try
      if (UClassIFood.ObterToken(False)) then
      begin
        PreencherToken;
        MessageDlg('Token Obtido com sucesso!', mtInformation, [mbOk], 0);
        btnFechar.Visible := False;
      end
      else
        MessageDlg(IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' +
        DMIFOOD.MyiFood.RetornoUltReq.Retorno, mtWarning, [mbOk], 0);
    except
      on E : Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TFrmConfIFood.CarregarDadosTabela;
var
  vTabelaPreco : TTabelaPreco;
begin
  if not(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_TABELA_PRECO.AsInteger > 0) then
  begin
  DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_TABELA_PRECO.Clear;
    Exit;
  end;
  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_TABELA_PRECO.AsInteger);
  try
    if (vTabelaPreco.TbpId = 0) then
    begin
      DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_TABELA_PRECO.Clear;
      dbcbbIFOOD_TABELA_PRECO.SetFocus;
      raise Exception.Create('Tabela de Preço informada não existe.');
    end;
    if (vTabelaPreco.TbpStatus = 'I') then
    begin
      DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_TABELA_PRECO.Clear;
      dbcbbIFOOD_TABELA_PRECO.SetFocus;
      raise Exception.Create('Tabela de Preço INATIVA não pode ser informada.');
    end;
  finally
    FreeAndNil(vTabelaPreco);
  end;
end;

procedure TFrmConfIFood.CarregarImpressao;
var
  vRel: TRelatorio;
begin
  if (DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_ARQUIVO_IMPRESSAO.AsString = EmptyStr) then
  begin
    edtImpressao.Clear;
    Exit;
  end;
  vRel := UGeradorRelatorio.RetornarDadosRelatorio(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_ARQUIVO_IMPRESSAO.AsString);
  try
    if (vRel.CDArquivo = EmptyStr) then
    begin
      MessageDlg('Relatório não encontrado, verifique!', mtWarning, [mbOk], 0);
      edtImpressao.Clear;
      Exit;
    end;
    edtImpressao.Text := vRel.Nome;
  finally
    FreeAndNil(vRel);
  end;
end;

procedure TFrmConfIFood.btnDadosRestauranteClick(Sender: TObject);
begin
  begin
    try
      if (UClassIFood.DadosRestaurante) then
      begin
        ShowMessage('Restaurante encontrado!');
        btnFechar.Visible := False;
      end
      else
        ShowMessage(IntToStr(DMIFOOD.MyiFood.RetornoUltReq.Codigo) + ' - ' +
        DMIFOOD.MyiFood.RetornoUltReq.Retorno);
    except
      on E : Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TFrmConfIFood.dbcbbIFOOD_AMBIENTEExit(Sender: TObject);
begin
  HabilitarTeste(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_AMBIENTE.AsString = 'H');
end;

procedure TFrmConfIFood.dbedtIFOOD_ARQUIVO_IMPRESSAOButtonClick(
  Sender: TObject);
begin
    Application.CreateForm(TFrmrelatorios, Frmrelatorios);
  try
    Frmrelatorios.Relatorios.Open;
    if (Frmrelatorios.ShowModal = mrOk) then
    begin
      DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_ARQUIVO_IMPRESSAO.AsString := Frmrelatorios.RelatoriosCDARQUIVO.AsString;
      CarregarImpressao;
    end;
  finally
    Frmrelatorios.Relatorios.close;
    FreeAndNil(Frmrelatorios);
  end;
end;

procedure TFrmConfIFood.dbedtIFOOD_ARQUIVO_IMPRESSAOExit(Sender: TObject);
begin
  try
    CarregarImpressao;
  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmConfIFood.dbedtPEV_TABELA_PRECOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tabela de Preço';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_TABELA_PRECO.AsInteger := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsInteger;
        dbedtPEV_TABELA_PRECOExit(sender);
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;


procedure TFrmConfIFood.dbedtPEV_TABELA_PRECOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTabela;
  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmConfIFood.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  UClassTabelaPreco.FecharQueryPesquisa();
end;

procedure TFrmConfIFood.FormShow(Sender: TObject);
begin
  try
    UClassTabelaPreco.AbrirQueryPesquisa('A');
    UClassIFood.IniciarCadastroIfoodConf;
    HabilitarTeste(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_AMBIENTE.AsString = 'H');
    CarregarImpressao;
    PreencherToken;
  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;


procedure TFrmConfIFood.HabilitarTeste(pTeste: Boolean);
begin
  lblClientID.Visible := pTeste;
  dbedtIFOOD_CLIENTEID.Visible := pTeste;
  lblClientSecret.Visible := pTeste;
  dbedtIFOOD_CLIENTSECRET.Visible := pTeste;
end;

procedure TFrmConfIFood.lblIFOOD_URL_COMPLETAClick(Sender: TObject);
begin
  if (Trim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_URL_COMPLETA.AsString) = EmptyStr) then
    exit;
  ShellExecute(Handle,
               'open',
               PChar(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_URL_COMPLETA.AsString),
               nil,
               nil,
               SW_SHOWMAXIMIZED);
end;

procedure TFrmConfIFood.PreencherToken;
begin
  if (TRim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_TOKEN.AsString) = EmptyStr) then
  begin
    lblTOKEN.Font.Color := clRed;
    lblTOKEN.Caption := 'Token não encontrado';
  end
  else
  if (DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_VALIDADE_TOKEN.AsDateTime < Now) then
  begin
    lblTOKEN.Font.Color := clRed;
    lblTOKEN.Caption := 'Token expirou às: ' + DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_VALIDADE_TOKEN.AsString;
  end
  else
  begin
    lblTOKEN.Font.Color := clGreen;
    lblTOKEN.Caption := 'Token válido até às: ' + DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_VALIDADE_TOKEN.AsString;
  end;

  if (TRim(DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_TOKEN.AsString) = EmptyStr) then
  begin
    lblTOKEN.Font.Color := clRed;
    lblTOKEN.Caption := 'Token não encontrado';
  end
  else
  if (DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_VALIDADE_TOKEN.AsDateTime < Now) then
  begin
    lblTOKEN.Font.Color := clRed;
    lblTOKEN.Caption := 'Token expirou às: ' + DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_VALIDADE_TOKEN.AsString;
  end
  else
  begin
    lblTOKEN.Font.Color := clGreen;
    lblTOKEN.Caption := 'Token válido até às: ' + DMIFOOD.fdqryTB_IFOOD_CONFIFOOD_VALIDADE_TOKEN.AsString;
  end;
end;

end.

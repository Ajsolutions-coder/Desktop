unit UFrmManNotaFiscalSerieD;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxTextEdit,
  cxContainer, cxCurrencyEdit, cxDBEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask,
  JvToolEdit, JvBaseEdits, JvDBControls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter;

type
  TfrmManNotaFiscalSerieD = class(TFrmManPadrao)
    pnlGrade: TPanel;
    pnlControlesItens: TPanel;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    pnlTotais: TPanel;
    grpTotalizadores: TGroupBox;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    cxdbcrncydtNF_VALOR_TOTAL: TcxDBCurrencyEdit;
    cxdbcrncydtFC_TOTAL_PRODUTOS: TcxDBCurrencyEdit;
    cxdbcrncydtNF_VALOR_DESCONTO: TcxDBCurrencyEdit;
    cxdbcrncydtFC_BC_ICMS: TcxDBCurrencyEdit;
    cxdbcrncydtFC_VALOR_ICMS: TcxDBCurrencyEdit;
    grpCabecalho: TGroupBox;
    lbl15: TLabel;
    lbl16: TLabel;
    lbl47: TLabel;
    lbl37: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    lblUsuario: TLabel;
    dbedtNFC_ID: TcxDBTextEdit;
    dbcbbNFC_SITUACAO: TJvDBComboBox;
    dbedtNFC_DT_VENDA: TJvDBDateEdit;
    edtUsuario: TcxTextEdit;
    cxgrdGrade: TcxGrid;
    cxgrdbtblvwCores: TcxGridDBTableView;
    cxgrdbtblvwCoresNFCI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwCoresPRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_UNIDADE: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_TRIBUTACAO: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_ALIQUOTA: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_ICMS_VALOR: TcxGridDBColumn;
    cxgrdlvl3: TcxGridLevel;
    dbedtNFC_NUMERO: TcxDBTextEdit;
    cxgrdCadastroDBTableView1NFCI_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxdbcrncydtFC_ACRESCIMO: TcxDBCurrencyEdit;
    Label1: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosUsuario;
    procedure AbrirFormularioManutencaoItem;
  public
    { Public declarations }
  end;

var
  frmManNotaFiscalSerieD: TfrmManNotaFiscalSerieD;
  vAcaoItem: string;

implementation

uses
  UDMNotaSerieD, UClassGlobal, UClassNotaSerieD, UClassUsuario, UFrmManNotaFiscalSerieDItem;

{$R *.dfm}


procedure TfrmManNotaFiscalSerieD.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
begin
  try
    vAberturaItem.pInteger01 := DMNotaSerieD.fdqryTB_SERIE_DNFC_ID.AsInteger;
    vAberturaItem.pInteger02 := DMNotaSerieD.fdqryLISTA_SERIE_D_ITENSNFCI_SEQUENCIA.AsInteger;
    FrmManNotaFiscalSerieDItem := TFrmManNotaFiscalSerieDItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManNotaFiscalSerieDItem.ShowModal;
  finally
    FrmManNotaFiscalSerieDItem.Release;
  end;

  UClassNotaSerieD.CalcularSerieD(Acao);
  DMNotaSerieD.fdqryLISTA_SERIE_D_ITENS.Refresh;
  cxgrdGrade.SetFocus;
end;

procedure TfrmManNotaFiscalSerieD.AjustarControlesTela(pSituacao: String);
begin
  // Dados Principais
  pnlDados.Enabled := True;
  if (DMNotaSerieD.fdqryTB_SERIE_DNFC_SITUACAO.AsString = 'A') then
    pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'))
  else
    pnlDadosPrincipais.Enabled := False;

  // Itens
  grpCabecalho.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  pgcManutencao.ActivePage := tsDadosPrincipais;
  CarregarDadosUsuario;

  if (pSituacao = 'SHOW') then
  begin
    if (DMNotaSerieD.fdqryTB_SERIE_DNFC_SITUACAO.AsString = 'A') then
    begin
      if (Acao = 'I') or (Acao = 'A')  then
      begin
        if (DMNotaSerieD.fdqryLISTA_SERIE_D_ITENS.RecordCount = 0) then
          dbedtNFC_NUMERO.SetFocus
        else
          cxgrdGrade.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmManNotaFiscalSerieD.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioManutencaoItem();
end;

procedure TfrmManNotaFiscalSerieD.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Nota Série D?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassNotaSerieD.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaSerieD.fdqryTB_SERIE_D), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManNotaFiscalSerieD.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);

    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Inventário gerado?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassNotaSerieD.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaSerieD.fdqryTB_SERIE_D), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManNotaFiscalSerieD.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioManutencaoItem();
end;

procedure TfrmManNotaFiscalSerieD.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioManutencaoItem();
end;

procedure TfrmManNotaFiscalSerieD.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioManutencaoItem();
end;

procedure TfrmManNotaFiscalSerieD.CarregarDadosUsuario;
var
  vUsuario: TUsuario;
begin
  if (DMNotaSerieD.fdqryTB_SERIE_DNFC_USUARIO.AsString = EmptyStr) then
    Exit;

  vUsuario := UClassUsuario.RetornarDadosUsuario(DMNotaSerieD.fdqryTB_SERIE_DNFC_USUARIO.AsInteger);
  try
    edtUsuario.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
  end;

end;

procedure TfrmManNotaFiscalSerieD.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_F2)then
    btnIncluirItemClick(Sender)
  else
  if (key = VK_F3)then
    btnAlterarItemClick(Sender)
  else
  if (key = VK_F4)then
    btnVisualizarItemClick(Sender)
  else
  if (key = VK_F10)then
    btnExcluirItemClick(Sender);
end;

procedure TfrmManNotaFiscalSerieD.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassNotaSerieD.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMNotaSerieD.fdqryTB_SERIE_DNFC_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaSerieD.fdqryTB_SERIE_D), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManNotaFiscalSerieD.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO', dbedtNFC_NUMERO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNFC_NUMERO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.

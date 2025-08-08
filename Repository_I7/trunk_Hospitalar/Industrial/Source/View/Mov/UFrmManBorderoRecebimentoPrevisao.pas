unit UFrmManBorderoRecebimentoPrevisao;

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
  cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxDBEdit,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, Vcl.DBCtrls, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxCurrencyEdit, System.ImageList, Vcl.ImgList;

type
  TfrmManBorderoRecebimentoPrevisao = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl12: TLabel;
    lbl17: TLabel;
    dbedtBDRP_ID: TcxDBTextEdit;
    dbedtBDRP_DATA_LANCAMENTO: TJvDBDateEdit;
    edtNomeUsuario: TcxTextEdit;
    dbedtBDRP_USUARIO: TcxDBTextEdit;
    pgcItens: TPageControl;
    tsRecebimentos: TTabSheet;
    pnlRecebimento: TPanel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdlvlRecebimentosLevel1: TcxGridLevel;
    pnlControleRecebimentos: TPanel;
    lbl1: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    dbtxtFC_QTDE_CREDITO: TDBText;
    dbtxtFC_QTDE_JUROS: TDBText;
    dbtxtFC_QTDE_RECEBIMENTO: TDBText;
    btnExcluir: TBitBtn;
    btnSelecionar: TBitBtn;
    lbl6: TLabel;
    cxdbcrncydtFC_VALOR_CREDITO: TcxDBCurrencyEdit;
    cxdbcrncydtFC_VALOR_MORA_JUROS: TcxDBCurrencyEdit;
    lbl7: TLabel;
    cxdbcrncydtFC_TOTAL_DESCONTO: TcxDBCurrencyEdit;
    lbl8: TLabel;
    cxdbcrncydtFC_TOTAL_RECEBER: TcxDBCurrencyEdit;
    lbl9: TLabel;
    ilBorderoRecebimento: TImageList;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_RECEBIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_DOCUMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_DT_VCTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_VLR_DOCUMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_VLR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRI_VLR_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_VLR_MULTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_VLR_JUROS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_VLR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_VLR_ABERTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_RAZAO_SOCIAL: TcxGridDBColumn;
    cxdbcrncydtFC_VALOR_SELECIONADO: TcxDBCurrencyEdit;
    lbl10: TLabel;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_SISTEMA: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnSelecionarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosUsuario();
    procedure GerarRelatorio();
  public
    { Public declarations }
    var
      vTipoBordero: string;
  end;

var
  frmManBorderoRecebimentoPrevisao: TfrmManBorderoRecebimentoPrevisao;

implementation

uses
  UDMBorderoRecebimento, UClassBorderoRecebimento, UClassGlobal, UFrmManBorderoRecSelecionarPrevisao, UClassUsuario, UDMBase;

{$R *.dfm}

procedure TfrmManBorderoRecebimentoPrevisao.AjustarControlesTela(
  pSituacao: String);
begin
  if (vTipoBordero = 'PRORROGACAO') then
    Self.Caption := 'Manutenção de Prorrogação de Títulos';

  pnlDados.Enabled := True;

  // Habilitar Cabeçalho
  pnlCabecalho.Enabled := (Acao = 'I');
  // Habilitar Botoes Seleção Recebimentos
  btnSelecionar.Enabled := (Acao = 'I');
  btnExcluir.Enabled := (Acao = 'I');
  CarregarDadosUsuario();

  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pgcItens.ActivePage := tsRecebimentos;
  end;

  if (pSituacao = 'CONF.CABECALHO') then
  begin
    pnlCabecalho.Enabled := ((DMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEM.RecordCount = 0)
                             and (DMBorderoRecebimento.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount = 0)
                             and (DMBorderoRecebimento.fdqryLISTA_CONTA_BANCARIA_MOV.RecordCount = 0));
  end;
end;

procedure TfrmManBorderoRecebimentoPrevisao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Previsão do Borderô de Recebimento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassBorderoRecebimento.MarcarRecebimentos('N');
    DMBorderoRecebimento.fdmtblBorderoPrevisao.Close;
    DMBorderoRecebimento.fdmtblBorderoPrevisaoItens.Close;

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqryTB_BORDERO_REC), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoRecebimentoPrevisao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if not (MessageDlg('Tem certeza que deseja finalizar o Borderô de Previsão de Recebimento?', mtConfirmation, mbYesNo, 0) = mrYes) then
      Exit;

    // Imprimir bordero
    GerarRelatorio();
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManBorderoRecebimentoPrevisao.btnExcluirClick(Sender: TObject);
begin
  inherited;
  if not(DMBorderoRecebimento.fdmtblBorderoPrevisaoItens.RecordCount > 0) then
    Exit;
  DMBorderoRecebimento.fdmtblBorderoPrevisaoItens.Delete;
  UClassBorderoRecebimento.CalcularValorBorderoPrevisao();
end;

procedure TfrmManBorderoRecebimentoPrevisao.btnSelecionarClick(Sender: TObject);
var
  pAberturaSelRecebimentos: TParametro;
begin
  inherited;
  frmManBorderoRecSelecionarPrevisao := TfrmManBorderoRecSelecionarPrevisao.Create(Self, '', pAberturaSelRecebimentos);
  try
    frmManBorderoRecSelecionarPrevisao.vTipoBordero := vTipoBordero;
    frmManBorderoRecSelecionarPrevisao.ShowModal;
    // Abrir Query dos ítens
    UClassBorderoRecebimento.AbrirQueryItens(ParametroAbertura);
    // Atualizar os valores do bordero
    UClassBorderoRecebimento.CalcularValorBorderoPrevisao();
    // Ajustar Controles Tela
    AjustarControlesTela('CONF.CABECALHO');
  finally
    frmManBorderoRecSelecionarPrevisao.Release;
  end;
  cxgrdRecebimentos.SetFocus;
end;

procedure TfrmManBorderoRecebimentoPrevisao.CarregarDadosUsuario;
begin
  edtNomeUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_USUARIO.AsInteger).UsuNome;
end;

procedure TfrmManBorderoRecebimentoPrevisao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
    DMBorderoRecebimento.fdtrnsBorderoRecebimento.Commit
end;

procedure TfrmManBorderoRecebimentoPrevisao.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F8) and (btnSelecionar.Enabled) then
    btnSelecionar.Click;
  if (Key = VK_F9) and (btnExcluir.Enabled) then
    btnExcluir.Click;
end;

procedure TfrmManBorderoRecebimentoPrevisao.FormShow(Sender: TObject);
begin
  inherited;
  try
    Acao := 'I';
    UClassBorderoRecebimento.IniciarCadastroPrevisao(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqryTB_BORDERO_REC), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManBorderoRecebimentoPrevisao.GerarRelatorio;
begin
  try
    if (vTipoBordero = 'PREVISAO') then
      DMBorderoRecebimento.frxREL_PREVISAO.variables['vTituloRelatorio'] := QuotedStr('Borderô Previsão de Recebimento')
    else
      DMBorderoRecebimento.frxREL_PREVISAO.variables['vTituloRelatorio'] := QuotedStr('Prorrogação de Títulos');

    DMBorderoRecebimento.frxREL_PREVISAO.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpRazao_social);
    DMBorderoRecebimento.frxREL_PREVISAO.variables['vDescFiltros'] := QuotedStr('Número: ' + FormatFloat('0000000', DMBorderoRecebimento.fdqryBorderoPrevisaoBDRP_ID.AsInteger));
    DMBorderoRecebimento.frxREL_PREVISAO.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

function TfrmManBorderoRecebimentoPrevisao.ValidarCampos(
  var mensagem: string): Boolean;
begin

end;

end.

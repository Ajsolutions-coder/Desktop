unit UManBoletoRemessa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB,
  cxDBData, cxImageComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, Vcl.ImgList,
  dxGDIPlusClasses, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, System.ImageList,
  cxCheckBox, Vcl.Mask, JvExMask, JvToolEdit, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations, cxButtons,
  dxBarBuiltInMenu, cxPC;

type
  TFrmManBoletoRemessa = class(TFrmManPadrao)
    grp5: TGroupBox;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1BOL_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_DT_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_SACADO_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_SACADO_CNPJ_CPF: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    tsArquivosGerados: TcxTabSheet;
    pnl1: TPanel;
    grp1: TGroupBox;
    cxgrdArquivosRemessa: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    cxgrdbclmncxgrdbtblvw1USU_NOME: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1BLTR_ID: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1BLTR_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1BLTR_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1BLTR_USUARIO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1BLTR_STATUS: TcxGridDBColumn;
    ilBoleto: TImageList;
    cxgrdbclmncxgrdbtblvw1BLTR_ARQUIVO: TcxGridDBColumn;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    lblAberto: TLabel;
    lbl2: TLabel;
    img4: TImage;
    img7: TImage;
    lbl5: TLabel;
    img2: TImage;
    cxgrdbtblvw1BOLC_BANCO: TcxGridDBColumn;
    cxgrdbtblvw1BOLC_BANCO_NOME: TcxGridDBColumn;
    cxgrdbtblvw1BOLC_CEDENTE_AGENCIA: TcxGridDBColumn;
    cxgrdbtblvw1BOLC_CEDENTE_CONTA: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView1BOL_CARTEIRA: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView1BOLC_BANCO: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView1BOLC_BANCO_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView1AGENCIA: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView1CONTA: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView1BOL_SELECIONADO: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView1REC_CLIENTE: TcxGridDBColumn;
    pnlTituloItens: TPanel;
    lbl57: TLabel;
    lbl60: TLabel;
    Label1: TLabel;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    edtDataFinal: TJvDateEdit;
    edtDataInicial: TJvDateEdit;
    btnFiltrar: TBitBtn;
    cxgrdbtblvw1BLTR_NR_REMESSA: TcxGridDBColumn;
    btnConfEnvio: TcxButton;
    btnCancelarRemessa: TcxButton;
    btnGerarRemessa: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnGerarRemessaClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnCancelarRemessaClick(Sender: TObject);
    procedure btnConfEnvioClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure AjustarControleTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  FrmManBoletoRemessa: TFrmManBoletoRemessa;
  vHint: THintWindow;
implementation

{$R *.dfm}

uses UClassBoleto, UClassGlobal, UDMBoleto;

procedure TFrmManBoletoRemessa.AjustarControleTela(pSituacao: string);
begin
  // Habilitar botões
  btnConfirmar.Visible := False;
  btnCancelar.Visible  := False;
  btnFechar.Visible    := True;
  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    btnGerarRemessa.Visible := True;
    btnGerarRemessa.Enabled := True;
    btnConfEnvio.Visible := False;
    btnConfEnvio.Enabled := False;
    btnCancelarRemessa.Visible := False;
    btnCancelarRemessa.Enabled := False;
  end
  else
  begin
    btnGerarRemessa.Visible    := pgcManutencao.ActivePageIndex = tsDadosPrincipais.PageIndex;
    btnGerarRemessa.Enabled    := pgcManutencao.ActivePageIndex = tsDadosPrincipais.PageIndex;
    btnConfEnvio.Visible       := pgcManutencao.ActivePageIndex = tsArquivosGerados.PageIndex;
    btnConfEnvio.Enabled       := pgcManutencao.ActivePageIndex = tsArquivosGerados.PageIndex;
    btnCancelarRemessa.Visible := pgcManutencao.ActivePageIndex = tsArquivosGerados.PageIndex;
    btnCancelarRemessa.Enabled := pgcManutencao.ActivePageIndex = tsArquivosGerados.PageIndex;
  end;
end;

procedure TFrmManBoletoRemessa.btnCancelarRemessaClick(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Tem certeza que deseja cancelar o envio da remessa?', mtConfirmation, mbYesNo, 0) = mrYes ) then
  begin
    // Configurar Componente
    UClassBoleto.ConfigurarComponenteACBrBoleto();
    UClassBoleto.CancelarRemessa(DMBoleto.fdqryLISTA_REMESSA_BOLETOBLTR_ID.AsInteger);
    MessageDlg('Remessa cancelada com Sucesso!', mtInformation, [mbOK], 0);
    UClassBoleto.AbrirQueryBoletoSemRemessa(edtDataInicial.Date, edtDataFinal.Date);
    UClassBoleto.AbrirQueryRemessa;
  end;
end;

procedure TFrmManBoletoRemessa.btnConfEnvioClick(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Tem certeza que deseja confirmar o envio da remessa?', mtConfirmation, mbYesNo, 0) = mrYes ) then
  begin
    UClassBoleto.AtualizarStatusBoletosRemessa(DMBoleto.fdqryLISTA_REMESSA_BOLETOBLTR_ID.AsInteger, 'E');
    UClassBoleto.AtualizarStatusRemessa(DMBoleto.fdqryLISTA_REMESSA_BOLETOBLTR_ID.AsInteger, 'E');
    MessageDlg('Remessa enviada com Sucesso!', mtInformation, [mbOK], 0);
    UClassBoleto.AbrirQueryRemessa;
  end;
end;

procedure TFrmManBoletoRemessa.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBoleto.SelecionarBoletosSemRemessa('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoRemessa.btnFecharClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManBoletoRemessa.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    // Abrir Boletos sem remessa
    UClassBoleto.AbrirQueryBoletoSemRemessa(edtDataInicial.Date, edtDataFinal.Date);
    // abrir Query de Remessas
    UClassBoleto.AbrirQueryRemessa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end
end;

procedure TFrmManBoletoRemessa.btnGerarRemessaClick(Sender: TObject);
begin
  inherited;
  // Percorrer todos os boletos sem remessa
  try
    vHint := TGlobal.GetInstance.MensagemAviso('GERANDO REMESSA...', 1000);
    try
      UClassBoleto.GerarRemessa;
      // abrir Query de Remessas
      UClassBoleto.AbrirQueryBoletoSemRemessa(edtDataInicial.Date, edtDataFinal.Date);
      // abrir Query de Remessas
      UClassBoleto.AbrirQueryRemessa;
    finally
      FreeAndNil(vHint);
    end;
    MessageDlg('Remessa gerada com Sucesso!', mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoRemessa.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBoleto.SelecionarBoletosSemRemessa('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoRemessa.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  try
    UClassBoleto.SelecionarBoletosSemRemessa('N');
    UClassBoleto.FecharQueryBoletoConf();
    UClassBoleto.FecharQueryBoletoSemRemessa;
    UClassBoleto.FecharQueryRemessa;
    cxgrdbtblvwCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoRemessa.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
  begin
    btnFiltrar.Click;
  end;
end;

procedure TFrmManBoletoRemessa.FormShow(Sender: TObject);
var
  vAberturaConf: TParametro;
begin
  inherited;
  cxgrdbtblvwCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  edtDataFinal.Date := getDate;
  try
    vAberturaConf.pInteger01 := UClassBoleto.RetornarConfiguracaoPadrao();
    UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
    // Abrir Boletos sem remessa
    UClassBoleto.AbrirQueryBoletoSemRemessa(0, getDate);
    // abrir Query de Remessas
    UClassBoleto.AbrirQueryRemessa;
    UClassBoleto.SelecionarBoletosSemRemessa('S');


    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoRemessa.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  AjustarControleTela('');
end;

end.

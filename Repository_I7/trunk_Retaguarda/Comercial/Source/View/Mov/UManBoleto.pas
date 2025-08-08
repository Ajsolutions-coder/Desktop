unit UManBoleto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,  cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles,  cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxImageComboBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls,
  Vcl.ComCtrls, Vcl.StdCtrls, cxContainer, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls, dxSkinsForm, cxTextEdit, cxDBEdit, cxCheckBox, Vcl.Buttons,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ImgList, dxGDIPlusClasses,
  JvExStdCtrls, JvCombobox, JvBaseDlg, JvSelectDirectory, ShellAPI, IdContext,
  Vcl.Menus, JvDBCombobox, cxGridExportLink, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPSCore, dxPScxCommon, dxPScxEditorProducers,
  dxPScxExtEditorProducers, IniFiles, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter;

 const

   wm_IconMessage = wm_User;
type
  TFrmManBoleto = class(TForm)
    pnlPrincipal: TPanel;
    pgcPrincipal: TPageControl;
    tsBoletos: TTabSheet;
    tsConfigurações: TTabSheet;
    pnlBoletos: TPanel;
    grpFiltros: TGroupBox;
    pnlControles: TPanel;
    grpBoletos: TGroupBox;
    cxgrdBoletos: TcxGrid;
    cxgrdBoletosDBTableView1: TcxGridDBTableView;
    cxgrdBoletosLevel1: TcxGridLevel;
    pnlConfiguracao: TPanel;
    cxgrdBoletosDBTableView1BOL_SELECIONADO: TcxGridDBColumn;
    cxgrdBoletosDBTableView1BOL_IMPRESSO: TcxGridDBColumn;
    cxgrdBoletosDBTableView1BOL_DOCUMENTO: TcxGridDBColumn;
    cxgrdBoletosDBTableView1BOL_DT_DOCUMENTO: TcxGridDBColumn;
    cxgrdBoletosDBTableView1BOL_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdBoletosDBTableView1BOL_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdBoletosDBTableView1BOL_NOSSO_NUMERO: TcxGridDBColumn;
    cxgrdBoletosDBTableView1BOL_VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdBoletosDBTableView1BOL_SACADO_NOME: TcxGridDBColumn;
    cxgrdBoletosDBTableView1BOL_SACADO_CNPJ_CPF: TcxGridDBColumn;
    cxgrdBoletosDBTableView1BOL_VALOR_ABATIMENTO: TcxGridDBColumn;
    cxgrdBoletosDBTableView1BOL_VALOR_MORA_JUROS: TcxGridDBColumn;
    cxgrdBoletosDBTableView1BOL_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdBoletosDBTableView1BOLC_BANCO: TcxGridDBColumn;
    cxgrdBoletosDBTableView1BOLC_BANCO_NOME: TcxGridDBColumn;
    cxgrdBoletosDBTableView1BOLC_CEDENTE_NOME: TcxGridDBColumn;
    cxgrdBoletosDBTableView1AGENCIA: TcxGridDBColumn;
    cxgrdBoletosDBTableView1CONTA: TcxGridDBColumn;
    cxgrdBoletosDBTableView1BOL_RECEBIMENTO: TcxGridDBColumn;
    grpCedente: TGroupBox;
    Label2: TLabel;
    Label4: TLabel;
    dbedtBOLC_CEDENTE_NOME: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_CNPJ_CPF: TcxDBTextEdit;
    dxskncntrlr1: TdxSkinController;
    Label1: TLabel;
    dbedtBOLC_CEDENTE_COD: TcxDBTextEdit;
    Label3: TLabel;
    dbedtBOLC_BANCO: TcxDBTextEdit;
    Label5: TLabel;
    dbedtBOLC_BANCO_NOME: TcxDBTextEdit;
    Label12: TLabel;
    dbedtBOLC_CARTEIRA: TcxDBTextEdit;
    Label13: TLabel;
    dbedtBOLC_CEDENTE_AGENCIA: TcxDBTextEdit;
    Label14: TLabel;
    dbedtBOLC_CEDENTE_CONTA: TcxDBTextEdit;
    Label15: TLabel;
    dbedtBOLC_CEDENTE_CONVENIO: TcxDBTextEdit;
    grpEndereco: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label18: TLabel;
    dbedtBOLC_CEDENTE_ENDERECO: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_COMPL: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_NUMERO: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_BAIRRO: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_CEP: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_CIDADE: TcxDBTextEdit;
    grpCaminhos: TGroupBox;
    Label22: TLabel;
    dbedtBOLC_CAMINHO_REMESSA: TJvDBComboEdit;
    Label16: TLabel;
    dbedtBOLC_CAMINHO_RETORNO: TJvDBComboEdit;
    Label17: TLabel;
    dbedtBOLC_CAMINHO_LOGO: TJvDBComboEdit;
    btnImprimirBoleto: TBitBtn;
    ACBrEnterTab: TACBrEnterTab;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    ApplicationEvents: TApplicationEvents;
    grpLegendaCores: TGroupBox;
    Label19: TLabel;
    lblAberto: TLabel;
    img4: TImage;
    ilImpresso: TImageList;
    grpDataEmissao: TGroupBox;
    Label20: TLabel;
    Label21: TLabel;
    edtDtDocIni: TJvDateEdit;
    edtDtDocFinal: TJvDateEdit;
    grpDataVencto: TGroupBox;
    Label23: TLabel;
    Label24: TLabel;
    edtDtVencIni: TJvDateEdit;
    edtDtVencFinal: TJvDateEdit;
    Label25: TLabel;
    edtDocumento: TcxTextEdit;
    cbbImpresso: TJvComboBox;
    lbl1: TLabel;
    btnFiltrar: TBitBtn;
    dbedtBOLC_CEDENTE_UF: TcxDBTextEdit;
    JvSelectDirectory1: TJvSelectDirectory;
    imgVermelha: TImage;
    btnSair: TBitBtn;
    pmTray: TPopupMenu;
    Restaurar1: TMenuItem;
    Ocultar1: TMenuItem;
    N1: TMenuItem;
    EncerrarMonitor1: TMenuItem;
    tmr1: TTimer;
    cxgrdbclmnBoletosDBTableView1BOL_PARCELA: TcxGridDBColumn;
    lbl2: TLabel;
    dbedtBOLC_ESPECIE_DOC: TcxDBTextEdit;
    lbl3: TLabel;
    dbcbbBOLC_VISUALIZAR: TJvDBComboBox;
    pnl1: TPanel;
    btnAlterar: TBitBtn;
    btnGravar: TBitBtn;
    btnCancelar: TBitBtn;
    lbl4: TLabel;
    dbedtBOLC_CEDENTE_AGENCIA_DIG: TcxDBTextEdit;
    lbl5: TLabel;
    dbedtBOLC_CEDENTE_CONTA_DIG: TcxDBTextEdit;
    btnMinimizar: TBitBtn;
    lbl6: TLabel;
    dbcbbBOLC_TIPO: TJvDBComboBox;
    tsRetorno: TTabSheet;
    pnl2: TPanel;
    grp1: TGroupBox;
    pnl3: TPanel;
    btnImprimirRetorno: TBitBtn;
    grp5: TGroupBox;
    cxgrdRetorno: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    btnAbrirArquivoRetorno: TBitBtn;
    edtArquivoRetorno: TcxTextEdit;
    dlgOpen: TOpenDialog;
    cxgrdbclmnGridDBTableView1RET_ID: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1RET_NOSSO_NUMERO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1RET_VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1RET_VALOR_RECEBIDO: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxgrdbclmnGridDBTableView1RET_DT_PROCESSAMENTO: TcxGridDBColumn;
    btnSair2: TBitBtn;
    btnMinimizar2: TBitBtn;
    lbl7: TLabel;
    cbbIniciar: TJvComboBox;
    procedure btnImprimirBoletoClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure dbedtBOLC_CAMINHO_REMESSAButtonClick(Sender: TObject);
    procedure dbedtBOLC_CAMINHO_RETORNOButtonClick(Sender: TObject);
    procedure dbedtBOLC_CAMINHO_LOGOButtonClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure Restaurar1Click(Sender: TObject);
    procedure Ocultar1Click(Sender: TObject);
    procedure IconTray (var Msg: TMessage);
    message wm_IconMessage;
    procedure FormDestroy(Sender: TObject);
    procedure tmr1Timer(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnMinimizarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSairClick(Sender: TObject);
    procedure EncerrarMonitor1Click(Sender: TObject);
    procedure btnAbrirArquivoRetornoClick(Sender: TObject);
    procedure btnImprimirRetornoClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
    nid: TNotifyIconData;
    Conexao : TIdContext ;

  end;

var
  FrmManBoleto: TFrmManBoleto;
  vDocumento, vImpresso: string;
  vDataDocIni, vDataDocFinal, vDataVencIni, vDataVencFinal: TDate;
  mensagem : string;

implementation

{$R *.dfm}

uses UDMBoleto, UClassBoleto, UClassGlobal, UDMBase;

procedure TFrmManBoleto.btnAbrirArquivoRetornoClick(Sender: TObject);
begin
  if (DMBoleto.fdmtbRETORNO.RecordCount > 0) then
    DMBoleto.fdmtbRETORNO.EmptyDataSet;
  dlgOpen.InitialDir := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_RETORNO.AsString;
  dlgOpen.Title := 'Selecione o Arquivo de Retorno para ser processado';
  dlgOpen.DefaultExt := '*.ret';
  dlgOpen.Filter := 'Arquivos RETORNO (*.ret)|*.ret|';
  if dlgOpen.Execute then
   begin
     edtArquivoRetorno.Text := dlgOpen.FileName;
     try
       if (ExtractFileDir(dlgOpen.FileName)) <> DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_RETORNO.AsString then
         raise Exception.Create('Arquivo selecionado deve estar dentro do CAMINHO DE RETORNO informado nas Configurações - VERIFIQUE');
       UClassBoleto.ProcessarRetorno(ExtractFileName(dlgOpen.FileName));
       DMBoleto.fdmtbRETORNO.Open;
       UClassBoleto.MoverArquivoRetornoLidos(dlgOpen.FileName);
     except
       on E : Exception do
       begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
       end;
     end;
   end;
end;

procedure TFrmManBoleto.btnAlterarClick(Sender: TObject);
begin
  pgcPrincipal.ActivePage := tsConfigurações;
  // Parar Timer
  tmr1.Enabled := False;
  // habilitar edição dos Campos
  grpCedente.Enabled := True;
  grpEndereco.Enabled := True;
  grpCaminhos.Enabled := True;
  btnAlterar.Enabled := False;
  btnGravar.Enabled := True;
  btnCancelar.Enabled := True;
  // Incluir ou alterar Configurações
  UClassBoleto.IcluirOuAlterarConf;
  //dbedtBOLC_CEDENTE_NOME.SetFocus;
end;

procedure TFrmManBoleto.btnGravarClick(Sender: TObject);
var
  vIniciar: string;
begin
  pgcPrincipal.ActivePage := tsConfigurações;
  try
    if (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);
    // desabilitar edição dos Campos
    grpCedente.Enabled  := False;
    grpEndereco.Enabled := False;
    grpCaminhos.Enabled := False;
    btnAlterar.Enabled  := True;
    btnGravar.Enabled   := False;
    btnCancelar.Enabled := False;

    if (cbbIniciar.ItemIndex = 0) then
      vIniciar := 'NORMAL'
    else
    if (cbbIniciar.ItemIndex = 1) then
      vIniciar := 'SERVIDOR';

    // Gravar alterações
    UClassBoleto.GravarConf(vIniciar);
    UClassBoleto.AbrirQueryListaBoletos(vDocumento, vImpresso, EmptyStr, 0, vDataDocIni, vDataDocFinal, vDataVencIni, vDataVencFinal);
    // Habilitar Timer se estiver configurado
    tmr1.Enabled := (DMBoleto.fdqryTB_BOLETO_CONF.RecordCount > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBoleto.fdqryTB_BOLETO_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoleto.btnCancelarClick(Sender: TObject);
begin
  pgcPrincipal.ActivePage := tsConfigurações;
  // desabilitar edição dos Campos
  grpCedente.Enabled  := False;
  grpEndereco.Enabled := False;
  grpCaminhos.Enabled := False;
  btnAlterar.Enabled  := True;
  btnGravar.Enabled   := False;
  btnCancelar.Enabled := False;
  // Gravar alterações
  UClassBoleto.CancelarConf;
  // Habilitar Timer se estiver configurado
  tmr1.Enabled := (DMBoleto.fdqryTB_BOLETO_CONF.RecordCount > 0);

end;

procedure TFrmManBoleto.btnFiltrarClick(Sender: TObject);
begin
  try
    UClassBoleto.MarcarBoletos('N');
    PreencherFiltros();
    if (edtDtDocFinal.Date < edtDtDocIni.Date) then
    begin
      edtDtDocFinal.SetFocus;
      raise Exception.Create('Data Documento Final não pode ser menor que a Data Documento Inicial - VERIFIQUE!!!');
    end;
    if (edtDtVencFinal.Date < edtDtVencIni.Date) then
    begin
      edtDtVencFinal.SetFocus;
      raise Exception.Create('Data Vencimento Final não pode ser menor que a Data Vencimento Inicial - VERIFIQUE!!!');
    end;
    UClassBoleto.AbrirQueryListaBoletos(vDocumento, vImpresso, EmptyStr, 0, vDataDocIni, vDataDocFinal, vDataVencIni, vDataVencFinal);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoleto.btnImprimirBoletoClick(Sender: TObject);
begin
  try
    // Configurar Componente
    UClassBoleto.ConfigurarComponenteACBrBoleto();
    UClassBoleto.ImprimirBoletosSelecionados;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoleto.btnImprimirRetornoClick(Sender: TObject);
begin
  dxComponentPrinter1Link1.Preview();
end;

procedure TFrmManBoleto.btnMinimizarClick(Sender: TObject);
begin
  Ocultar1Click(sender);
end;

procedure TFrmManBoleto.btnSairClick(Sender: TObject);
begin
  if (MessageDlg('Tem certeza que deseja sair da Emissão de Boletos?', mtConfirmation, mbYesNo, 0) = mrYes) then
  begin
    Self.Close;
  end;
end;

procedure TFrmManBoleto.dbedtBOLC_CAMINHO_REMESSAButtonClick(Sender: TObject);
begin
  DMBoleto.fdqryTB_BOLETO_CONF.Edit;
  JvSelectDirectory1.InitialDir := ExtractFileDir(application.ExeName);
  if (JvSelectDirectory1.Execute) then
    DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_REMESSA.AsString :=  JvSelectDirectory1.Directory;
  if (DMBoleto.fdqryTB_BOLETO_CONF.State in [dsEdit]) then
    DMBoleto.fdqryTB_BOLETO_CONF.Post;
end;

procedure TFrmManBoleto.dbedtBOLC_CAMINHO_RETORNOButtonClick(Sender: TObject);
begin
  DMBoleto.fdqryTB_BOLETO_CONF.Edit;
  JvSelectDirectory1.InitialDir := ExtractFileDir(application.ExeName);
  if (JvSelectDirectory1.Execute) then
    DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_RETORNO.AsString :=  JvSelectDirectory1.Directory;
  if (DMBoleto.fdqryTB_BOLETO_CONF.State in [dsEdit]) then
    DMBoleto.fdqryTB_BOLETO_CONF.Post;
end;

procedure TFrmManBoleto.EncerrarMonitor1Click(Sender: TObject);
begin
  btnSairClick(Sender);
end;

procedure TFrmManBoleto.dbedtBOLC_CAMINHO_LOGOButtonClick(Sender: TObject);
begin
  DMBoleto.fdqryTB_BOLETO_CONF.Edit;
  JvSelectDirectory1.InitialDir := ExtractFileDir(application.ExeName);
  if (JvSelectDirectory1.Execute) then
    DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_LOGO.AsString :=  JvSelectDirectory1.Directory;
  if (DMBoleto.fdqryTB_BOLETO_CONF.State in [dsEdit]) then
    DMBoleto.fdqryTB_BOLETO_CONF.Post;
end;

procedure TFrmManBoleto.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (DMBoleto.fdqryLISTA_BOLETO.Active) then
  begin
    UClassBoleto.MarcarBoletos('N');
    UClassBoleto.FecharQueryListaBoletos;
  end;
  UClassBoleto.FecharQueryBoletoConf;
  Application.Terminate;
end;

procedure TFrmManBoleto.FormCreate(Sender: TObject);
begin
  { Criando TrayIcon, e copiando Icone do Form }
  Icon.Handle := LoadIcon (HInstance, 'MAINICON');
  nid.cbSize := sizeof (nid);
  nid.wnd := Handle;
  nid.uID := 1; // Identificador do ícone
  nid.uCallBAckMessage := wm_IconMessage;
  nid.hIcon := Icon.Handle;
  nid.szTip := 'Boletos';
  nid.uFlags := nif_Message or
  nif_Icon or nif_Tip;
  Shell_NotifyIcon (NIM_ADD, @nid);

  Application.OnMinimize         := Ocultar1Click ;
  Application.OnRestore          := Restaurar1Click ;
  Application.HintHidePause      := 5000 ;

  PreencherFiltros;
  UClassBoleto.AbrirQueryBoletoConf;
  DMBoleto.fdqryTB_BOLETO_CONF.FetchAll;
  // Se query de Configuração estiver vazia Coloca em inclusão e Abre Form
  if (DMBoleto.fdqryTB_BOLETO_CONF.RecordCount = 0) then
  begin
    Application.ShowMainForm := True;
    pgcPrincipal.ActivePage := tsConfigurações;
    btnAlterarClick(sender);
    cbbIniciar.ItemIndex := 0;
  end
  else
  begin
    Application.ShowMainForm := True;
    pgcPrincipal.ActivePage := tsBoletos;
    cbbIniciar.ItemIndex := 0;
    UClassBoleto.AbrirQueryListaBoletos(vDocumento, vImpresso, EmptyStr, 0, vDataDocIni, vDataDocFinal, vDataVencIni, vDataVencFinal);
    UClassBoleto.MarcarBoletos('N');
    tmr1.Enabled := True ;
    grpCedente.Enabled  := False;
    grpEndereco.Enabled := False;
    grpCaminhos.Enabled := False;
    btnAlterar.Enabled  := True;
    btnGravar.Enabled   := False;
    btnCancelar.Enabled := False;
  end;
end;

procedure TFrmManBoleto.FormDestroy(Sender: TObject);
begin
  nid.uFlags := 0;
  Shell_NotifyIcon (NIM_DELETE, @nid);
end;

procedure TFrmManBoleto.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (pgcPrincipal.ActivePage = tsBoletos) then
  begin
    if (Key = VK_F1) then
      btnFiltrar.Click
    else
    if (Key = VK_F8) then
      btnImprimirBoleto.Click
    else
    if (Key = VK_F10) then
      btnMinimizar.Click
    else
    if (Key = VK_ESCAPE) then
      btnSair.Click;
  end
  else
  if (pgcPrincipal.ActivePage = tsRetorno) then
  begin
    if (Key = VK_F8) then
      btnImprimirRetorno.Click
    else
    if (Key = VK_F10) then
      btnMinimizar2.Click
    else
    if (Key = VK_ESCAPE) then
      btnSair2.Click;
  end
  else
  if (pgcPrincipal.ActivePage = tsConfigurações) then
  begin
    if (Key = VK_F3) and (btnAlterar.Enabled) then
      btnAlterar.Click
    else
    if (Key = VK_F12) and (btnGravar.Enabled) then
      btnGravar.Click
    else
    if (Key = VK_ESCAPE) and (btnCancelar.Enabled) then
      btnCancelar.Click;
  end;
end;

procedure TFrmManBoleto.IconTray(var Msg: TMessage);
var
  Pt: TPoint;
begin
 if Msg.lParam = WM_RBUTTONDOWN then
  begin
     GetCursorPos (Pt);
     pmTray.Popup (Pt.x, Pt.y);
  end
 else if Msg.lParam = WM_LBUTTONDBLCLK then
  if Visible then
    Ocultar1.Click
  else
   Restaurar1.Click;
end;

procedure TFrmManBoleto.Ocultar1Click(Sender: TObject);
begin
  Visible := false ;
  Application.ShowMainForm := false ;

  Application.ProcessMessages ;
end;

procedure TFrmManBoleto.PreencherFiltros;
begin
  vDataDocIni    := edtDtDocIni.Date;
  vDataDocFinal  := edtDtDocFinal.Date;
  vDataVencIni   := edtDtVencIni.Date;
  vDataVencFinal := edtDtVencFinal.Date;
  vDocumento := edtDocumento.Text;
  case cbbImpresso.ItemIndex of
    0: vImpresso := 'N';
    1: vImpresso := 'S';
    2: vImpresso := EmptyStr;
  end;
end;

procedure TFrmManBoleto.Restaurar1Click(Sender: TObject);
begin
  Application.ShowMainForm := true ;
  Visible := true ;
  Application.Restore ;
  Application.BringToFront ;
  Application.ProcessMessages ;
end;

procedure TFrmManBoleto.tmr1Timer(Sender: TObject);
var
  vArqBoleto: string;
begin
  // Verificar TXT
  vArqBoleto := ExtractFilePath(Application.ExeName)+ 'Boletos.INI';
  if (FileExists(vArqBoleto)) then
  begin
//    UClassBoleto.IncluirBoleto(vArqBoleto);
    DeleteFile(vArqBoleto);
    Sleep(1000);
    DMBoleto.fdqryLISTA_BOLETO.Refresh;
    btnImprimirBoletoClick(Sender);
    UClassBoleto.MarcarBoletos('N');
  end;
end;

function TFrmManBoleto.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME CEDENTE', dbedtBOLC_CEDENTE_NOME.Text)) then
  begin
    pgcPrincipal.ActivePage := tsConfigurações;
    dbedtBOLC_CEDENTE_NOME.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CNPJ / CPF', dbedtBOLC_CEDENTE_CNPJ_CPF.Text)) then
  begin
    pgcPrincipal.ActivePage := tsConfigurações;
    dbedtBOLC_CEDENTE_CNPJ_CPF.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO CEDENTE', dbedtBOLC_CEDENTE_COD.Text)) then
  begin
    pgcPrincipal.ActivePage := tsConfigurações;
    dbedtBOLC_CEDENTE_COD.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓD BANCO', dbedtBOLC_BANCO.Text)) then
  begin
    pgcPrincipal.ActivePage := tsConfigurações;
    dbedtBOLC_BANCO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'BANCO', dbedtBOLC_BANCO_NOME.Text)) then
  begin
    pgcPrincipal.ActivePage := tsConfigurações;
    dbedtBOLC_BANCO_NOME.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONVENIO', dbedtBOLC_CEDENTE_CONVENIO.Text)) then
  begin
    pgcPrincipal.ActivePage := tsConfigurações;
    dbedtBOLC_CEDENTE_CONVENIO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'AGÊNCIA', dbedtBOLC_CEDENTE_AGENCIA.Text)) then
  begin
    pgcPrincipal.ActivePage := tsConfigurações;
    dbedtBOLC_CEDENTE_CONVENIO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DIG. AGÊNCIA', dbedtBOLC_CEDENTE_AGENCIA_DIG.Text)) then
  begin
    pgcPrincipal.ActivePage := tsConfigurações;
    dbedtBOLC_CEDENTE_AGENCIA_DIG.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONTA', dbedtBOLC_CEDENTE_CONTA.Text)) then
  begin
    pgcPrincipal.ActivePage := tsConfigurações;
    dbedtBOLC_CEDENTE_CONTA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DIG. CONTA', dbedtBOLC_CEDENTE_CONTA_DIG.Text)) then
  begin
    pgcPrincipal.ActivePage := tsConfigurações;
    dbedtBOLC_CEDENTE_CONTA_DIG.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CARTEIRA', dbedtBOLC_CARTEIRA.Text)) then
  begin
    pgcPrincipal.ActivePage := tsConfigurações;
    dbedtBOLC_CARTEIRA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ESP. DOC.', dbedtBOLC_ESPECIE_DOC.Text)) then
  begin
    pgcPrincipal.ActivePage := tsConfigurações;
    dbedtBOLC_ESPECIE_DOC.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CAMINHO LOGOTIPO.', dbedtBOLC_CAMINHO_LOGO.Text)) then
  begin
    pgcPrincipal.ActivePage := tsConfigurações;
    dbedtBOLC_CAMINHO_LOGO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.

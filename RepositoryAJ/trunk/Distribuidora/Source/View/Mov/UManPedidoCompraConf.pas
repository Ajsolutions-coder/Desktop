unit UManPedidoCompraConf;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls,
  Vcl.ExtCtrls,
  cxContainer, cxDBEdit,
  Data.DB,
  cxGridLevel, cxGridDBTableView,
  cxGrid, JvDBControls,
  JvSelectDirectory, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, JvBaseDlg,
  dxGDIPlusClasses, cxGridCustomTableView, cxGridTableView, cxGridCustomView,
  Vcl.Mask, JvExMask, JvToolEdit, cxMemo, cxTextEdit, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.Buttons, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter, Vcl.ExtDlgs, JvExStdCtrls, JvCombobox, JvDBCombobox, cxCheckBox,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations, cxButtons,
  dxBarBuiltInMenu, cxPC;

type
  TFrmManPedidoCompraConf = class(TFrmManPadrao)
    pnlConf: TPanel;
    grpHost: TGroupBox;
    lbl1: TLabel;
    lbl3: TLabel;
    dbedtPDCC_HOST: TcxDBTextEdit;
    dbedtPDCC_PORTA: TcxDBTextEdit;
    grpDestinatario: TGroupBox;
    lbl5: TLabel;
    lbl9: TLabel;
    dbedtPDCC_EMAIL_MATRIZ: TcxDBTextEdit;
    dbedtPDCC_EMAIL_FILIAL: TcxDBTextEdit;
    lbl2: TLabel;
    dbedtPDCC_TIMEOUT: TcxDBTextEdit;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    lbl4: TLabel;
    grpRemetente: TGroupBox;
    lbl8: TLabel;
    lbl10: TLabel;
    dbedtPDCC_EMAIL: TcxDBTextEdit;
    dbedtPDCC_SENHA: TcxDBTextEdit;
    pnlDireito: TPanel;
    grpEmail: TGroupBox;
    lbl7: TLabel;
    lbl6: TLabel;
    dbedtPDCC_ASSUNTO: TcxDBTextEdit;
    dbmmoPDCC_MENSAGEM: TcxDBMemo;
    grp1: TGroupBox;
    lbl11: TLabel;
    dbedtPDCC_CAMINHO_PEDIDO_ENVIADO: TJvDBComboEdit;
    JvSelectDirectory: TJvSelectDirectory;
    tsCaminhoArquivo: TTabSheet;
    Panel1: TPanel;
    dlgOpenPicPicture: TOpenPictureDialog;
    pnl2: TPanel;
    grpImpressaoConfig: TGroupBox;
    lbl12: TLabel;
    dbcbbPDCC_ALTERAR_PRECO_UNITARIO: TJvDBComboBox;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    JvDBComboBox1: TJvDBComboBox;
    grpMostrar: TGroupBox;
    Label5: TLabel;
    dbcbbPDCC_MOSTRAR_ABERTAS: TJvDBComboBox;
    chckPDCC_EMAIL_SSL: TcxDBCheckBox;
    chckPDCC_EMAIL_TSL: TcxDBCheckBox;
    chckPDCC_REPETIR_PRODUTO: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtPDCC_CAMINHO_PEDIDO_ENVIADOButtonClick(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela();
  public
    { Public declarations }
  end;

var
  FrmManPedidoCompraConf: TFrmManPedidoCompraConf;

implementation

{$R *.dfm}

uses UDMPedidoCompra, UClassPedidoCompra, UClassGlobal,
  UClassAuditoria;

procedure TFrmManPedidoCompraConf.AjustarControlesTela();
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  dbedtPDCC_HOST.SetFocus;
end;

procedure TFrmManPedidoCompraConf.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_CAMINHO_ARQUIVO_IMPRESSAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TFrmManPedidoCompraConf.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração do Pedido de Compra?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassPedidoCompra.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraConf.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if  (MessageDlg('Tem certeza que deseja gravar a Configuração de Pedido de Compra ?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;
    UClassPedidoCompra.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraConf.dbedtPDCC_CAMINHO_PEDIDO_ENVIADOButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory.Execute) then
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_CAMINHO_PEDIDO_ENVIADO.AsString :=  JvSelectDirectory.Directory;
end;

procedure TFrmManPedidoCompraConf.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompra.IniciarCadastroConf();
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

procedure TFrmManPedidoCompraConf.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  try
    if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
    begin
      // Abrir Query Auditoria
      UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_PEDIDO_COMPRA_CONF', DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMPRESA.AsString, DMPedidoCompra.fdtrnsPedidoCompra);
    end
    else
    if (pgcManutencao.ActivePage.Name = 'tsCaminhoArquivo') then
    begin
      dbcbbPDCC_ALTERAR_PRECO_UNITARIO.SetFocus;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManPedidoCompraConf.ValidarCampos(var mensagem: string): Boolean;
begin
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'HOST', DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_HOST.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtPDCC_HOST.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PORTA', DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_PORTA.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtPDCC_PORTA.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIME OUT', DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_TIMEOUT.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtPDCC_TIMEOUT.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'E_MAIL', DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMAIL.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtPDCC_EMAIL.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'SENHA', DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_SENHA.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtPDCC_SENHA.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PASTA PEDIDOS ENVIADOS', DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_CAMINHO_PEDIDO_ENVIADO.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtPDCC_CAMINHO_PEDIDO_ENVIADO.SetFocus;
      Result := False;
      Exit;
    end;
    if (not (DirectoryExists(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_CAMINHO_PEDIDO_ENVIADO.AsString))) then
    begin
      mensagem := 'Pasta de Pedidos Enviados informada não existe - VERIFIQUE';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtPDCC_CAMINHO_PEDIDO_ENVIADO.SetFocus;
      Result := False;
      Exit;
    end;
  end;

  Result := True;
end;

end.

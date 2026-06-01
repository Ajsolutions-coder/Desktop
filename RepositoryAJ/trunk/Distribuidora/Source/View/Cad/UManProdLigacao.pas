unit UManProdLigacao;

interface

uses
  Winapi.Messages, Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  cxContainer, cxTextEdit, cxDBEdit,
  Vcl.StdCtrls,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, UDMProdLigacao,
  JvDBControls, UClassProdLigacao, UClassGlobal,
  Data.DB,
  cxGridLevel,
  cxGridDBTableView, cxGrid, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  dxGDIPlusClasses, cxGridCustomTableView, cxGridTableView, cxGridCustomView,
  Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, dxBarBuiltInMenu, dxDateRanges,
  dxScrollbarAnnotations, cxPC, cxButtons;

type
  TFrmManProdLigacao = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    dbedtPLIG_DESCRICAO: TcxDBTextEdit;
    dbedtPLIG_ID: TcxDBTextEdit;
    dbedtPLIG_PRECO_VENDA: TJvDBCalcEdit;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    btnAlterarItem: TBitBtn;
    grp1: TGroupBox;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1PRD_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_UN_VENDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl4: TLabel;
    cxGrid1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    Label4: TLabel;
    Label5: TLabel;
    Label9: TLabel;
    dbedtPLIG_DT_INI_PROM: TJvDBDateEdit;
    dbedtPLIG_DT_FIM_PROM: TJvDBDateEdit;
    dbedtPLIG_VALOR_PROM: TJvDBCalcEdit;
    cxgrdCadastroDBTableView1PRD_DT_INI_PROM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_DT_FIM_PROM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_VALOR_PROM: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_LUCRO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pgcManutencaoChange(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControletela();
  public
    { Public declarations }
  end;

var
  FrmManProdLigacao: TFrmManProdLigacao;

implementation

{$R *.dfm}

uses UDMAuditoria, UClassAuditoria, UDMBase;

procedure TFrmManProdLigacao.AjustarControletela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlCabecalho.Enabled := (Acao = 'I') or (Acao = 'A');

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

  if ((Acao = 'I') or (Acao = 'A')) then
      dbedtPLIG_DESCRICAO.SetFocus;
end;

procedure TFrmManProdLigacao.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  // Alterar Preço de todos os produtos da ligação
  try
    if (DMProdLigacao.fdqryTB_LIGACAOPLIG_DT_FIM_PROM.AsDateTime < DMProdLigacao.fdqryTB_LIGACAOPLIG_DT_INI_PROM.AsDateTime) then
    begin
      dbedtPLIG_DT_INI_PROM.SetFocus;
      raise Exception.Create('Data Promoção Final não pode ser menor que a Data Promoção Inicial - VERIFIQUE');
    end;
    UClassProdLigacao.AlterarPrecoProdutos;
    DMProdLigacao.fdqryLISTA_PRODUTOS.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdLigacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Ligação de Produtos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassProdLigacao.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdLigacao.fdqryTB_LIGACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdLigacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os produtos de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Ligação de Produtos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProdLigacao.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdLigacao.fdqryTB_LIGACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdLigacao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManProdLigacao.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Prod_Ligacao';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_PROD_LIGACAO', 'plig_empresa');

    UClassProdLigacao.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControletela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdLigacao.fdqryTB_LIGACAO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

procedure TFrmManProdLigacao.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_PROD_LIGACAO', DMProdLigacao.fdqryTB_LIGACAOPLIG_ID.AsString, DMProdLigacao.fdtrnsLigacao);
  end;
end;

function TFrmManProdLigacao.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtPLIG_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPLIG_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.

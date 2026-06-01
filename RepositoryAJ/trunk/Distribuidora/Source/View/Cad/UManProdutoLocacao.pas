unit UManProdutoLocacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxContainer, cxTextEdit, cxDBEdit,
  JvDBCombobox, Data.DB, cxGridLevel, cxGridCustomTableView, cxGridDBTableView,
  cxGrid, Vcl.Mask, JvBaseEdits, JvDBControls, Vcl.ExtDlgs, IniFiles,
  cxDBLookupComboBox,
  UDMProdGrupo, UDMProdMarca, UntPesquisar,
  UManFornecedor, UManProdMarca,
  cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxCheckBox, cxImageComboBox,
  Vcl.ImgList, dxGDIPlusClasses, JvToolEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxGridTableView, cxGridCustomView, cxMemo,
  JvExStdCtrls, JvCombobox, JvExMask, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, System.StrUtils, System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin,
  dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, DateUtils, cxGroupBox, cxRadioGroup, cxGridExportLink,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, Vcl.Menus, cxButtons, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Winapi.ShellAPI, UManProdutoSelecionar, cxCalc,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, System.JSON, dxSkinWXI,
  dxUIAClasses, cxPC;

type
  TFrmManProdutoLocacao = class(TFrmManPadrao)
    dlgPictureProduto: TOpenPictureDialog;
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
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwAuditoria: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn;
    pnlTopo: TPanel;
    pnlTopoEsquerda: TPanel;
    grpDadosProduto: TGroupBox;
    lbl36: TLabel;
    lbl37: TLabel;
    lbl38: TLabel;
    lbl40: TLabel;
    lbl41: TLabel;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    dbcbbPRD_STATUS: TJvDBComboBox;
    dbedtPRD_ID: TcxDBTextEdit;
    cxStyle1: TcxStyle;
    pmOpcoes: TPopupMenu;
    ImprimirDados: TMenuItem;
    Exportar1: TMenuItem;
    ExportarrExcel: TMenuItem;
    ExportarTexto1: TMenuItem;
    ExportarHTML: TMenuItem;
    SalvarGrade1: TMenuItem;
    RestaurarGradeDefault1: TMenuItem;
    ilOpcoes: TcxImageList;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dbedtPRD_PRECO_VENDA: TJvDBCalcEdit;
    lbl44: TLabel;
    pgcImagemCobBarrasPromocao: TPageControl;
    tsImagem: TTabSheet;
    pnlImagem: TPanel;
    pnlFoto: TPanel;
    imgProduto: TImage;
    btnLimparImagem: TBitBtn;
    btnCarregarImagem: TBitBtn;
    grpObservacao: TGroupBox;
    dbmmoPRD_OBSERVACAO: TcxDBMemo;
    dbedtPRD_GRUPO: TJvDBComboEdit;
    btnIncluirGrupo: TSpeedButton;
    btnAlterarGrupo: TSpeedButton;
    edtDescricaoProduto: TcxTextEdit;
    Label19: TLabel;
    btnAlterarMarca: TSpeedButton;
    btnIncluirMarca: TSpeedButton;
    dbedtPRD_MARCA: TJvDBComboEdit;
    Label2: TLabel;
    cxTextEdit1: TcxTextEdit;
    grpEstoque: TGroupBox;
    lbl27: TLabel;
    lbl56: TLabel;
    dbedtESTOQUE_RESERVADO: TcxDBTextEdit;
    edtEstoqueLoja: TJvCalcEdit;
    edtEstoqueDeposito: TJvCalcEdit;
    dbedtESTOQUE_PRODUTO: TcxDBTextEdit;
//    Label4: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCarregarImagemClick(Sender: TObject);
    procedure btnIncluirMarcaClick(Sender: TObject);
    procedure btnAlterarMarcaClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnIncluirGrupoClick(Sender: TObject);
    procedure btnAlterarGrupoClick(Sender: TObject);
    procedure btnLimparImagemClick(Sender: TObject);
    procedure dbcbbPRD_STATUSExit(Sender: TObject);
    procedure cxgrdbtblvwAuditoriaColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure dbedtPRD_DESCRICAOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtPRD_DESCRICAOExit(Sender: TObject);
    procedure dbedtPRD_MARCAButtonClick(Sender: TObject);
    procedure dbedtPRD_GRUPOButtonClick(Sender: TObject);
    procedure dbedtESTOQUE_PRODUTO1ButtonClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela();
    procedure CarregarImagemProduto;

    procedure AbrirProdutoMov(pAcao: String);
  public
    { Public declarations }
  end;

var
  FrmManProdutoLocacao: TFrmManProdutoLocacao;

implementation

{$R *.dfm}

uses UDMProduto, UClassProduto, UClassGlobal, UClassAuditoria, UDMAuditoria,
  UManProdGrupo,  UDMBase, UClassExportaProdutoTXT, UManAcertoEstoque,
  UManProdutoMovimento;

procedure TFrmManProdutoLocacao.AbrirProdutoMov(pAcao: String);
var
  ParametroAberturaRel: TParametro;
begin
  try
    if (DMProduto.fdqryLISTA_PRODUTO_MOV.RecordCount = 0) and (pAcao <> 'I') then
      Exit;

    if (DMProduto.fdqryLISTA_PRODUTO_MOVPRDM_ORIGEM_MOVIMENTO.AsString <> 'MANUAL') then
    begin
      if (pAcao = 'A') then
        raise Exception.Create('Só é possível alterar movimento de origem MANUAL')
      else if (pAcao = 'E') then
        raise Exception.Create('Só é possível excluir movimento de origem MANUAL');
    end;

    try
      ParametroAberturaRel.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
      ParametroAberturaRel.pInteger02 := DMProduto.fdqryLISTA_PRODUTO_MOVPRDM_SEQUENCIA.AsInteger;
      FrmManProdutoMovimento := TFrmManProdutoMovimento.Create(Self, pAcao, ParametroAberturaRel);
      if (FrmManProdutoMovimento.ShowModal = mrOk) then
      begin
        if (pAcao <> 'V') then
        begin
          if (DMProduto.fdqryTB_PRODUTO.State in [dsInsert, dsEdit]) then
            DMProduto.fdqryTB_PRODUTO.Post;
          DMProduto.fdqryTB_PRODUTO.Refresh;
          DMProduto.fdqryTB_PRODUTO.Edit;
        end;
      end;
    finally
      FreeAndNil(FrmManProdutoMovimento);
    end;

    DMProduto.fdqryLISTA_PRODUTO_MOV.Refresh;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoLocacao.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage   := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := True;
  grpDadosProduto.Enabled    := ((Acao = 'I') or (Acao = 'A'));

  if ((Acao = 'A') or (Acao = 'V') or (Acao = 'E')) then
  begin
    if FileExists(TGlobal.GetInstance.EmpcCaminhoFotosProd + '\' + DMProduto.fdqryTB_PRODUTOPRD_FOTO.AsString) then
      CarregarImagemProduto;
  end;

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

  if (Acao = 'I') then
    dbedtPRD_DESCRICAO.SetFocus;

  if (Acao = 'A') then
    dbedtPRD_PRECO_VENDA.SetFocus;
end;

procedure TFrmManProdutoLocacao.btnAlterarGrupoClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdqryTB_PRODUTOPRD_GRUPO.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_GRUPO.AsInteger;
    try
      FrmManProdGrupo := TFrmManProdGrupo.Create(Self, 'A', vAberturaMarca);
      FrmManProdGrupo.ShowModal;
    finally
      FrmManProdGrupo.Release;
    end;
    DMProdGrupo.fdqryLISTA_GRUPO.Refresh;
  finally
    dbedtPRD_GRUPO.SetFocus;
  end;
end;

procedure TFrmManProdutoLocacao.btnAlterarMarcaClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdqryTB_PRODUTOPRD_MARCA.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_MARCA.AsInteger;
    try
      FrmManProdMarca := TFrmManProdMarca.Create(Self, 'A', vAberturaMarca);
      FrmManProdMarca.ShowModal;
    finally
      FrmManProdMarca.Release;
    end;
    DMProdMarca.fdqryLISTA_MARCA.Refresh;
  finally
    dbedtPRD_MARCA.SetFocus;
  end;
end;

procedure TFrmManProdutoLocacao.btnIncluirGrupoClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManProdGrupo := TFrmManProdGrupo.Create(Self, 'I', vAberturaLigacao);
    FrmManProdGrupo.ShowModal;
  finally
    FrmManProdGrupo.Release;
  end;
  // Refresh Grupo Incluído ficar Acessivel no Produto
  DMProdGrupo.fdqryLISTA_GRUPO.Refresh;
end;

procedure TFrmManProdutoLocacao.btnIncluirMarcaClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  vAberturaMarca.pInteger01 := 0;
  try
    FrmManProdMarca := TFrmManProdMarca.Create(Self, 'I', vAberturaMarca);
    FrmManProdMarca.ShowModal;
  finally
    FrmManProdMarca.Release;
  end;
  // Refresh Marca Incluído ficar Acessivel no Produto
  DMProdMarca.fdqryLISTA_MARCA.Refresh;
end;

procedure TFrmManProdutoLocacao.btnLimparImagemClick(Sender: TObject);
begin
  inherited;
  DMProduto.fdqryTB_PRODUTOPRD_FOTO.Clear;
  imgProduto.Picture := nil;
end;

procedure TFrmManProdutoLocacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassProduto.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoLocacao.btnCarregarImagemClick(Sender: TObject);
var
  diretorio: string;
begin
  inherited;
  try
    diretorio := TGlobal.GetInstance.EmpcCaminhoFotosProd;
    if (diretorio = EmptyStr) then
      raise Exception.Create('Caminho das fotos deve ser informado no cadastro de empresa - Verifique');

    if not(DirectoryExists(diretorio)) then
      raise Exception.Create('Caminho das fotos informado não é válido - Verifique');

    if dlgPictureProduto.Execute then
    begin
      imgProduto.Picture.LoadFromFile(dlgPictureProduto.FileName);
      diretorio := diretorio + '\' + DMProduto.fdqryTB_PRODUTOPRD_ID.AsString +  ExtractFileExt(dlgPictureProduto.FileName);
      imgProduto.Picture.SaveToFile(diretorio);
      DMProduto.fdqryTB_PRODUTOPRD_FOTO.AsString := DMProduto.fdqryTB_PRODUTOPRD_ID.AsString + ExtractFileExt(dlgPictureProduto.FileName);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoLocacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString <> 'I') and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Produtos?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;

    UClassProduto.FinalizarCadastro('CON', Acao, 0, 0);
    ModalResult := mrOk;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoLocacao.CarregarImagemProduto;
var
  vArqImagem: String;
begin
  try
    vArqImagem := TGlobal.GetInstance.EmpcCaminhoFotosProd + '\' + DMProduto.fdqryTB_PRODUTOPRD_FOTO.AsString;
    imgProduto.Picture.LoadFromFile(vArqImagem);
  except
  end;
end;

procedure TFrmManProdutoLocacao.cxgrdbtblvwAuditoriaColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  cxgrdbtblvwAuditoria.DataController.DataModeController.GridMode := False;
end;

procedure TFrmManProdutoLocacao.dbcbbPRD_STATUSExit(Sender: TObject);
begin
  inherited;
  UClassProduto.AtualizarStatusProduto(Acao);
end;

procedure TFrmManProdutoLocacao.dbedtPRD_GRUPOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMProduto.fdqryTB_PRODUTOPRD_GRUPO.AsInteger := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsInteger;
      dbedtPRD_GRUPO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManProdutoLocacao.dbedtESTOQUE_PRODUTO1ButtonClick(
  Sender: TObject);
begin
  inherited;
  AbrirProdutoMov('I');
end;

procedure TFrmManProdutoLocacao.dbedtPRD_DESCRICAOExit(Sender: TObject);
begin
  inherited;
  if (ParametroAbertura.pString10 = 'D') then
    dbedtPRD_PRECO_VENDA.SetFocus;
end;

procedure TFrmManProdutoLocacao.dbedtPRD_DESCRICAOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManProdutoLocacao.dbedtPRD_MARCAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMProduto.fdqryTB_PRODUTOPRD_MARCA.AsInteger := DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsInteger;
      dbedtPRD_MARCA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManProdutoLocacao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassProduto.FecharQueryMovSetor;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManProdutoLocacao.FormShow(Sender: TObject);
var
  vCodigoProduto: integer;
  vTexto: String;
  vProduto: Tproduto;
begin
  vAction := 'act_Cad_Produto_Locacao';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_PRODUTO', 'prd_empresa');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;

    if (TGlobal.GetInstance.EmpcInformarCodProduto = 'S') and (Acao = 'I') then
  begin
    vTexto := EmptyStr;
    if (inputQuery('Código Produto', 'Informe o Código', vTexto)) then
      vCodigoProduto := StrToIntDef(vTexto, 0)
    else
    begin
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
      Exit;
    end;

    if not(vCodigoProduto > 0) then
    begin
      MessageDlg('Código não é valido.', mtWarning, [mbOk], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
      Exit;
    end;
    vProduto := UClassProduto.RetornarDadosProduto(vCodigoProduto);
    try
      if (vProduto.PrdID > 0) then
      begin
        MessageDlg('Já existem produto com código informado.', mtWarning, [mbOk], 0);
        podeFechar := True;
        PostMessage(Self.Handle, WM_CLOSE, 0, 0);
        Exit;
      end;
    finally
      FreeAndNil(vProduto);
    end;
    ParametroAbertura.pInteger01 := vCodigoProduto;
  end;

  try
    UClassProduto.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
    AjustarControlesTela;

    //Produto está sendo duplicado
    if (ParametroAbertura.pString10 = 'D') then
      dbedtPRD_DESCRICAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoLocacao.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_PRODUTO', DMProduto.fdqryTB_PRODUTOPRD_ID.AsString, DMProduto.fdtrnsProduto);
  end;
end;


function TFrmManProdutoLocacao.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtPRD_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRD_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;


end.

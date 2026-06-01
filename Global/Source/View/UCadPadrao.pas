unit UCadPadrao;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes, vcl.Dialogs, System.UITypes,
  Vcl.Controls, Vcl.Forms, Vcl.ExtCtrls, vcl.Graphics, Variants,
  cxStyles, DateUtils,
  Vcl.StdCtrls, cxPC,
  Vcl.Buttons, cxGridLevel, cxGridCustomTableView,
  cxGridDBTableView, cxGrid, cxTextEdit,
  UClassGlobal, Vcl.AppEvnts, ACBrEnterTab,
  cxGraphics, cxControls, cxContainer, cxEdit, cxCustomData,
  Data.DB, cxDBData, ACBrBase, cxClasses, cxGridCustomView,
  cxGridTableView, cxGridCustomPopupMenu, cxGridPopupMenu, cxGridExportLink, Winapi.ShellAPI,
  Vcl.Menus, dxPScxGridLnk, dxPSCore, dxPScxCommon,
  Vcl.ImgList, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan,
  Vcl.ActnMenus, System.ImageList,
  cxButtons, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinscxPCPainter, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxMaskEdit, cxDropDownEdit, cxDBEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, IniFiles,
  Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls, JvCombobox,
  UClassImpressoes, UDMImpressoes, UManImpressoesTela, dxCore, UGeradorRelatorio,
  dxDateRanges, dxBarBuiltInMenu, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxScrollbarAnnotations, ClipBrd , Vcl.HtmlHelpViewer,
  cxImageList, Vcl.ToolWin, Vcl.ActnCtrls, cxCheckBox, cxProgressBar, dxSkinWXI,
  dxUIAClasses;

// Garantia explicita de short-circuit em expressoes booleanas
{$BOOLEVAL OFF}

type
  TFrmCadPadrao = class(TForm)
    pnlDados: TPanel;
    pnlControles: TPanel;
    pnlFiltro: TPanel;
    cbbFiltro: TcxComboBox;
    edtFiltro: TcxTextEdit;
    lb2: TLabel;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    ApplicationEvents: TApplicationEvents;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdCadastro: TcxGrid;
    chkTodaParte: TcxCheckBox;
    cxGridPopupMenu1: TcxGridPopupMenu;
    pmOpcoes: TPopupMenu;
    ExportarrExcel: TMenuItem;
    ExportarHTML: TMenuItem;
    ExpandirAgrupamentos1: TMenuItem;
    FecharGrupos1: TMenuItem;
    ExportarTexto1: TMenuItem;
    Exportar1: TMenuItem;
    ImprimirDados: TMenuItem;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
    SalvarGrade1: TMenuItem;
    RestaurarGradeDefault1: TMenuItem;
    ilOpcoes: TcxImageList;
    cxstylCorSel: TcxStyle;
    edtPesquisaRapida: TcxTextEdit;
    tmrPesquisa: TTimer;
    fdqryTB_FILTROS: TFDQuery;
    fdqryTB_FILTROSFTR_ID: TIntegerField;
    fdqryTB_FILTROSFTR_USUARIO: TIntegerField;
    fdqryTB_FILTROSFTR_FILTROS: TBlobField;
    fdqryTB_FILTROSFTR_PERIODO: TStringField;
    fdqryTB_FILTROSFTR_TELA: TStringField;
    fdqryTB_FILTROSFTR_PADRAO: TStringField;
    fdqryTB_FILTROSFTR_DESCRICAO_TELA: TStringField;
    fdqryTB_FILTROSFTR_USUARIO_ADM: TIntegerField;
    fdqryTB_FILTROSFTR_NAO_FILTRAR: TStringField;
    fdqryTB_FILTROSFTR_PAGINAR: TStringField;
    fdqryTB_FILTROSFTR_MAX_REG: TIntegerField;
    pnlTitulo: TPanel;
    pnlButoon: TPanel;
    acttb1: TActionToolBar;
    btnIncluir: TcxButton;
    btnAlterar: TcxButton;
    btnVisualizar: TcxButton;
    btnExcluir: TcxButton;
    btnCancelar: TcxButton;
    btnImprimir: TcxButton;
    btnOpcoes: TcxButton;
    btnSair: TcxButton;
    btn1: TBitBtn;
    btnConfigura: TcxButton;
    btnFiltrar: TcxButton;
    ACBrEnterTab: TACBrEnterTab;
    mntmControledeImpresso1: TMenuItem;
    mntmImpressoporEmail1: TMenuItem;
    pgbStatus: TcxProgressBar;
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure cxgrdCadastroDBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnSairClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure ExportarrExcelClick(Sender: TObject);
    procedure ExportarHTMLClick(Sender: TObject);
    procedure ExportarTexto1Click(Sender: TObject);
    procedure ImprimirDadosClick(Sender: TObject);
    procedure ExpandirAgrupamentos1Click(Sender: TObject);
    procedure FecharGrupos1Click(Sender: TObject);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure RestaurarGradeDefault1Click(Sender: TObject);
    procedure tmrPesquisaTimer(Sender: TObject);
    procedure cxgrdCadastroDBTableView1ColumnHeaderClick(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure cxgrdCadastroDBTableView1MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure mntmControledeImpresso1Click(Sender: TObject);
    procedure edtFiltroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormDestroy(Sender: TObject);
    procedure cxgrdCadastroDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
  private
    { Private declarations }
    FQueryControle: TFDQuery;
    FSqlOriginal: string;
    FTextoHighlight: string;
  protected
    function CampoPermiteHighlight(const ACampo: string): Boolean; virtual;
    procedure DrawHighlightedTextAll(ACanvas: TcxCanvas; const ARect: TRect;  const AText, AHighlight: string; ASelected: Boolean);
    function PosExInsensitive(const ASubText, AText: string; AOffset: Integer = 1): Integer;
 protected
    function MontarFiltroGrid(): string;
    function MontarOrderBy(): string;
    procedure AbrirImpressao(pRegistro: integer; pVariosIDs: String = ''; ID2: Integer = 0; Impressora: String = '');
    procedure EnviarEmailImpressao(pRegistro: integer; pEmail: string = ''; pNome: string = ''; pListaEmails: TStringList = nil);
    procedure EnviarWhastsAppImpressao(pRegistro: integer; pTelefone: string = ''; pNome: string = '';pVariosIds: String = '');
    procedure EnviarVariosWhatsAppImpressao(pListaEmails: TListaEmails);

  public
    { Public declarations }
    vAcaoManutencao, vNomeTabela, vDescricaoTabela: String;
    vAction: String;
    ParametroAbertura: TParametro;
    SqlPadrao: String;
    vMensagem: string;
    vHint: THintWindow;
    vTempo: Integer;
    Permissao: TPermissao;

    procedure DefinirQueryPadrao(AQuery: TFDQuery);
    procedure RestaurarQueryPadrao;
  end;

  TcxGridTableControllerAccess = class (TcxGridTableController);

var
  FrmCadPadrao: TFrmCadPadrao;

implementation

{$R *.dfm}

uses UCadImpressoes, UGeradorSQL, UManEnviarEmail, UFrmHome, ULoadingNFe, UDMBase;

procedure TFrmCadPadrao.AbrirImpressao(pRegistro: integer; pVariosIDs: String;
  ID2: Integer; Impressora: String);
begin
  try
    UClassImpressoes.AbrirQueryPesquisa(Self.Name);
    try
      if not(DMImpressoes.fdqryPESQUISA_IMPRESSAO.RecordCount > 0) then
        raise Exception.Create('Não existe impressão configurada para esse usuário.');

      if (DMImpressoes.fdqryPESQUISA_IMPRESSAO.RecordCount > 1) then
      begin
        Application.CreateForm(TFrmManImpressoesTela, FrmManImpressoesTela);
        try
          if not(FrmManImpressoesTela.ShowModal = mrOk) then
            Exit;
        finally
          FreeAndNil(FrmManImpressoesTela);
        end;
      end;
       // 07/11 Lucas - Criei um parametro pra jogar o nome da tela para o relatorio (coisa do doente do claonilton
       // criei o parametro impressora para quando a gente alimentar ele.. osistema jogar direto para a impressora sem abrir tela nem nada
       if DMImpressoes.fdqryPESQUISA_IMPRESSAOTIPO_IMPRESSAO.AsString <> 'T' then
       begin
         if Impressora <> '' then
           UGeradorRelatorio.PrepararRelatorio(DMImpressoes.fdqryPESQUISA_IMPRESSAOIMP_ARQUIVO.AsInteger, pRegistro, ID2, pVariosIDs, true, false, false, true, Impressora, 1, Self.Name)
         else
           UGeradorRelatorio.PrepararRelatorio(DMImpressoes.fdqryPESQUISA_IMPRESSAOIMP_ARQUIVO.AsInteger, pRegistro, ID2, pVariosIDs, true, true, true, true, '', 1, Self.Name);
       end
       else
       begin
         UGeradorSql.AbreSQL(DMImpressoes.fdqryPESQUISA_IMPRESSAOIMP_ARQUIVO.AsString, pRegistro, pVariosIDs);
       end;
    finally
      UClassImpressoes.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMImpressoes.fdqryTB_IMPRESSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadPadrao.btnAlterarClick(Sender: TObject);
begin
  vAcaoManutencao := 'A';
end;

procedure TFrmCadPadrao.btnCancelarClick(Sender: TObject);
begin
  vAcaoManutencao := 'C';
end;

procedure TFrmCadPadrao.btnExcluirClick(Sender: TObject);
begin
  vAcaoManutencao := 'E';
end;

procedure TFrmCadPadrao.btnIncluirClick(Sender: TObject);
begin
  vAcaoManutencao := 'I';
end;

procedure TFrmCadPadrao.btnSairClick(Sender: TObject);
begin
  // BUG #7 corrigido: usa 'is' em vez de comparar ClassName por string,
  // alem de verificar se Parent esta atribuido.
  try
    if Assigned(Self.Parent) and (Self.Parent is TcxTabSheet) then
    begin
      keybd_event(27, 0, KEYEVENTF_EXTENDEDKEY, 0);
      keybd_event(27, 0, KEYEVENTF_KEYUP, 0);
    end
    else
      Self.Close;
  except
    Self.Close;
  end;
end;

procedure TFrmCadPadrao.btnVisualizarClick(Sender: TObject);
begin
  vAcaoManutencao := 'V';
end;

function TFrmCadPadrao.CampoPermiteHighlight(const ACampo: string): Boolean;
begin
  Result := True;
end;

procedure TFrmCadPadrao.cxgrdCadastroDBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  if (btnAlterar.Visible) and (btnAlterar.Enabled) then
    btnAlterar.Click
  else
    btnVisualizar.Click;
end;

procedure TFrmCadPadrao.cxgrdCadastroDBTableView1ColumnHeaderClick(Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  // Apenas dispara o timer com o intervalo padrao - as atribuicoes
  // intermediarias de vTempo e Interval que existiam antes nao surtiam efeito
  // porque o codigo eh sincrono e o timer so dispara depois.
  if (fdqryTB_FILTROSFTR_PAGINAR.AsString = 'S') and (fdqryTB_FILTROSFTR_MAX_REG.AsInteger > 0) then
  begin
    vTempo := 0;
    tmrPesquisa.Interval := 500;
    tmrPesquisa.Enabled := True;
  end;
end;

procedure TFrmCadPadrao.cxgrdCadastroDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
begin
  ADone := False;
end;

procedure TFrmCadPadrao.cxgrdCadastroDBTableView1MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if (ssShift in Shift) and (ssAlt in Shift) and (ssCtrl in Shift) then
   Clipboard.asText := (TFDQuery(cxgrdCadastroDBTableView1.DataController.DataSet).SQL.text);
end;

procedure TFrmCadPadrao.DefinirQueryPadrao(AQuery: TFDQuery);
begin
  FQueryControle := AQuery;

  if Assigned(FQueryControle) then
    FSqlOriginal := FQueryControle.SQL.Text
  else
    FSqlOriginal := '';
end;


procedure TFrmCadPadrao.DrawHighlightedTextAll(ACanvas: TcxCanvas; const ARect: TRect;
  const AText, AHighlight: string; ASelected: Boolean);
var
  vBusca: string;
  vPos, vInicio, vX: Integer;
  vParte: string;
  vRect: TRect;
  vBackColor: TColor;
  vTextColor: TColor;
begin
  if ASelected then
  begin
    vBackColor := clHighlight;
    vTextColor := clHighlightText;
  end
  else
  begin
    vBackColor := clWindow;
    vTextColor := clWindowText;
  end;

  ACanvas.Brush.Color := vBackColor;
  ACanvas.Font.Color := vTextColor;
  ACanvas.FillRect(ARect);

  if (AText = '') or (Trim(AHighlight) = '') then
  begin
    ACanvas.DrawText(AText, ARect, cxAlignLeft or cxAlignVCenter or cxSingleLine);
    Exit;
  end;

  vBusca := AHighlight;
  vInicio := 1;
  vX := ARect.Left + 2;

  while vInicio <= Length(AText) do
  begin
    vPos := PosExInsensitive(vBusca, AText, vInicio);

    if vPos = 0 then
    begin
      vParte := Copy(AText, vInicio, MaxInt);
      if vParte <> '' then
      begin
        vRect := Rect(vX, ARect.Top, ARect.Right, ARect.Bottom);
        ACanvas.Brush.Style := bsClear;
        ACanvas.DrawText(vParte, vRect, cxAlignLeft or cxAlignVCenter or cxSingleLine);
        ACanvas.Brush.Style := bsSolid;
      end;
      Break;
    end;

    vParte := Copy(AText, vInicio, vPos - vInicio);
    if vParte <> '' then
    begin
      vRect := Rect(vX, ARect.Top, ARect.Right, ARect.Bottom);
      ACanvas.Brush.Style := bsClear;
      ACanvas.DrawText(vParte, vRect, cxAlignLeft or cxAlignVCenter or cxSingleLine);
      ACanvas.Brush.Style := bsSolid;
      Inc(vX, ACanvas.TextWidth(vParte));
    end;

    vParte := Copy(AText, vPos, Length(vBusca));
    if vParte <> '' then
    begin
      vRect := Rect(vX, ARect.Top, vX + ACanvas.TextWidth(vParte) + 4, ARect.Bottom);

      ACanvas.Brush.Color := clYellow;
      ACanvas.Font.Color := clBlack;
      ACanvas.FillRect(vRect);

      ACanvas.Brush.Style := bsClear;
      ACanvas.DrawText(vParte, vRect, cxAlignLeft or cxAlignVCenter or cxSingleLine);
      ACanvas.Brush.Style := bsSolid;

      ACanvas.Brush.Color := vBackColor;
      ACanvas.Font.Color := vTextColor;

      Inc(vX, ACanvas.TextWidth(vParte));
    end;

    vInicio := vPos + Length(vBusca);
  end;
end;

procedure TFrmCadPadrao.edtFiltroKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  vTexto: string;
begin
  if Key in [VK_RETURN, VK_TAB] then
  begin
    Key := 0;

    pgbStatus.Visible := True;
    try
      pgbStatus.Position := 100;
      pgbStatus.Refresh;

      vTexto := Trim(edtFiltro.Text);

      // volta ao comportamento visual nativo
      cxgrdCadastroDBTableView1.FindPanel.HighlightSearchResults := True;
      cxgrdCadastroDBTableView1.FindPanel.UseExtendedSyntax := False;

      if vTexto = '' then
        cxgrdCadastroDBTableView1.DataController.FindCriteria.Text := ''
      else
        cxgrdCadastroDBTableView1.DataController.FindCriteria.Text := vTexto;

    finally
      pgbStatus.Visible := False;
    end;
  end;
end;

procedure TFrmCadPadrao.edtFiltroPropertiesChange(Sender: TObject);
begin
//  vTempo := 0;
//  tmrPesquisa.Interval := 500;
//  tmrPesquisa.Enabled := True;
end;

procedure TFrmCadPadrao.FecharGrupos1Click(Sender: TObject);
begin
  cxgrdCadastroDBTableView1.DataController.Groups.FullCollapse;
end;

procedure TFrmCadPadrao.FormActivate(Sender: TObject);
begin
  Self.WindowState := wsNormal;
end;

procedure TFrmCadPadrao.FormDestroy(Sender: TObject);
begin
  RestaurarQueryPadrao;
  if Assigned(FQueryControle) then
  begin
    if FQueryControle.Active then
      FQueryControle.Close;
  end
end;

procedure TFrmCadPadrao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F1)and(btnFiltrar.Enabled) then
    btnFiltrar.Click
  else
  if (Key = VK_F4)and(btnVisualizar.Enabled) then
    btnVisualizar.Click
  else
  if (Key = VK_F2)and(btnIncluir.Enabled) then
    btnIncluir.Click
  else
  if (Key = VK_F3)and(btnAlterar.Enabled) then
    btnAlterar.Click
  else
  if (Key = VK_F10)and(btnExcluir.Enabled) then
    btnExcluir.Click
  else
  if (Key = VK_F11)and(btnCancelar.Enabled) then
    btnCancelar.Click
  else
  if (Key = VK_F8)and(btnImprimir.Enabled) then
    btnImprimir.Click
  else
  if (key = vk_F6)and(btnOpcoes.Enabled) then
    btnOpcoes.Click
  else
  if (Key = VK_F5) then
    cxgrdCadastroDBTableView1.DataController.DataSource.DataSet.Refresh
  else
  if (Key = VK_ESCAPE) then
    btnSair.Click;

end;

procedure TFrmCadPadrao.FormShow(Sender: TObject);
begin
  if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
    cxgrdCadastroDBTableView1.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');

  // dimensão padrão
  if (not(TGlobal.GetInstance.UsuarioSistema) and not(TGlobal.GetInstance.Demo)) then
  begin
    Permissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);
    btnIncluir.Enabled := (Permissao.pIncluir = 'S');
    btnExcluir.Enabled := (Permissao.pExcluir = 'S');
    btnAlterar.Enabled := (Permissao.pAlterar = 'S');
    btnCancelar.Enabled := (Permissao.pCancelar = 'S');
  end;
//  Self.WindowState := wsNormal;
  Self.BringToFront;
  SetForegroundWindow(Handle);
end;

procedure TFrmCadPadrao.EnviarEmailImpressao(pRegistro: integer; pEmail,
  pNome: string; pListaEmails: TStringList);
begin
  try
    if Trim(TGlobal.GetInstance.EmpnEmailUsuario) = EmptyStr then
      raise Exception.Create('Não existe e-mail cadastrado.' + sLineBreak + 'Configure o envio do e-mail no cadastro de empresa.');

    UClassImpressoes.AbrirQueryPesquisa(Self.Name);
    try
      if not(DMImpressoes.fdqryPESQUISA_IMPRESSAO.RecordCount > 0) then
        raise Exception.Create('Não existe impressão configurada para esse usuário.');

      if (DMImpressoes.fdqryPESQUISA_IMPRESSAO.RecordCount > 1) then
      begin
        Application.CreateForm(TFrmManImpressoesTela, FrmManImpressoesTela);
        try
          if not(FrmManImpressoesTela.ShowModal = mrOk) then
            Exit;
        finally
          FreeAndNil(FrmManImpressoesTela);
        end;
      end;

      Application.CreateForm(TFrmManEnviaEmail, FrmManEnviaEmail);
      try
        // BUG #9 corrigido: indentacao do else
        if Assigned(pListaEmails) then
          FrmManEnviaEmail.ParametroAbertura.pString01 := pListaEmails.Text
        else
          FrmManEnviaEmail.ParametroAbertura.pString01 := pEmail;
        FrmManEnviaEmail.vTabela := vNomeTabela;
        FrmManEnviaEmail.vTabelaDescricao := vDescricaoTabela;
        if (FrmManEnviaEmail.ShowModal = mrOk) then
        begin
          ConstruiSplash('Enviando Impressão por e-mail', 'E');
          try
            UGeradorRelatorio.EnviarImpressaoEmail(DMImpressoes.fdqryPESQUISA_IMPRESSAOIMP_ARQUIVO.AsInteger,
                                                   pRegistro,
                                                   '',
                                                   '',
                                                   FrmManEnviaEmail.cbbAssunto.Text,
                                                   FrmManEnviaEmail.mmoMensagem.Text + iif(pNome <> EmptyStr, sLineBreak + sLineBreak + 'Destinatário: ' + pNome, ''),
                                                   FrmManEnviaEmail.vListaDestinatarios,
                                                   FrmManEnviaEmail.vListaAnexos);

            MessageDlg('E-Mail enviado com sucesso.', mtInformation, [mbOK], 0);
          finally
            DestruirSplash();
          end;
        end;
      finally
        FreeAndNil(FrmManEnviaEmail);
      end;
    finally
      UClassImpressoes.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMImpressoes.fdqryTB_IMPRESSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadPadrao.EnviarVariosWhatsAppImpressao(
  pListaEmails: TListaEmails);
var
  vLista: TStringList;
  I: Integer;
  Ids: String;
begin
  // BUG #5 corrigido: vLista agora eh criada dentro de try..finally para
  // garantir liberacao mesmo se Application.CreateForm falhar ou o usuario
  // cancelar o modal de impressoes.
  try
    if Trim(TGlobal.GetInstance.EmpnEmailUsuario) = EmptyStr then
      raise Exception.Create('Não existe e-mail cadastrado.' + sLineBreak + 'Configure o envio do e-mail no cadastro de empresa.');
    UClassImpressoes.AbrirQueryPesquisa(Self.Name);
    try
      if not(DMImpressoes.fdqryPESQUISA_IMPRESSAO.RecordCount > 0) then
        raise Exception.Create('Não existe impressão configurada para esse usuário.');

      if (DMImpressoes.fdqryPESQUISA_IMPRESSAO.RecordCount > 1) then
      begin
        Application.CreateForm(TFrmManImpressoesTela, FrmManImpressoesTela);
        try
          if not(FrmManImpressoesTela.ShowModal = mrOk) then
            Exit;
        finally
          FreeAndNil(FrmManImpressoesTela);
        end;
      end;

      vLista := TStringList.Create;
      try
        for I := Low(pListaEmails) to High(pListaEmails) do
          vLista.Add(pListaEmails[I].Emails);

        Application.CreateForm(TFrmManEnviaEmail, FrmManEnviaEmail);
        try
          if Assigned(pListaEmails) then
            FrmManEnviaEmail.ParametroAbertura.pString01 := vLista.Text;

          FrmManEnviaEmail.vTabela := vNomeTabela;
          FrmManEnviaEmail.vTabelaDescricao := vDescricaoTabela;
          if (FrmManEnviaEmail.ShowModal = mrOk) then
          begin
            FrmLoadingNFe := TFrmLoadingNFe.Create(nil, 'Enviando Impressão por e-mail', 'G');
            try
              if (FrmManEnviaEmail.ParametroAbertura.pInteger01 = 0) then
              begin
                for I := Low(pListaEmails) to High(pListaEmails) do
                begin
                  FrmLoadingNFe.mmoResposta.Lines.Add('Enviando e-mail para ' + pListaEmails[I].Emails);
                  UGeradorRelatorio.EnviarImpressaoEmail(DMImpressoes.fdqryPESQUISA_IMPRESSAOIMP_ARQUIVO.AsInteger,
                                                     0,
                                                     pListaEmails[I].Ids,
                                                     pListaEmails[I].Emails,
                                                     FrmManEnviaEmail.cbbAssunto.Text,
                                                     FrmManEnviaEmail.mmoMensagem.Text + iif(pListaEmails[i].Nome <> EmptyStr, sLineBreak + sLineBreak + 'Destinatário: ' + pListaEmails[i].Nome, ''),
                                                     nil,
                                                     FrmManEnviaEmail.vListaAnexos);
                end;
              end
              else
              begin
                Ids := '';
                for I := Low(pListaEmails) to High(pListaEmails) do
                begin
                  Ids := iif(Ids = '', '', ', ') + pListaEmails[I].Ids;
                end;
                FrmLoadingNFe.mmoResposta.Lines.Add('Enviando e-mail para ' + FrmManEnviaEmail.vListaDestinatarios.Text);
                UGeradorRelatorio.EnviarImpressaoEmail(DMImpressoes.fdqryPESQUISA_IMPRESSAOIMP_ARQUIVO.AsInteger,
                                                     0,
                                                     Ids,
                                                     '',
                                                     FrmManEnviaEmail.cbbAssunto.Text,
                                                     FrmManEnviaEmail.mmoMensagem.Text,
                                                     FrmManEnviaEmail.vListaDestinatarios,
                                                     FrmManEnviaEmail.vListaAnexos);
              end;
            finally
              FreeAndNil(FrmLoadingNFe);
            end;
          end;
        finally
          FreeAndNil(FrmManEnviaEmail);
        end;
      finally
        FreeAndNil(vLista);
      end;
    finally
      UClassImpressoes.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMImpressoes.fdqryTB_IMPRESSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadPadrao.EnviarWhastsAppImpressao(pRegistro: integer; pTelefone,
  pNome, pVariosIds: String);
var
  Tipo: String;
  i: Integer;
begin
  try
    UClassImpressoes.AbrirQueryPesquisa(Self.Name);
    try
      if not(DMImpressoes.fdqryPESQUISA_IMPRESSAO.RecordCount > 0) then
        raise Exception.Create('Não existe impressão configurada para esse usuário.');

      if (DMImpressoes.fdqryPESQUISA_IMPRESSAO.RecordCount > 1) then
      begin
        Application.CreateForm(TFrmManImpressoesTela, FrmManImpressoesTela);
        try
          if not(FrmManImpressoesTela.ShowModal = mrOk) then
            Exit;
        finally
          FreeAndNil(FrmManImpressoesTela);
        end;
      end;

      // BUG #6 corrigido: o try..finally agora engloba o CreateForm,
      // garantindo liberacao do FrmManEnviaEmail mesmo se o usuario cancelar
      // o modal (antes vazava memoria nesse caso).
      Application.CreateForm(TFrmManEnviaEmail, FrmManEnviaEmail);
      try
        FrmManEnviaEmail.ParametroAbertura.pString01 := pTelefone;
        FrmManEnviaEmail.ParametroAbertura.pString02 := 'Celular';
        FrmManEnviaEmail.ParametroAbertura.pString03 := pNome;

        FrmManEnviaEmail.vTabela := vNomeTabela;
        FrmManEnviaEmail.vTabelaDescricao := vDescricaoTabela;
        FrmManEnviaEmail.cbJPG.Visible := true;

        if (FrmManEnviaEmail.ShowModal = mrOk) then
        begin
          ConstruiSplash('Enviando Impressão por WhatsApp', 'E');
          try
            Tipo := 'PDF';
            if FrmManEnviaEmail.cbJPG.Checked then
              Tipo := 'JPG';

            for I := 0 to FrmManEnviaEmail.mmoListaDestinatarios.Lines.Count - 1 do
            begin
              if pVariosIds <> '' then
                UGeradorRelatorio.EnviarImpressaoWhatsApp(DMImpressoes.fdqryPESQUISA_IMPRESSAOIMP_ARQUIVO.AsInteger,
                                                       pRegistro,
                                                       FrmManEnviaEmail.mmoListaDestinatarios.lines.strings[i],
                                                       FrmManEnviaEmail.cbbAssunto.Text,
                                                       FrmManEnviaEmail.mmoMensagem.Text, pVariosIds, Tipo)
              else
                UGeradorRelatorio.EnviarImpressaoWhatsApp(DMImpressoes.fdqryPESQUISA_IMPRESSAOIMP_ARQUIVO.AsInteger,
                                                       pRegistro,
                                                       FrmManEnviaEmail.mmoListaDestinatarios.lines.strings[i],
                                                       FrmManEnviaEmail.cbbAssunto.Text,
                                                       FrmManEnviaEmail.mmoMensagem.Text, '', Tipo);
            end;
          finally
            DestruirSplash();
          end;
        end;
      finally
        FreeAndNil(FrmManEnviaEmail);
      end;
    finally
      UClassImpressoes.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMImpressoes.fdqryTB_IMPRESSAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadPadrao.ExpandirAgrupamentos1Click(Sender: TObject);
begin
  cxgrdCadastroDBTableView1.DataController.Groups.FullExpand;
end;

procedure TFrmCadPadrao.ExportarHTMLClick(Sender: TObject);
begin
  ExportGridToHTML(pnlTitulo.Caption + '.html', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar(pnlTitulo.Caption + '.html'), nil, nil, SW_SHOW);
end;

procedure TFrmCadPadrao.ImprimirDadosClick(Sender: TObject);
begin
  dxComponentPrinterLink1.PrinterPage.PageHeader.CenterTitle.Clear;
  dxComponentPrinterLink1.PrinterPage.PageHeader.Font.Name := 'Times New Roman' ;
  dxComponentPrinterLink1.PrinterPage.PageHeader.Font.Size := 20;
  dxComponentPrinterLink1.PrinterPage.PageHeader.CenterTitle.Add(pnlTitulo.Caption);

  dxComponentPrinterLink1.PDFExportOptions.Title := pnlTitulo.Caption;
  dxComponentPrinterLink1.PDFExportOptions.DefaultFileName := pnlTitulo.Caption;
  dxComponentPrinterLink1.Preview;
end;

procedure TFrmCadPadrao.mntmControledeImpresso1Click(Sender: TObject);
begin
  // BUG #10 corrigido: variavel local pAberturaLayout era declarada e nunca usada.
  FrmCadImpressoes := TFrmCadImpressoes.Create(Self);
  FrmCadImpressoes.vTela := Self.name;
  FrmCadImpressoes.vDescricaoTela := Self.Caption;
  try
    FrmCadImpressoes.ShowModal;
  finally
    FreeAndNil(FrmCadImpressoes);
  end;
end;

function TFrmCadPadrao.MontarFiltroGrid: string;
var
  I, OutInt: Integer;
  OutFloat: Double;
  vFiltro: string;
  vCol: TcxGridDBColumn;
begin
  vFiltro := EmptyStr;
  if (fdqryTB_FILTROSFTR_PAGINAR.AsString = 'S') and (fdqryTB_FILTROSFTR_MAX_REG.AsInteger > 0) and (edtFiltro.Text <> EmptyStr) then
  begin
    for I := 0 to cxgrdCadastroDBTableView1.ColumnCount - 1 do
    begin
      // Variavel local melhora legibilidade e desempenho (evita resolver
      // a cadeia de propriedades 6 vezes para a mesma coluna).
      vCol := TcxGridDBColumn(cxgrdCadastroDBTableView1.Columns[I]);
      try
        // BUG #4 corrigido: verifica Field = nil ANTES de acessar membros do Field.
        if (vCol.DataBinding.FieldName = EmptyStr) or
           not(vCol.Visible) or
           not(vCol.PropertiesClassName = '') or
           (vCol.DataBinding.ValueType = 'DateTime') or
           ((vCol.DataBinding.ValueType = 'Integer') and not(TryStrToInt(edtFiltro.Text, OutInt))) or
           ((vCol.DataBinding.ValueType = 'FMTBcd') and not(TryStrToFloat(edtFiltro.Text, OutFloat))) or
           (vCol.DataBinding.ValueType = 'SQLTimeStamp') or
           (vCol.DataBinding.Field = nil) or
           not(vCol.DataBinding.Field.FieldKind = fkData) or
           (vCol.DataBinding.Field.Tag <> 0) or
           (vCol.Tag <> 0) then    // IMPORTANTE para a coluna não participar do filtro é só mudar a Tag do Field para 1
          Continue;
        if (vFiltro <> EmptyStr) then
          vFiltro := vFiltro + ' or ';
        if (trim(vCol.DataBinding.Field.ConstraintErrorMessage) <> EmptyStr) then
          vFiltro := vFiltro + '(' + trim(vCol.DataBinding.Field.ConstraintErrorMessage) + ' like ' + QuotedStr('%' + edtFiltro.Text + '%') + ')'
        else
          vFiltro := vFiltro + '(' + vCol.DataBinding.FieldName + ' like ' + QuotedStr('%' + edtFiltro.Text + '%') + ')';
      except
        on E : Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro('Campo: ' + vCol.DataBinding.FieldName + slineBreak + E.Message, nil), mtWarning, [mbOK], 0);
        end;
      end;
    end;
  end;
  Result := vFiltro;
end;

function TFrmCadPadrao.MontarOrderBy: string;
var
  I: Integer;
  vOrder: string;
  vCol: TcxGridDBColumn;
begin
  vOrder := EmptyStr;
  if (fdqryTB_FILTROSFTR_PAGINAR.AsString = 'S') and (fdqryTB_FILTROSFTR_MAX_REG.AsInteger > 0) then
  begin
    for I := 0 to cxgrdCadastroDBTableView1.ColumnCount - 1 do
    begin
      vCol := TcxGridDBColumn(cxgrdCadastroDBTableView1.Columns[I]);

      // BUG #4 corrigido: Field = nil testado primeiro garante curto-circuito
      // mesmo se {$BOOLEVAL ON} estiver setado em algum lugar.
      if (vCol.DataBinding.Field = nil) then
        Continue;

      if not(vCol.DataBinding.Field.FieldKind = fkData) or
         (vCol.DataBinding.Field.Tag <> 0) or
         (vCol.Tag <> 0) then    // IMPORTANTE para a coluna não participar do filtro é só mudar a Tag do Field para 1
        Continue;

      if (vCol.SortOrder = soAscending) then
      begin
        if (vOrder = EmptyStr) then
          vOrder := vOrder + ' order by '
        else
          vOrder := vOrder + ', ';
        if (trim(vCol.DataBinding.Field.ConstraintErrorMessage) <> EmptyStr) then
          vOrder := vOrder + (trim(vCol.DataBinding.Field.ConstraintErrorMessage))
        else
          vOrder := vOrder + vCol.DataBinding.FieldName;
      end
      else
      if (vCol.SortOrder = soDescending) then
      begin
        if (vOrder = EmptyStr) then
          vOrder := vOrder + ' order by '
        else
          vOrder := vOrder + ', ';
        if (trim(vCol.DataBinding.Field.ConstraintErrorMessage) <> EmptyStr) then
          vOrder := vOrder + (trim(vCol.DataBinding.Field.ConstraintErrorMessage) + ' desc')
        else
          vOrder := vOrder + vCol.DataBinding.FieldName + ' desc';
      end;
    end;
  end;
  Result := vOrder;
end;


function TFrmCadPadrao.PosExInsensitive(const ASubText, AText: string;
  AOffset: Integer): Integer;
var
  vTexto, vSub: string;
begin
  vTexto := AnsiUpperCase(AText);
  vSub   := AnsiUpperCase(ASubText);

  Result := Pos(vSub, Copy(vTexto, AOffset, MaxInt));
  if Result > 0 then
    Result := Result + AOffset - 1;
end;

procedure TFrmCadPadrao.RestaurarGradeDefault1Click(Sender: TObject);
begin
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmCadPadrao.RestaurarQueryPadrao;
begin
  if Assigned(FQueryControle) then
  begin
    if FQueryControle.Active then
      FQueryControle.Close;

    FQueryControle.SQL.Text := FSqlOriginal;
  end;
end;

procedure TFrmCadPadrao.SalvarGrade1Click(Sender: TObject);
begin
  try
    vHint := TGlobal.GetInstance.MensagemAviso('GRADE SALVA COM SUCESSO', 1500);
    if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
      CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

    cxgrdCadastroDBTableView1.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini', True, [gsoUseSummary]);
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmCadPadrao.tmrPesquisaTimer(Sender: TObject);
begin
  vTempo := vTempo + 1;
  if (fdqryTB_FILTROSFTR_PAGINAR.AsString = 'S') and (fdqryTB_FILTROSFTR_MAX_REG.AsInteger > 0) then
  begin
    if vTempo = 2 then
    begin
      tmrPesquisa.Enabled := False;
      btnFiltrar.Click;
    end;
  end
  else
  begin
    if vTempo = 2 then
    begin
      cxgrdCadastroDBTableView1.DataController.Filter.BeginUpdate;
      try
        cxgrdCadastroDBTableView1.DataController.Filter.Root.Clear;
        cxgrdCadastroDBTableView1.DataController.Filter.Root.AddItem(cxgrdCadastro, foLike, '%' + edtPesquisaRapida.Text + '%', edtPesquisaRapida.Text);
      finally
        cxgrdCadastroDBTableView1.DataController.Filter.EndUpdate;
      end;
      cxgrdCadastroDBTableView1.DataController.Filter.Active := True;
      tmrPesquisa.Enabled := False;
    end;
  end;
end;

procedure TFrmCadPadrao.ExportarrExcelClick(Sender: TObject);
begin
  ExportGridToExcel(pnlTitulo.Caption + '.xls', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar(pnlTitulo.Caption + '.xls'), nil, nil, SW_SHOW);
end;

procedure TFrmCadPadrao.ExportarTexto1Click(Sender: TObject);
begin
  ExportGridToText(pnlTitulo.Caption + '.txt', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar(pnlTitulo.Caption + '.txt'), nil, nil, SW_SHOW);
end;

end.

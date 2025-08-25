unit UCadPadrao;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.ExtCtrls,
  cxStyles, Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.Buttons, cxGridLevel, cxGridCustomTableView,
  cxGridDBTableView, cxGrid, cxTextEdit,
  cxDropDownEdit, UClassGlobal, Vcl.AppEvnts, ACBrEnterTab,
  cxCheckBox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, ACBrBase, cxClasses, cxGridCustomView,
  cxGridTableView, cxMaskEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxGridExportLink, Winapi.ShellAPI,
  Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSFillPatterns, dxPSEdgePatterns,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  dxPSContainerLnk, Vcl.ImgList, System.ImageList, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxFilter, cxData,
  dxPSCompsProvider, dxPSPDFExportCore, dxPSPDFExport, cxButtons, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, ClipBrd, UDMBase, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  cxProgressBar, dxBarBuiltInMenu, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations, cxImageList, UClassImpressoes, UCadImpressoes;

type
  TFrmCadPadrao = class(TForm)
    pnlDados: TPanel;
    pnlControles: TPanel;
    pnlFiltro: TPanel;
    cbbFiltro: TcxComboBox;
    edtFiltro: TcxTextEdit;
    lb1: TLabel;
    lb2: TLabel;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    ACBrEnterTab: TACBrEnterTab;
    ApplicationEvents: TApplicationEvents;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdCadastro: TcxGrid;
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
    Label3: TLabel;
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
    btnFiltrar: TcxButton;
    btnConfigura: TcxButton;
    pgbStatus: TcxProgressBar;
    ControledeImpresso1: TMenuItem;
    ImpressoporEmail1: TMenuItem;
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
    procedure edtPesquisaRapidaPropertiesChange(Sender: TObject);
    procedure tmrPesquisaTimer(Sender: TObject);
    procedure cxgrdCadastroDBTableView1ColumnHeaderClick(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure cxgrdCadastroDBTableView1MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtFiltroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure ControledeImpresso1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    vAcaoManutencao: String;
    vAction: String;
    ParametroAbertura: TParametro;
    SqlPadrao: String;
    vMensagem: string;
    vHint: THintWindow;
    vTempo: Integer;
    vNomeTabela, vDescricaoTabela: String;

    procedure EnviarEmailImpressao(pRegistro: integer; pEmail: string = ''; pNome: string = ''; pListaEmails: TStringList = nil);
    procedure EnviarWhastsAppImpressao(pRegistro: integer; pTelefone: string = ''; pNome: string = '';pVariosIds: String = '');
    procedure AbrirImpressao(pRegistro: integer; pVariosIDs: String = ''; ID2: Integer = 0; Impressora: String = '');
    procedure AbrirAuditoriaRegistro(pRegistro: Integer);

  end;

  TcxGridTableControllerAccess = class (TcxGridTableController);

var
  FrmCadPadrao: TFrmCadPadrao;

implementation

{$R *.dfm}

uses UManEnviarEmail, UGeradorRelatorio, UClassImpressoras, UGeradorSQL,
  UDMImpressoes, UManImpressoesTela, UClassAuditoria;

procedure TFrmCadPadrao.AbrirAuditoriaRegistro(pRegistro: Integer);
var
 vAbertura: TParametro;
begin
  try
    if (Trim(vNomeTabela) = EmptyStr) then
      raise Exception.Create('Função não implementada para essa tela, solicite ao desenvolvimento.');

    if not(pRegistro > 0) then
      exit;
    vAbertura.pString01 := vNomeTabela;
    vAbertura.pString02 := vDescricaoTabela;
    vAbertura.pInteger01 := pRegistro;
    UClassAuditoria.AbrirAuditoria(Self, vAbertura);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadPadrao.AbrirImpressao(pRegistro: integer; pVariosIDs: String;
  ID2: Integer; Impressora: String);
var
  vImpressora: TImpressora;
  vPreView, vDialog: Boolean;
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
         if (DMImpressoes.fdqryPESQUISA_IMPRESSAOIMP_IMPRESSORA.asInteger > 0) then
         begin
           try
              vImpressora := UClassImpressoras.RetornaDadosImpressora(DMImpressoes.fdqryPESQUISA_IMPRESSAOIMP_IMPRESSORA.asInteger);
              if (vImpressora.ImpId > 0) and (vImpressora.ImpStatus = 'A') then
                Impressora := vImpressora.ImpCaminho;
           finally
              FreeAndNil(vImpressora);
           end;
         end;
         vPreview :=  (DMImpressoes.fdqryPESQUISA_IMPRESSAOIMP_PREVIEW.asstring = 'S');
         vDialog :=  (DMImpressoes.fdqryPESQUISA_IMPRESSAOIMP_DIALOG.asstring = 'S');

         if Impressora <> '' then
           UGeradorRelatorio.PrepararRelatorio(DMImpressoes.fdqryPESQUISA_IMPRESSAOIMP_ARQUIVO.AsInteger, pRegistro, ID2, pVariosIDs, true, vPreview, vDialog, true, Impressora, 1, Self.Name)
         else
           UGeradorRelatorio.PrepararRelatorio(DMImpressoes.fdqryPESQUISA_IMPRESSAOIMP_ARQUIVO.AsInteger, pRegistro, ID2, pVariosIDs, true, vPreview, vDialog, true, '', 1, Self.Name);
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
//  Self.Close;
  if (Self.Parent.ClassName = 'TcxTabSheet') then
  begin
    keybd_event(27, 0, KEYEVENTF_EXTENDEDKEY, 0);
    keybd_event(27, 0, KEYEVENTF_KEYUP, 0);
  end
  else
    Self.Close;

end;

procedure TFrmCadPadrao.btnVisualizarClick(Sender: TObject);
begin
  vAcaoManutencao := 'V';
end;

procedure TFrmCadPadrao.ControledeImpresso1Click(Sender: TObject);
var
  pAberturaLayout: TParametro;
begin
  FrmCadImpressoes := TFrmCadImpressoes.Create(Self);
  FrmCadImpressoes.vTela := Self.name;
  FrmCadImpressoes.vDescricaoTela := Self.Caption;
  try
    FrmCadImpressoes.ShowModal;
  finally
    FreeAndNil(FrmCadImpressoes);
  end;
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
  if (fdqryTB_FILTROSFTR_PAGINAR.AsString = 'S') and (fdqryTB_FILTROSFTR_MAX_REG.AsInteger > 0) then
  begin
    vTempo := 1;
    tmrPesquisa.Interval := 10;
    tmrPesquisa.Enabled := True;
    tmrPesquisa.Interval := 500;
    vTempo := 0;
  end;
end;

procedure TFrmCadPadrao.cxgrdCadastroDBTableView1MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if (ssShift in Shift) and (ssAlt in Shift) and (ssCtrl in Shift) then
   Clipboard.asText := (TFDQuery(cxgrdCadastroDBTableView1.DataController.DataSet).SQL.text);
end;

procedure TFrmCadPadrao.edtFiltroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ((Key = VK_RETURN) or (Key = VK_TAB)) then
  begin
    try
      try
        pgbStatus.Visible := True;
        pgbStatus.Position := 100;
        pgbStatus.Refresh;
        cxgrdCadastroDBTableView1.DataController.FindCriteria.text := (edtFiltro.Text);
//        TcxGridTableControllerAccess(cxgrdCadastroDBTableView1.Controller).ApplyFindFilterText(edtFiltro.Text);

      except
        on E : Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
        end;
      end;
    finally
      pgbStatus.Visible := False;
      FreeAndNil(vHint);
    end;
  end;
end;

procedure TFrmCadPadrao.edtPesquisaRapidaPropertiesChange(Sender: TObject);
begin
  vTempo := 0;
  tmrPesquisa.Interval := 500;
  tmrPesquisa.Enabled := True;
end;

procedure TFrmCadPadrao.FecharGrupos1Click(Sender: TObject);
begin
  cxgrdCadastroDBTableView1.DataController.Groups.FullCollapse;
end;

procedure TFrmCadPadrao.FormActivate(Sender: TObject);
begin
  Self.WindowState := wsNormal;
end;

procedure TFrmCadPadrao.FormCreate(Sender: TObject);
begin
  Self.WindowState := wsNormal;
  InitParametro(ParametroAbertura);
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
var
  Permissao: TPermissao;
begin
  if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
    cxgrdCadastroDBTableView1.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');

  edtFiltro.SetFocus;

  if (not(TGlobal.GetInstance.UsuarioSistema) and not(TGlobal.GetInstance.Demo)) then
  begin
    Permissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);
    btnIncluir.Enabled := (Permissao.pIncluir = 'S');
    btnExcluir.Enabled := (Permissao.pExcluir = 'S');
    btnAlterar.Enabled := (Permissao.pAlterar = 'S');
    btnCancelar.Enabled := (Permissao.pCancelar = 'S');
  end;

  Self.BringToFront;
  SetForegroundWindow(Handle);
end;

procedure TFrmCadPadrao.EnviarEmailImpressao(pRegistro: integer; pEmail,
  pNome: string; pListaEmails: TStringList);
begin
//  try
//    if Trim(TGlobal.GetInstance.EmpnEmailUsuario) = EmptyStr then
//      raise Exception.Create('Não existe e-mail cadastrado.' + sLineBreak + 'Configure o envio do e-mail no cadastro de empresa.');
//    UClassImpressoes.AbrirQueryPesquisa(Self.Name);
//    try
//      if not(DMImpressoes.fdqryPESQUISA_IMPRESSAO.RecordCount > 0) then
//        raise Exception.Create('Não existe impressão configurada para esse usuário.');
//
//      if (DMImpressoes.fdqryPESQUISA_IMPRESSAO.RecordCount > 1) then
//      begin
//        Application.CreateForm(TFrmManImpressoesTela, FrmManImpressoesTela);
//        try
//          if not(FrmManImpressoesTela.ShowModal = mrOk) then
//            Exit;
//        finally
//          FreeAndNil(FrmManImpressoesTela);
//        end;
//      end;
//
//      Application.CreateForm(TFrmManEnviaEmail, FrmManEnviaEmail);
//      try
//        if Assigned(pListaEmails) then
//          FrmManEnviaEmail.ParametroAbertura.pString01 := pListaEmails.Text
//        else
//        FrmManEnviaEmail.ParametroAbertura.pString01 := pEmail;
//        FrmManEnviaEmail.vTabela := vNomeTabela;
//        FrmManEnviaEmail.vTabelaDescricao := vDescricaoTabela;
//        if (FrmManEnviaEmail.ShowModal = mrOk) then
//        begin
//          ConstruiSplash('Enviando Impressão por e-mail', 'E');
//          try
//            UGeradorRelatorio.EnviarImpressaoEmail(DMImpressoes.fdqryPESQUISA_IMPRESSAOIMP_ARQUIVO.AsInteger,
//                                                   pRegistro,
//                                                   '',
//                                                   '',
//                                                   FrmManEnviaEmail.cbbAssunto.Text,
//                                                   FrmManEnviaEmail.mmoMensagem.Text + iif(pNome <> EmptyStr, sLineBreak + sLineBreak + 'Destinatário: ' + pNome, ''),
//                                                   FrmManEnviaEmail.vListaDestinatarios,
//                                                   FrmManEnviaEmail.vListaAnexos);
//          finally
//            DestruirSplash();
//          end;
//        end;
//      finally
//        FreeAndNil(FrmManEnviaEmail);
//      end;
//    finally
//      UClassImpressoes.FecharQueryPesquisa;
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMImpressoes.fdqryTB_IMPRESSAO), mtWarning, [mbOK], 0);
//    end;
end;

procedure TFrmCadPadrao.EnviarWhastsAppImpressao(pRegistro: integer; pTelefone,
  pNome, pVariosIds: String);
begin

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

procedure TFrmCadPadrao.RestaurarGradeDefault1Click(Sender: TObject);
begin
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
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
      cxgrdCadastroDBTableView1.DataController.Filter.Root.AddItem(cxgrdCadastro,  foLike, '%' + edtPesquisaRapida.Text + '%', edtPesquisaRapida.Text);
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



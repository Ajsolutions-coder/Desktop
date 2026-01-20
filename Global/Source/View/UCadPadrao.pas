unit UCadPadrao;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes, vcl.Dialogs, System.UITypes,
  Vcl.Controls, Vcl.Forms, Vcl.ExtCtrls, vcl.Graphics, Variants,
  cxStyles, DateUtils,
  Vcl.StdCtrls,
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
  cxImageList, Vcl.ToolWin, Vcl.ActnCtrls, cxCheckBox, cxProgressBar;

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
    procedure edtPesquisaRapidaPropertiesChange(Sender: TObject);
    procedure tmrPesquisaTimer(Sender: TObject);
    procedure cxgrdCadastroDBTableView1ColumnHeaderClick(Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure cxgrdCadastroDBTableView1MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure mntmControledeImpresso1Click(Sender: TObject);
    procedure edtFiltroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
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
//  Self.Close;
  try
    if (Self.Parent.ClassName = 'TcxTabSheet') then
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

procedure TFrmCadPadrao.edtFiltroPropertiesChange(Sender: TObject);
begin
//  try
//    //TcxGridTableControllerAccess(cxgrdCadastroDBTableView1.Controller).ApplyFindFilterText(edtFiltro.Text);
//    pgbStatus.Visible := True;
//    pgbStatus.Position := 100;
//    pgbStatus.Refresh;
//
//    cxgrdCadastroDBTableView1.DataController.FindCriteria.text := (edtFiltro.Text);
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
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
//  Self.Height := 600;
//  Self.Width := 800;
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
  vErros: String;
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

      vLista := TStringList.Create;
      for I := Low(pListaEmails) to High(pListaEmails) do
      begin
        vLista.Add(pListaEmails[I].Emails);
      end;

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

        if Assigned(vLista) then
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
  i:Integer;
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
      Application.CreateForm(TFrmManEnviaEmail, FrmManEnviaEmail);

      FrmManEnviaEmail.ParametroAbertura.pString01 := pTelefone;
      FrmManEnviaEmail.ParametroAbertura.pString02 := 'Celular';
      FrmManEnviaEmail.ParametroAbertura.pString03 := pNome;

      FrmManEnviaEmail.vTabela := vNomeTabela;
      FrmManEnviaEmail.vTabelaDescricao := vDescricaoTabela;
      FrmManEnviaEmail.cbJPG.Visible := true;

      if (FrmManEnviaEmail.ShowModal = mrOk) then
      begin
          try
            begin
              ConstruiSplash('Enviando Impressão por WhatsApp', 'E');
              try
              Tipo := 'PDF';
              if FrmManEnviaEmail.cbJPG.Checked then
              Tipo := 'JPG';

              for I := 0 to FrmManEnviaEmail.mmoListaDestinatarios.Lines.Count -1 do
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

function TFrmCadPadrao.MontarFiltroGrid: string;
var
  I, OutInt: Integer;
  OutFloat: Double;
  vFiltro: string;
begin
  vFiltro := EmptyStr;
  if (fdqryTB_FILTROSFTR_PAGINAR.AsString = 'S') and (fdqryTB_FILTROSFTR_MAX_REG.AsInteger > 0) and (edtFiltro.Text <> EmptyStr) then
  begin
    for I := 0 to cxgrdCadastroDBTableView1.ColumnCount - 1 do
    begin
      try
         if (cxgrdCadastroDBTableView1.Columns[I].DataBinding.FieldName = EmptyStr) or
            not(cxgrdCadastroDBTableView1.Columns[I].Visible) or
            not(cxgrdCadastroDBTableView1.Columns[I].PropertiesClassName = '') or
            (cxgrdCadastroDBTableView1.Columns[I].DataBinding.ValueType = 'DateTime') or
            ((cxgrdCadastroDBTableView1.Columns[I].DataBinding.ValueType = 'Integer')
              and not(TryStrToInt(edtFiltro.Text,OutInt))) or
            ((cxgrdCadastroDBTableView1.Columns[I].DataBinding.ValueType = 'FMTBcd')
              and not(TryStrToFloat(edtFiltro.Text,OutFloat))) or
            (cxgrdCadastroDBTableView1.Columns[I].DataBinding.ValueType = 'SQLTimeStamp') or
            not(cxgrdCadastroDBTableView1.Columns[I].DataBinding.Field.FieldKind = fkData) or
            (cxgrdCadastroDBTableView1.Columns[I].DataBinding.Field.Tag <> 0) or
            (cxgrdCadastroDBTableView1.Columns[I].Tag <> 0) then    // IMPORTANTE para a coluna não participar do filtro é só mudar a Tag do Field para 1
          Continue;
        if (vFiltro <> EmptyStr) then
          vFiltro := vFiltro + ' or ';
        if (trim(cxgrdCadastroDBTableView1.Columns[I].DataBinding.Field.ConstraintErrorMessage) <> EmptyStr) then
          vFiltro := vFiltro + '(' + trim(cxgrdCadastroDBTableView1.Columns[I].DataBinding.Field.ConstraintErrorMessage) + ' like ' + QuotedStr('%' + edtFiltro.Text + '%') + ')'
        else
          vFiltro := vFiltro + '(' + cxgrdCadastroDBTableView1.Columns[I].DataBinding.FieldName + ' like ' + QuotedStr('%' + edtFiltro.Text + '%') + ')';
      except
        on E : Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro('Campo: ' + cxgrdCadastroDBTableView1.Columns[I].DataBinding.FieldName + slineBreak + E.Message, nil), mtWarning, [mbOK], 0);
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
begin
  vOrder := EmptyStr;
  if (fdqryTB_FILTROSFTR_PAGINAR.AsString = 'S') and (fdqryTB_FILTROSFTR_MAX_REG.AsInteger > 0) then
  begin
    for I := 0 to cxgrdCadastroDBTableView1.ColumnCount - 1 do
    begin
      if (cxgrdCadastroDBTableView1.Columns[I].DataBinding.Field = nil) or
         not(cxgrdCadastroDBTableView1.Columns[I].DataBinding.Field.FieldKind = fkData) or
         (cxgrdCadastroDBTableView1.Columns[I].DataBinding.Field.Tag <> 0) or
         (cxgrdCadastroDBTableView1.Columns[I].Tag <> 0) then    // IMPORTANTE para a coluna não participar do filtro é só mudar a Tag do Field para 1
        Continue;
      if (cxgrdCadastroDBTableView1.Columns[I].SortOrder = soAscending) then
      begin
        if (vOrder = EmptyStr) then
          vOrder := vOrder + ' order by ' else vOrder := vOrder + ', ';
        if (trim(cxgrdCadastroDBTableView1.Columns[I].DataBinding.Field.ConstraintErrorMessage) <> EmptyStr) then
          vOrder := vOrder  + (trim(cxgrdCadastroDBTableView1.Columns[I].DataBinding.Field.ConstraintErrorMessage))
        else
          vOrder := vOrder  + cxgrdCadastroDBTableView1.Columns[I].DataBinding.FieldName;
      end
      else
      if (cxgrdCadastroDBTableView1.Columns[I].SortOrder = soDescending) then
      begin
        if (vOrder = EmptyStr) then
          vOrder := vOrder + ' order by ' else vOrder := vOrder +', ';
        if (trim(cxgrdCadastroDBTableView1.Columns[I].DataBinding.Field.ConstraintErrorMessage) <> EmptyStr) then
          vOrder := vOrder  + (trim(cxgrdCadastroDBTableView1.Columns[I].DataBinding.Field.ConstraintErrorMessage) + ' desc')
        else
          vOrder := vOrder  + cxgrdCadastroDBTableView1.Columns[I].DataBinding.FieldName + ' desc' ;
      end;
    end;
  end;
  Result := vOrder;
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



unit UnitfrmGeradorRelatorio;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  Winapi.ShellAPI,

  System.SysUtils,
  System.Variants,
  System.Classes,
  System.ImageList,
  System.Actions,
  System.UITypes,
  DateUtils,
  IniFiles,

  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.ImgList,

  Vcl.ExtCtrls,
  Vcl.ComCtrls,
  Vcl.StdCtrls,
  Vcl.Menus,
  Vcl.Buttons,
  Vcl.AppEvnts,
  Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls,
  Vcl.ActnMan,
  Vcl.ActnMenus,
  Vcl.Mask,
  Vcl.HtmlHelpViewer,
  Vcl.ToolWin,
  Vcl.ActnCtrls,

  Data.DB,

  FMTBcd,
  Provider,
  SqlExpr,
  ClipBrd,

  FireDAC.Comp.Client,
  FireDAC.Comp.DataSet,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Param,
  FireDAC.Stan.Error,
  FireDAC.DatS,
  FireDAC.Phys.Intf,
  FireDAC.DApt.Intf,
  FireDAC.Stan.Async,
  FireDAC.DApt,

  ACBrBase,
  ACBrEnterTab,

  cxGraphics,
  cxLookAndFeels,
  cxLookAndFeelPainters,
  cxButtons,
  cxStyles,
  cxPC,
  cxGridLevel,
  cxGridCustomTableView,
  cxGridDBTableView,
  cxGrid,
  cxTextEdit,
  cxControls,
  cxContainer,
  cxEdit,
  cxCustomData,
  cxDBData,
  cxClasses,
  cxGridCustomView,
  cxGridTableView,
  cxGridCustomPopupMenu,
  cxGridPopupMenu,
  cxGridExportLink,
  cxFilter,
  cxData,
  cxDataStorage,
  cxNavigator,
  cxDrawTextUtils,
  cxMaskEdit,
  cxDropDownEdit,
  cxDBEdit,
  cxLookupEdit,
  cxDBLookupEdit,
  cxDBLookupComboBox,
  cxImageList,
  cxCheckBox,
  cxProgressBar,

  dxCore,
  dxSkinsCore,
  dxSkinsDefaultPainters,
  dxSkinscxPCPainter,
  dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter,
  dxBarBuiltInMenu,
  dxDateRanges,
  dxScrollbarAnnotations,
  dxUIAClasses,

  dxSkinBasic,
  dxSkinBlack,
  dxSkinBlue,
  dxSkinBlueprint,
  dxSkinCaramel,
  dxSkinCoffee,
  dxSkinDarkRoom,
  dxSkinDarkSide,
  dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle,
  dxSkinFoggy,
  dxSkinGlassOceans,
  dxSkinHighContrast,
  dxSkiniMaginary,
  dxSkinLilian,
  dxSkinLiquidSky,
  dxSkinLondonLiquidSky,
  dxSkinMcSkin,
  dxSkinMetropolis,
  dxSkinMetropolisDark,
  dxSkinMoneyTwins,
  dxSkinOffice2007Black,
  dxSkinOffice2007Blue,
  dxSkinOffice2007Green,
  dxSkinOffice2007Pink,
  dxSkinOffice2007Silver,
  dxSkinOffice2010Black,
  dxSkinOffice2010Blue,
  dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray,
  dxSkinOffice2013White,
  dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark,
  dxSkinOffice2019Black,
  dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray,
  dxSkinOffice2019White,
  dxSkinPumpkin,
  dxSkinSeven,
  dxSkinSevenClassic,
  dxSkinSharp,
  dxSkinSharpPlus,
  dxSkinSilver,
  dxSkinSpringTime,
  dxSkinStardust,
  dxSkinSummer2008,
  dxSkinTheAsphaltWorld,
  dxSkinTheBezier,
  dxSkinValentine,
  dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light,
  dxSkinVS2010,
  dxSkinWhiteprint,
  dxSkinWXI,
  dxSkinXmas2008Blue,

  dxPScxGridLnk,
  dxPSCore,
  dxPScxCommon,
  dxPSGlbl,
  dxPSUtl,
  dxPSEngn,
  dxPrnPg,
  dxBkgnd,
  dxWrap,
  dxPrnDev,
  dxPSCompsProvider,
  dxPSFillPatterns,
  dxPSEdgePatterns,
  dxPSPDFExportCore,
  dxPSPDFExport,
  dxPSPrVwStd,
  dxPSPrVwAdv,
  dxPSPrVwRibbon,
  dxPScxPageControlProducer,
  dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers,
  dxPScxExtEditorProducers,

  JvExMask,
  JvToolEdit,
  JvExStdCtrls,
  JvCombobox,

  TDBXtreerelatorio,
  UnitfrmNovaPastaRel,
  UnitfrmNovoRelatorio,
  UPrincipal,
  UClassGlobal,
  UClassImpressoes,
  UDMImpressoes,
  UManImpressoesTela,
  UGeradorRelatorio;
type
  TfrmGeradorRelatorio = class(TForm)
    pnlPrincipal: TPanel;
    lbRelatorios: TLabel;
    LabelEffect1: TLabel;
    Bevel1: TBevel;
    imglst_rel: TImageList;
    tmr_VerificaRel: TTimer;
    SaveDialog1: TSaveDialog;
    pnlTopo: TPanel;
    pnl_treerelpasta: TPanel;
    pnlControle: TPanel;
    pnlRelatorios: TPanel;
    Label1: TLabel;
    lvRelatorios: TListView;
    pnlControleRel: TPanel;
    ACBrEnterTab1: TACBrEnterTab;
    btnNovoFolder: TcxButton;
    btnSubPasta: TcxButton;
    btnRenomearFolder: TcxButton;
    btnApagarFolder: TcxButton;
    btnNovoRelatorio: TcxButton;
    btnNovoApartirOutro: TcxButton;
    btnAlterarLayout: TcxButton;
    btnSalvarComo: TcxButton;
    btnAlterarRelatorio: TcxButton;
    btnAlteraPasta: TcxButton;
    btnApagarRelatorio: TcxButton;
    btnFechar: TcxButton;
    procedure MostraRelatorios(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnNovoFolderClick(Sender: TObject);
    procedure btnApagarFolderClick(Sender: TObject);
    procedure btnSubPastaClick(Sender: TObject);
    procedure btnRenomearFolderClick(Sender: TObject);
    procedure TreeKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure TreeKeyPress(Sender: TObject; var Key: Char);
    procedure tmr_VerificaRelTimer(Sender: TObject);
    procedure btnApagarRelatorioClick(Sender: TObject);
    procedure btnNovoRelatorioClick(Sender: TObject);
    procedure btnAlterarRelatorioClick(Sender: TObject);
    procedure btnAlterarLayoutClick(Sender: TObject);
    procedure btnSalvarComoClick(Sender: TObject);
    procedure btnAlteraPastaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnNovoApartirOutroClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure lvRelatoriosClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
  private
    { Private declarations }
  public
    Tree_PastaRelatorio: TDBXTreeRel;
    ModificouRelatorios: Boolean;
  end;

var
  frmGeradorRelatorio: TfrmGeradorRelatorio;

implementation

uses UnitfrmReconcileError, UnitfrmGeradorRelatorioDesigner, UnitfrmAlteraPasta,
  UDMBase, UDMGeradorRelatorios, UFrmHome, UManRelatorios;

{$R *.dfm}

procedure TfrmGeradorRelatorio.MostraRelatorios(Sender: TObject);
var
  Item: TListItem;
begin
  lvRelatorios.Clear;
  if (assigned(Tree_PastaRelatorio.Selected)) and
    (Tree_PastaRelatorio.Selected.text <> 'Pasta dos Relatórios') then
  begin
    DMGeradorRelatorios.fdqry_relatorios.close;
    DMGeradorRelatorios.fdqry_relatorios.ParamByName('pastamae').Value := Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
    DMGeradorRelatorios.fdqry_relatorios.Open;
    while not DMGeradorRelatorios.fdqry_relatorios.eof do
    begin
      Item := lvRelatorios.Items.Add;
      Item.Caption := DMGeradorRelatorios.fdqry_relatoriosNOME.Value;
      Item.ImageIndex := 4;
      Item.StateIndex := DMGeradorRelatorios.fdqry_relatoriosCDARQUIVO.AsInteger;
      DMGeradorRelatorios.fdqry_relatorios.next;
    end;
  end;
end;

procedure TfrmGeradorRelatorio.TreeKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  MostraRelatorios(Sender);
end;

procedure TfrmGeradorRelatorio.tmr_VerificaRelTimer(Sender: TObject);
begin
  if lvRelatorios.ItemIndex = -1 then
  begin
    btnAlterarRelatorio.enabled := false;
    btnApagarRelatorio.enabled := false;
    btnSalvarComo.enabled := false;
    btnAlteraPasta.enabled := false;
    btnAlterarLayout.enabled := false;
  end
  else
  begin
    btnAlterarRelatorio.enabled := true;
    btnApagarRelatorio.enabled := true;
    btnSalvarComo.enabled := true;
    btnAlteraPasta.enabled := true;
    btnAlterarLayout.enabled := true;
  end;
  if (assigned(Tree_PastaRelatorio.Selected)) and
    (Tree_PastaRelatorio.Selected.text <> 'Pasta dos Relatórios') then
    lbRelatorios.Caption := 'Relatórios na Pasta ' +
      Tree_PastaRelatorio.Selected.text
  else
    lbRelatorios.Caption := 'Relatórios';
end;

procedure TfrmGeradorRelatorio.TreeKeyPress(Sender: TObject; var Key: Char);
begin
  MostraRelatorios(Sender);
end;

procedure TfrmGeradorRelatorio.btnAlteraPastaClick(Sender: TObject);
begin
  DMGeradorRelatorios.fdqry_relatorios.Locate('CDARQUIVO',
    inttostr(lvRelatorios.Items.Item[lvRelatorios.ItemIndex].StateIndex), []);
  frmAlteraPasta := TfrmAlteraPasta.Create(Sender, True);
  try
    if (frmAlteraPasta.ShowModal = mrOk) then
    begin
      ModificouRelatorios := true;
      MostraRelatorios(Sender);
      //frmManRelatorios.ConstruirArvoreRelatorios;
    end;
  finally
    FreeAndNil(frmAlteraPasta);
  end;
end;

procedure TfrmGeradorRelatorio.btnAlterarLayoutClick(Sender: TObject);
var
  Arquivo: String;
  vSkinNative: Boolean;
begin
  Arquivo := ExtractFilePath(Application.ExeName) + 'Rel.fr3';
  DMGeradorRelatorios.fdqry_relatorios.Locate('CDARQUIVO',
  inttostr(lvRelatorios.Items.Item[lvRelatorios.ItemIndex].StateIndex), []);

  DMGeradorRelatorios.fdqry_relatoriosARQUIVO.SaveToFile(Arquivo);
  frmGeradorRelatorioDesigner := TfrmGeradorRelatorioDesigner.Create(Application);
  try
    frmGeradorRelatorioDesigner.Caption := 'Gerador de Relatórios - [' + lvRelatorios.Items.Item[lvRelatorios.ItemIndex].Caption + ']';
    frmGeradorRelatorioDesigner.CodigoForm := 1;
    frmGeradorRelatorioDesigner.frxReport1.LoadFromFile(Arquivo);
//    Application.OnHint := frmGeradorRelatorioDesigner.MostraHint;

    vSkinNative := DMBase.dxskncntrlr1.NativeStyle;
    DMBase.dxskncntrlr1.NativeStyle := True;
    frmGeradorRelatorioDesigner.ShowModal;
  finally
    FreeAndNil(frmGeradorRelatorioDesigner);
    DMBase.dxskncntrlr1.NativeStyle := vSkinNative;
  end;
end;

procedure TfrmGeradorRelatorio.btnAlterarRelatorioClick(Sender: TObject);
begin
  DMGeradorRelatorios.fdqry_relatorios.Locate('CDARQUIVO',
  inttostr(lvRelatorios.Items.Item[lvRelatorios.ItemIndex].StateIndex), []);
  Application.CreateForm(TfrmNovoRelatorio, frmNovoRelatorio);
  try
    frmNovoRelatorio.CodigoForm := 2;
    frmNovoRelatorio.Caption := 'Alterar Relatório';
    frmNovoRelatorio.lbl_nome.Caption := 'Digite o novo nome do relatório:';
    frmNovoRelatorio.lbl_descricao.Caption := 'Digite a nova descrição do relatório:';
    frmNovoRelatorio.edt_nome.text := DMGeradorRelatorios.fdqry_relatoriosNOME.Value;
    frmNovoRelatorio.edt_descricao.text := DMGeradorRelatorios.fdqry_relatoriosDESCRICAO.Value;
    frmNovoRelatorio.chkExportar.Checked := (DMGeradorRelatorios.fdqry_relatoriosEXPORTAR.AsString = 'S');
    frmNovoRelatorio.chkCliente.Checked := (DMGeradorRelatorios.fdqry_relatoriosCLIENTE_APP.AsString = 'S');
    frmNovoRelatorio.chkVendedor.Checked := (DMGeradorRelatorios.fdqry_relatoriosVENDEDOR_APP.AsString = 'S');
    frmNovoRelatorio.chkEmpresa.Checked := (DMGeradorRelatorios.fdqry_relatoriosEMPRESA_APP.AsString = 'S');
    frmNovoRelatorio.chkPeriodo.Checked := (DMGeradorRelatorios.fdqry_relatoriosPERIODO_APP.AsString = 'S');
    if (frmNovoRelatorio.ShowModal = mrOk) then
    begin
      if UGeradorRElatorio.AlterarNomeRelatorio(frmNovoRelatorio.edt_nome.Text,
                                                frmNovoRelatorio.edt_descricao.Text,
                                                frmNovoRelatorio.chkExportar.Checked,
                                                frmNovoRelatorio.chkCliente.Checked,
                                                frmNovoRelatorio.chkEmpresa.Checked,
                                                frmNovoRelatorio.chkVendedor.Checked,
                                                frmNovoRelatorio.chkPeriodo.Checked) then
      begin
        ModificouRelatorios := true;
        MostraRelatorios(Sender);
        //frmManRelatorios.ConstruirArvoreRelatorios;
      end;
    end;
  finally
    FreeAndNil(frmNovoRelatorio);
  end;
end;

procedure TfrmGeradorRelatorio.btnApagarFolderClick(Sender: TObject);
begin
  if (not assigned(Tree_PastaRelatorio.Selected)) or
    (Tree_PastaRelatorio.Selected.text = 'Pasta dos Relatórios') then
    abort;
  if lvRelatorios.Items.Count > 0 then
  begin
    MessageDlg('Existem relatórios na pasta!' + #13 + 'Impossível apagar!',
      mtError, [mbOK], 0);
    abort;
  end;
  if MessageBox(0, Pchar('Deseja excluir a pasta ' +
    Tree_PastaRelatorio.Selected.text + '?'), 'Confirmação', mb_yesno) = id_yes
  then
  begin
    Tree_PastaRelatorio.DeletaConta(Tree_PastaRelatorio.Selected);
    ModificouRelatorios := true;
    //frmManRelatorios.ConstruirArvoreRelatorios;
  end;

end;

procedure TfrmGeradorRelatorio.btnApagarRelatorioClick(Sender: TObject);
var
  Trans: TTransactionDesc;
begin
  if MessageBox(0, Pchar('Deseja excluir o relatório ' + lvRelatorios.Items.Item
    [lvRelatorios.ItemIndex].Caption + '?'), 'Confirmação', mb_yesno) = id_yes
  then
  begin
    DMGeradorRelatorios.fdqry_relatorios.Locate('CDARQUIVO',
    inttostr(lvRelatorios.Items.Item[lvRelatorios.ItemIndex].StateIndex), []);
    DMGeradorRelatorios.fdqry_relatorios.delete;
    if not DMGeradorRelatorios.fdtrnsRel.Active then
      DMGeradorRelatorios.fdtrnsRel.StartTransaction; // Inicio a transacao
    try
      DMGeradorRelatorios.fdtrnsRel.CommitRetaining;
    except
      if DMGeradorRelatorios.fdtrnsRel.Active then
        DMGeradorRelatorios.fdtrnsRel.Rollback;
    end;
    ModificouRelatorios := true;
    MostraRelatorios(Sender);
    //frmManRelatorios.ConstruirArvoreRelatorios;
  end;

end;

procedure TfrmGeradorRelatorio.btnFecharClick(Sender: TObject);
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
      Close;
  except
    Close;
  end;

end;

procedure TfrmGeradorRelatorio.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  tmr_VerificaRel.Enabled := False;

  frmGeradorRelatorio := nil;
  Action := caFree;
end;

procedure TfrmGeradorRelatorio.btnNovoApartirOutroClick(Sender: TObject);
var
  NovoTag, MaiorTagPasta, MaiorTagRel: integer;
  PastaMae: string;
begin
  if not assigned(Tree_PastaRelatorio.Selected) then
  begin
    MessageDlg('Selecione uma pasta mãe!', mtError, [mbOK], 0);
    abort;
  end;
  if Tree_PastaRelatorio.Selected.text = 'Pasta dos Relatórios' then
  begin
    MessageDlg('Selecione uma pasta sem ser o Root!', mtError, [mbOK], 0);
    abort;
  end;
  DMGeradorRelatorios.fdqry_ultimotagpasta.close;
  DMGeradorRelatorios.fdqry_ultimotagpasta.ParamByName('pasta').Value := Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
  DMGeradorRelatorios.fdqry_ultimotagpasta.Open;
  DMGeradorRelatorios.fdqry_ultimotagrel.close;
  DMGeradorRelatorios.fdqry_ultimotagrel.ParamByName('pasta').Value := Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
  DMGeradorRelatorios.fdqry_ultimotagrel.Open;
  if DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.text = '' then
    MaiorTagPasta := 0
  else
    MaiorTagPasta := DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.AsInteger;
  if DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.text = '' then
    MaiorTagRel := 0
  else
    MaiorTagRel := DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.AsInteger;
  if (MaiorTagPasta = 0) and (MaiorTagRel = 0) then
    NovoTag := strtoint(Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected) + '01')
  else
  begin
    if length(Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected)) = 4
    then
    begin
      if MaiorTagPasta > MaiorTagRel then
        NovoTag := strtoint('12' + copy(DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.Value, 3, 2) + formatfloat('00',
          strtofloat(copy(DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.Value, 5, 2)) + 1))
      else if MaiorTagRel > MaiorTagPasta then
        NovoTag := strtoint('12' + copy(DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.Value, 3, 2)
        + formatfloat('00', strtofloat(copy(DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.Value, 5, 2)) + 1));

      if (copy(inttostr(MaiorTagPasta), 5, 2) = '99') or
        (copy(inttostr(MaiorTagRel), 5, 2) = '99') then
      begin
        MessageDlg('Não é possível inserir mais relatórios!', mtError,
          [mbOK], 0);
        abort;
      end;
    end
    else if length(Tree_PastaRelatorio.PegaCdPasta
      (Tree_PastaRelatorio.Selected)) = 6 then
    begin
      if MaiorTagPasta > MaiorTagRel then
        NovoTag := strtoint('12' + copy(DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.Value, 3,
          4) + formatfloat('00',
          strtofloat(copy(DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.Value, 7, 2)) + 1))
      else if MaiorTagRel > MaiorTagPasta then
        NovoTag := strtoint('12' + copy(DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.Value, 3, 4)
          + formatfloat('00', strtofloat(copy(DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.Value,
          7, 2)) + 1));

      if (copy(inttostr(MaiorTagPasta), 7, 2) = '99') or
        (copy(inttostr(MaiorTagRel), 7, 2) = '99') then
      begin
        MessageDlg('Não é possível inserir mais relatórios!', mtError,
          [mbOK], 0);
        abort;
      end;
    end;
  end;
  Application.CreateForm(TfrmNovoRelatorio, frmNovoRelatorio);
  try
    frmNovoRelatorio.TagNovoRel := NovoTag;
    frmNovoRelatorio.CodigoForm := 5;
    frmNovoRelatorio.Tag := 999;
    frmNovoRelatorio.Caption := 'Novo Relatório';
    frmNovoRelatorio.lbl_nome.Caption := 'Digite o nome do novo relatório:';
    frmNovoRelatorio.lbl_descricao.Caption := 'Digite a descrição do novo relatório:';
    PastaMae := Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.selected);
    if (frmNovoRelatorio.ShowModal = mrOk) then
    begin
      if (UGeradorRElatorio.NovoRelatorioApartirFR3(PastaMae,
                                                    frmNovoRelatorio.edt_nome.Text,
                                                    frmNovoRelatorio.edt_descricao.Text,
                                                    NovoTag,
                                                    frmNovoRelatorio.chkEXPORTAR.Checked)) Then
      begin
        ModificouRelatorios := true;
        MostraRelatorios(Sender);
        //frmManRelatorios.ConstruirArvoreRelatorios;
      end;
    end;
  finally
    FreeAndNil(frmNovoRelatorio);
  end;
end;


procedure TfrmGeradorRelatorio.btnNovoFolderClick(Sender: TObject);
var
  NovoTag: integer;
  PastaMae: string;
begin
  DMGeradorRelatorios.fdqry_ultimotagpasta.close;
  DMGeradorRelatorios.fdqry_ultimotagpasta.ParamByName('pasta').Value := '12';
  DMGeradorRelatorios.fdqry_ultimotagpasta.Open;
  if (DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.text = '') then
    NovoTag := 1201
  else
    NovoTag := strtoint('12' + formatfloat('00',
      strtofloat(copy(DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.Value, 3, 4)) + 1));
  if copy(DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.Value, 3, 4) = '97' then
  begin
    MessageDlg('Não é possível inserir mais pastas!', mtError, [mbOK], 0);
    abort;
  end;
//  frmNovaPastaRel := TfrmNovaPastaRel.Create(Self);
  Application.CreateForm(TfrmNovaPastaRel, frmNovaPastaRel);
  try
    frmNovaPastaRel.TagNovaPasta := NovoTag;
    frmNovaPastaRel.CodigoForm := 1;
    if (frmNovaPastaRel.ShowModal = mrOK) then
    begin
      Tree_PastaRelatorio.InsereConta(inttostr(NovoTag),'12',frmNovaPastaRel.edt_nome.Text,frmNovaPastaRel.edt_descricao.text, iif(frmNovaPastaRel.chkInvisivel.Checked, 'S', 'N'));
      ModificouRelatorios := true;

    end;
  finally
    FreeAndNil(frmNovaPastaRel);
  end;
end;

procedure TfrmGeradorRelatorio.btnNovoRelatorioClick(Sender: TObject);
var
  NovoTag, MaiorTagPasta, MaiorTagRel: integer;
  PastaMae: string;
begin
  if not assigned(Tree_PastaRelatorio.Selected) then
  begin
    MessageDlg('Selecione uma pasta mãe!', mtError, [mbOK], 0);
    abort;
  end;
  if Tree_PastaRelatorio.Selected.text = 'Pasta dos Relatórios' then
  begin
    MessageDlg('Selecione uma pasta sem ser o Root!', mtError, [mbOK], 0);
    abort;
  end;
  if not FileExists(ExtractFilePath(Application.ExeName) + 'Rel.dll') then
  begin
    MessageDlg('O arquivo Rel.dll não foi encontrado!' + #13 +
      'Impossível criar relatório.', mtError, [mbOK], 0);
    abort;
  end;
  DMGeradorRelatorios.fdqry_ultimotagpasta.close;
  DMGeradorRelatorios.fdqry_ultimotagpasta.ParamByName('pasta').Value :=
    Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
  DMGeradorRelatorios.fdqry_ultimotagpasta.Open;
  DMGeradorRelatorios.fdqry_ultimotagrel.close;
  DMGeradorRelatorios.fdqry_ultimotagrel.ParamByName('pasta').Value := Tree_PastaRelatorio.PegaCdPasta
    (Tree_PastaRelatorio.Selected);
  DMGeradorRelatorios.fdqry_ultimotagrel.Open;
  if DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.text = '' then
    MaiorTagPasta := 0
  else
    MaiorTagPasta := DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.AsInteger;
  if DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.text = '' then
    MaiorTagRel := 0
  else
    MaiorTagRel := DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.AsInteger;
  if (MaiorTagPasta = 0) and (MaiorTagRel = 0) then
    NovoTag := strtoint(Tree_PastaRelatorio.PegaCdPasta
      (Tree_PastaRelatorio.Selected) + '01')
  else
  begin
    if length(Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected)) = 4
    then
    begin
      if MaiorTagPasta > MaiorTagRel then
        NovoTag := strtoint('12' + copy(DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.Value, 3,
          2) + formatfloat('00',
          strtofloat(copy(DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.Value, 5, 2)) + 1))
      else if MaiorTagRel > MaiorTagPasta then
        NovoTag := strtoint('12' + copy(DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.Value, 3, 2)
          + formatfloat('00', strtofloat(copy(DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.Value,
          5, 2)) + 1));

      if (copy(inttostr(MaiorTagPasta), 5, 2) = '99') or
        (copy(inttostr(MaiorTagRel), 5, 2) = '99') then
      begin
        MessageDlg('Não é possível inserir mais relatórios!', mtError,
          [mbOK], 0);
        abort;
      end;
    end
    else if length(Tree_PastaRelatorio.PegaCdPasta
      (Tree_PastaRelatorio.Selected)) = 6 then
    begin
      if MaiorTagPasta > MaiorTagRel then
        NovoTag := strtoint('12' + copy(DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.Value, 3,
          4) + formatfloat('00',
          strtofloat(copy(DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.Value, 7, 2)) + 1))
      else if MaiorTagRel > MaiorTagPasta then
        NovoTag := strtoint('12' + copy(DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.Value, 3, 4)
          + formatfloat('00', strtofloat(copy(DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.Value,
          7, 2)) + 1));

      if (copy(inttostr(MaiorTagPasta), 7, 2) = '99') or
        (copy(inttostr(MaiorTagRel), 7, 2) = '99') then
      begin
        MessageDlg('Não é possível inserir mais relatórios!', mtError,
          [mbOK], 0);
        abort;
      end;
    end;
  end;
  Application.CreateForm(TfrmNovoRelatorio, frmNovoRelatorio);
  try
    frmNovoRelatorio.TagNovoRel := NovoTag;
    frmNovoRelatorio.CodigoForm := 1;
    frmNovoRelatorio.Caption := 'Novo Relatório';
    frmNovoRelatorio.lbl_nome.Caption := 'Digite o nome do novo relatório:';
    frmNovoRelatorio.lbl_descricao.Caption := 'Digite a descrição do novo relatório:';
    PastaMae := Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.selected);
    if (frmNovoRelatorio.ShowModal = mrOk) then
    begin
      if UGeradorRElatorio.NovoRelatorio(PastaMae,
                                         frmNovoRelatorio.edt_nome.Text,
                                         frmNovoRelatorio.edt_descricao.Text,
                                         NovoTag,
                                         frmNovoRelatorio.chkEXPORTAR.Checked,
                                         frmNovoRelatorio.chkCliente.Checked,
                                         frmNovoRelatorio.chkEmpresa.Checked,
                                         frmNovoRelatorio.chkVendedor.Checked,
                                         frmNovoRelatorio.chkPeriodo.Checked) then
      begin
        ModificouRelatorios := true;
        MostraRelatorios(Sender);
        //frmManRelatorios.ConstruirArvoreRelatorios;
      end;
    end;
  finally
    FreeAndNil(frmNovoRelatorio);
  end;
end;

procedure TfrmGeradorRelatorio.btnRenomearFolderClick(Sender: TObject);
begin
  if (not assigned(Tree_PastaRelatorio.Selected)) or
    (Tree_PastaRelatorio.Selected.text = 'Pasta dos Relatórios') then
    abort;
//  frmNovaPastaRel := TfrmNovaPastaRel.Create(Application);
  Application.CreateForm(TfrmNovaPastaRel, frmNovaPastaRel);
  try
    frmNovaPastaRel.Caption := 'Renomear Pasta';
    frmNovaPastaRel.lbl_nome.Caption := 'Digite o novo nome da pasta:';
    frmNovaPastaRel.lbl_descricao.Caption := 'Digite a nova descrição da pasta:';
    frmNovaPastaRel.Node := Tree_PastaRelatorio.Selected;
    frmNovaPastaRel.edt_nome.text := Tree_PastaRelatorio.Selected.text;
    frmNovaPastaRel.chkInvisivel.Checked := (Tree_PastaRelatorio.BuscaInvisivel(Tree_PastaRelatorio.Selected) = 'S') ;
    if (frmNovaPastaRel.ShowModal = mrOk) then
    begin
      Tree_PastaRelatorio.RenomeiaConta(Tree_PastaRelatorio.Selected,frmNovaPastaRel.edt_nome.text,frmNovaPastaRel.edt_descricao.text, iif(frmNovaPastaRel.chkInvisivel.Checked, 'S', 'N'));
      ModificouRelatorios := true;
      //frmManRelatorios.ConstruirArvoreRelatorios;
    end;
  finally
    FreeAndNil(frmNovaPastaRel);
  end;
end;

procedure TfrmGeradorRelatorio.btnSalvarComoClick(Sender: TObject);
var
  NovoTag, MaiorTagPasta, MaiorTagRel: integer;
  PastaMae: String;
begin
  DMGeradorRelatorios.fdqry_ultimotagpasta.close;
  DMGeradorRelatorios.fdqry_ultimotagpasta.ParamByName('pasta').Value :=
    Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
  DMGeradorRelatorios.fdqry_ultimotagpasta.Open;
  DMGeradorRelatorios.fdqry_ultimotagrel.close;
  DMGeradorRelatorios.fdqry_ultimotagrel.ParamByName('pasta').Value := Tree_PastaRelatorio.PegaCdPasta
    (Tree_PastaRelatorio.Selected);
  DMGeradorRelatorios.fdqry_ultimotagrel.Open;

  if DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.text = '' then
    MaiorTagPasta := 0
  else
    MaiorTagPasta := DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.AsInteger;
  if DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.text = '' then
    MaiorTagRel := 0
  else
    MaiorTagRel := DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.AsInteger;
  if (MaiorTagPasta = 0) and (MaiorTagRel = 0) then
    NovoTag := strtoint(Tree_PastaRelatorio.PegaCdPasta
      (Tree_PastaRelatorio.Selected) + '01')
  else
  begin
    if length(Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected)) = 4
    then
    begin
      if MaiorTagPasta > MaiorTagRel then
        NovoTag := strtoint('12' + copy(DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.Value, 3,
          2) + formatfloat('00',
          strtofloat(copy(DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.Value, 5, 2)) + 1))
      else if MaiorTagRel > MaiorTagPasta then
        NovoTag := strtoint('12' + copy(DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.Value, 3, 2)
          + formatfloat('00', strtofloat(copy(DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.Value,
          5, 2)) + 1));

      if (copy(inttostr(MaiorTagPasta), 5, 2) = '99') or
        (copy(inttostr(MaiorTagRel), 5, 2) = '99') then
      begin
        MessageDlg('Não é possível inserir mais relatórios!', mtError,
          [mbOK], 0);
        abort;
      end;
    end
    else if length(Tree_PastaRelatorio.PegaCdPasta
      (Tree_PastaRelatorio.Selected)) = 6 then
    begin
      if MaiorTagPasta > MaiorTagRel then
        NovoTag := strtoint('12' + copy(DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.Value, 3,
          4) + formatfloat('00',
          strtofloat(copy(DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.Value, 7, 2)) + 1))
      else if MaiorTagRel > MaiorTagPasta then
        NovoTag := strtoint('12' + copy(DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.Value, 3, 4)
          + formatfloat('00', strtofloat(copy(DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.Value,
          7, 2)) + 1));

      if (copy(inttostr(MaiorTagPasta), 7, 2) = '99') or
        (copy(inttostr(MaiorTagRel), 7, 2) = '99') then
      begin
        MessageDlg('Não é possível inserir mais relatórios!', mtError,
          [mbOK], 0);
        abort;
      end;
    end;
  end;
  DMGeradorRelatorios.fdqry_relatorios.Locate('CDARQUIVO',
  inttostr(lvRelatorios.Items.Item[lvRelatorios.ItemIndex].StateIndex), []);
  Application.CreateForm(TfrmNovoRelatorio, frmNovoRelatorio);
  try
    frmNovoRelatorio.TagNovoRel := NovoTag;
    frmNovoRelatorio.CodigoForm := 3;
    frmNovoRelatorio.Caption := 'Salvar Relatório Como...';
    frmNovoRelatorio.lbl_nome.Caption := 'Digite o nome do relatório:';
    frmNovoRelatorio.lbl_descricao.Caption := 'Digite a descrição do relatório:';
    frmNovoRelatorio.edt_nome.text := DMGeradorRelatorios.fdqry_relatoriosNOME.Value;
    frmNovoRelatorio.edt_descricao.text := DMGeradorRelatorios.fdqry_relatoriosDESCRICAO.Value;
    PastaMae := Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.selected);
    if (frmNovoRelatorio.ShowModal = mrOk) then
    begin
      if lvRelatorios.Items.Item[lvRelatorios.ItemIndex].Caption = frmNovoRelatorio.edt_nome.text then
      begin
        MessageDlg('Já existe um relatório com esse nome! Altere o nome e tente novamente!', mtWarning, [mbOK], 0);
        abort;
      end;
      if UGeradorRElatorio.SalvarComo(PastaMae, frmNovoRelatorio.edt_nome.Text, frmNovoRelatorio.edt_descricao.Text, NovoTag) then
      begin
        ModificouRelatorios := true;
        MostraRelatorios(Sender);
        //frmManRelatorios.ConstruirArvoreRelatorios;
      end;
    end;
  finally
    FreeAndNil(frmNovoRelatorio);
  end;
end;

procedure TfrmGeradorRelatorio.btnSubPastaClick(Sender: TObject);
var
  NovoTag, MaiorTagPasta, MaiorTagRel: integer;
  PastaMae: string;
begin
  if not assigned(Tree_PastaRelatorio.Selected) then
  begin
    MessageDlg('Selecione uma pasta mãe!', mtError, [mbOK], 0);
    abort;
  end;
  if Tree_PastaRelatorio.Selected.text = 'Pasta dos Relatórios' then
  begin
    MessageDlg('Selecione uma conta sem ser o Root!', mtError, [mbOK], 0);
    abort;
  end;
  if length(Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected)) = 6
  then
  begin
    MessageDlg('Essa pasta não pode possuir sub-pastas!', mtError, [mbOK], 0);
    abort;
  end;
  DMGeradorRelatorios.fdqry_ultimotagpasta.close;
  DMGeradorRelatorios.fdqry_ultimotagpasta.ParamByName('pasta').Value :=
    Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
  DMGeradorRelatorios.fdqry_ultimotagpasta.Open;
  DMGeradorRelatorios.fdqry_ultimotagrel.close;
  DMGeradorRelatorios.fdqry_ultimotagrel.ParamByName('pasta').Value := Tree_PastaRelatorio.PegaCdPasta
    (Tree_PastaRelatorio.Selected);
  DMGeradorRelatorios.fdqry_ultimotagrel.Open;
  if DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.text = '' then
    MaiorTagPasta := 0
  else
    MaiorTagPasta := DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.AsInteger;
  if DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.text = '' then
    MaiorTagRel := 0
  else
    MaiorTagRel := DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.AsInteger;
  if (MaiorTagPasta = 0) and (MaiorTagRel = 0) then
    NovoTag := strtoint(Tree_PastaRelatorio.PegaCdPasta
      (Tree_PastaRelatorio.Selected) + '01')
  else
  begin
    if MaiorTagPasta > MaiorTagRel then
      NovoTag := strtoint('12' + copy(DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.Value, 3, 2)
        + formatfloat('00', strtofloat(copy(DMGeradorRelatorios.fdqry_ultimotagpastaMAIORPASTA.Value,
        5, 2)) + 1))
    else if MaiorTagRel > MaiorTagPasta then
      NovoTag := strtoint('12' + copy(DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.Value, 3, 2) +
        formatfloat('00', strtofloat(copy(DMGeradorRelatorios.fdqry_ultimotagrelMAIORPASTA.Value, 5,
        2)) + 1));
  end;
  if (copy(inttostr(MaiorTagPasta), 5, 2) = '99') or
    (copy(inttostr(MaiorTagRel), 5, 2) = '99') then
  begin
    MessageDlg('Não é possível inserir mais sub-pastas!', mtError, [mbOK], 0);
    abort;
  end;
  Application.CreateForm(TfrmNovaPastaRel, frmNovaPastaRel);
  try
    frmNovaPastaRel.TagNovaPasta := NovoTag;
    frmNovaPastaRel.CodigoForm := 2;
    frmNovaPastaRel.Caption := 'Nova Sub-Pasta';
    frmNovaPastaRel.lbl_nome.Caption := 'Digite o nome da nova sub-pasta:';
    frmNovaPastaRel.lbl_descricao.Caption :=
      'Digite a descrição da nova sub-pasta:';
    if (frmNovaPastaRel.ShowModal = mrOk) then
    begin
      PastaMae := Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.selected);
      Tree_PastaRelatorio.InsereConta(inttostr(NovoTag),PastaMae,frmNovaPastaRel.edt_nome.Text,frmNovaPastaRel.edt_descricao.text, iif(frmNovaPastaRel.chkInvisivel.Checked, 'S', 'N'));
      ModificouRelatorios := true;
      //frmManRelatorios.ConstruirArvoreRelatorios;
    end;
  finally
    FreeAndNil(frmNovaPastaRel);
  end;
end;


procedure TfrmGeradorRelatorio.FormCreate(Sender: TObject);
begin
  LockWindowUpdate(Self.Handle);
  try
    Screen.Cursor := crSQLWait;
    ModificouRelatorios := false;
    Tree_PastaRelatorio := TDBXTreeRel.Create(Self);
    Tree_PastaRelatorio.Parent := pnl_treerelpasta;
    Tree_PastaRelatorio.align := alClient;
    Tree_PastaRelatorio.Connection := DMBase.fdconBase;
    Tree_PastaRelatorio.Transaction := DMGeradorRelatorios.fdtrnsRel;
    Tree_PastaRelatorio.MostrarInvisivel := True;
    Tree_PastaRelatorio.Tabela := 'RELATORIOPASTA';
    Tree_PastaRelatorio.Images := imglst_rel;
    Tree_PastaRelatorio.StateImages := imglst_rel;
    Tree_PastaRelatorio.BuildTree('Pasta dos Relatórios');
    Tree_PastaRelatorio.ReadOnly := True;
    Tree_PastaRelatorio.OnClick := MostraRelatorios;
    Tree_PastaRelatorio.OnKeyPress := TreeKeyPress;
    Tree_PastaRelatorio.OnKeyUp := TreeKeyUp;
    Screen.Cursor := crDefault;
    Tree_PastaRelatorio.FullExpand;
    Self.WindowState := wsMaximized;
    Self.BringToFront;
  finally
    LockWindowUpdate(0);
  end;
end;

procedure TfrmGeradorRelatorio.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = vk_escape) then
    btnFechar.Click
  else
  if (Key = vk_F1) and (btnNovoFolder.Enabled) and (btnNovoFolder.Visible) then
    btnNovoFolder.Click
  else
  if (Key = vk_F2) and (btnSubPasta.Enabled) and (btnSubPasta.Visible) then
    btnSubPasta.Click
  else
  if (Key = vk_F3) and (btnRenomearFolder.Enabled) and (btnRenomearFolder.Visible) then
    btnRenomearFolder.Click
  else
  if (Key = vk_F4) and (btnApagarFolder.Enabled) and (btnApagarFolder.Visible) then
    btnApagarFolder.Click
  else
  if (Key = vk_F5) and (btnNovoRelatorio.Enabled) and (btnNovoRelatorio.Visible) then
    btnNovoRelatorio.Click
  else
  if (Key = vk_F6) and (btnNovoApartirOutro.Enabled) and (btnNovoApartirOutro.Visible) then
    btnNovoApartirOutro.Click
  else
  if (Key = vk_F7) and (btnAlterarLayout.Enabled) and (btnAlterarLayout.Visible) then
    btnAlterarLayout.Click
  else
  if (Key = vk_F8) and (btnSalvarComo.Enabled) and (btnSalvarComo.Visible) then
    btnSalvarComo.Click
  else
  if (Key = vk_F9) and (btnAlterarRelatorio.Enabled) and (btnAlterarRelatorio.Visible) then
    btnAlterarRelatorio.Click
  else
  if (Key = vk_F10) and (btnAlteraPasta.Enabled) and (btnAlteraPasta.Visible) then
    btnAlteraPasta.Click
  else
  if (Key = vk_F11) and (btnApagarRelatorio.Enabled) and (btnApagarRelatorio.Visible) then
    btnApagarRelatorio.Click;
end;

procedure TfrmGeradorRelatorio.lvRelatoriosClick(Sender: TObject);
begin
    try
    lvRelatorios.hint := inttostr(lvRelatorios.Items.Item[lvRelatorios.ItemIndex].StateIndex);
    except

    end;
end;

end.


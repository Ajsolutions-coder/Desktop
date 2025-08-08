unit UnitfrmGeradorSQL;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ImgList, DB, ExtCtrls, ComCtrls, StdCtrls,
  TDBXtreeSQL, FMTBcd, DBClient, Provider, SqlExpr,
  System.ImageList, FireDAC.Comp.Client, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, ACBrBase, ACBrEnterTab, UnitfrmNovaPastaRelSQL,
  UnitfrmNovoSQL,
  UFrmConsultaSQL, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxButtons, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, dxBarBuiltInMenu,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxGridDBChartView, cxCustomData,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TfrmGeradorSQL = class(TForm)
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
    btnNovoRelatorio: TcxButton;
    btnNovoApartirOutro: TcxButton;
    btnAlterarLayout: TcxButton;
    btnSalvarComo: TcxButton;
    btnAlteraPasta: TcxButton;
    btnApagarRelatorio: TcxButton;
    btnFechar: TcxButton;
    btnAbrir: TcxButton;
    cdsExport: TClientDataSet;
    dstPExport: TDataSetProvider;
    cdsExportNome: TStringField;
    cdsExportDescricao: TStringField;
    cdsExportSQL: TBlobField;
    cdsExportGRID: TBlobField;
    cdsExportTimer: TIntegerField;
    btnApagarFolder: TcxButton;
    btnRenomearFolder: TcxButton;
    btnSubPasta: TcxButton;
    btnNovoFolder: TcxButton;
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
    procedure btnAlterarLayoutClick(Sender: TObject);
    procedure btnSalvarComoClick(Sender: TObject);
    procedure btnAlteraPastaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnNovoApartirOutroClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnAbrirClick(Sender: TObject);
  private
    function IIf(Expressao, ParteTRUE, ParteFALSE: Variant): Variant;
    { Private declarations }
  public
    Tree_PastaRelatorio: TDBXTreeTelaSQL;
    ModificouRelatorios: Boolean;
  end;

var
  frmGeradorSQL: TfrmGeradorSQL;

implementation

uses UnitfrmAlteraPastaSQL,
  UDMGeradorSQL, UGeradorSQL, UPrincipal, UDMBase, UFrmHome;

{$R *.dfm}

procedure TfrmGeradorSQL.MostraRelatorios(Sender: TObject);
var
  Item: TListItem;
begin
  lvRelatorios.Clear;
  if (assigned(Tree_PastaRelatorio.Selected)) and
    (Tree_PastaRelatorio.Selected.Text <> 'Pasta de Telas Personalizadas') then
  begin
    DMGeradorSQL.fdqry_relatorios.close;
    DMGeradorSQL.fdqry_relatorios.ParamByName('pastamae').Value :=
      Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
    DMGeradorSQL.fdqry_relatorios.Open;
    while not DMGeradorSQL.fdqry_relatorios.eof do
    begin
      Item := lvRelatorios.Items.Add;
      Item.Caption := DMGeradorSQL.fdqry_relatoriosNOME.Value;
      Item.ImageIndex := 4;
      Item.StateIndex := DMGeradorSQL.fdqry_relatoriosCDARQUIVO.AsInteger;
      DMGeradorSQL.fdqry_relatorios.next;
    end;
  end;
end;

procedure TfrmGeradorSQL.TreeKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  MostraRelatorios(Sender);
end;

procedure TfrmGeradorSQL.tmr_VerificaRelTimer(Sender: TObject);
begin
  if lvRelatorios.ItemIndex = -1 then
  begin
    btnAbrir.enabled := false;
    btnApagarRelatorio.enabled := false;
    btnSalvarComo.enabled := false;
    btnAlteraPasta.enabled := false;
    btnAlterarLayout.enabled := false;
  end
  else
  begin
    btnAbrir.enabled := true;
    btnApagarRelatorio.enabled := true;
    btnSalvarComo.enabled := true;
    btnAlteraPasta.enabled := true;
    btnAlterarLayout.enabled := true;
  end;
  if (assigned(Tree_PastaRelatorio.Selected)) and
    (Tree_PastaRelatorio.Selected.Text <> 'Pasta dos Relatórios') then
    lbRelatorios.Caption := 'Relatórios na Pasta ' +
      Tree_PastaRelatorio.Selected.Text
  else
    lbRelatorios.Caption := 'Relatórios';
end;

procedure TfrmGeradorSQL.TreeKeyPress(Sender: TObject; var Key: Char);
begin
  MostraRelatorios(Sender);
end;

procedure TfrmGeradorSQL.btnAlteraPastaClick(Sender: TObject);
begin
  DMGeradorSQL.fdqry_relatorios.Locate('CDARQUIVO',
    inttostr(lvRelatorios.Items.Item[lvRelatorios.ItemIndex].StateIndex), []);
  frmAlteraPastaSQL := TfrmAlteraPastaSQL.Create(Sender, true);
  try
    if (frmAlteraPastaSQL.ShowModal = mrOk) then
    begin
      ModificouRelatorios := true;
      MostraRelatorios(Sender);
//      frmManTelaRelatorios.ConstruirArvoreTelasPersonalizadas;;
    end;
  finally
    FreeAndNil(frmAlteraPastaSQL);
  end;
end;

procedure TfrmGeradorSQL.btnAlterarLayoutClick(Sender: TObject);
begin
  DMGeradorSQL.fdqry_relatorios.Locate('CDARQUIVO',
    inttostr(lvRelatorios.Items.Item[lvRelatorios.ItemIndex].StateIndex), []);

  Application.CreateForm(TfrmNovoSQL, frmNovoSQL);
  try
    frmNovoSQL.CodigoForm := 2;
    frmNovoSQL.Caption := 'Alterar SQL';
    frmNovoSQL.lbl_nome.Caption := 'Digite o novo nome do SQL:';
    frmNovoSQL.lbl_descricao.Caption := 'Digite a nova descrição do SQL:';
    frmNovoSQL.edt_nome.Text := DMGeradorSQL.fdqry_relatoriosNOME.Value;
    frmNovoSQL.edt_descricao.Text :=
      DMGeradorSQL.fdqry_relatoriosDESCRICAO.Value;
    frmNovoSQL.memSQL.Text := DMGeradorSQL.fdqry_relatoriosARQUIVO.asstring;
    frmNovoSQL.sp_timer.Value := DMGeradorSQL.fdqry_relatoriosTIMER.Value;

    if DMGeradorSQL.fdqry_relatoriosAlerta.asString = 'S' then
    frmNovoSQL.chkAlerta.Checked:= true
    else
    frmNovoSQL.chkAlerta.Checked:= false;

    if DMGeradorSQL.fdqry_relatoriosExportar.asString = 'S' then
      frmNovoSQL.chkExportar.Checked:= true
    else
      frmNovoSQL.chkExportar.Checked:= false;


    if (frmNovoSQL.ShowModal = mrOk) then
    begin
      if (UGeradorSQL.AlterarNomeSQL(frmNovoSQL.edt_nome.Text,
                                    frmNovoSQL.edt_descricao.Text,
                                    frmNovoSQL.memSQL.lines.text,
                                    frmNovoSQL.sp_timer.Value,
                                    iif(frmNovoSQL.chkAlerta.Checked, 'S', 'N'),
                                    iif(frmNovoSQL.chkExportar.Checked, 'S', 'N'))) then
      begin
        ModificouRelatorios := true;
        MostraRelatorios(Sender);
        //frmManTelaRelatorios.ConstruirArvoreTelasPersonalizadas;;
      end;
    end;
  finally
    FreeAndNil(frmNovoSQL);
  end;
end;

procedure TfrmGeradorSQL.btnApagarFolderClick(Sender: TObject);
begin
  if (not assigned(Tree_PastaRelatorio.Selected)) or
    (Tree_PastaRelatorio.Selected.Text = 'Pasta dos SQLs') then
    abort;
  if lvRelatorios.Items.Count > 0 then
  begin
    MessageDlg('Existem SQLs na pasta!' + #13 + 'Impossível apagar!', mtError,
      [mbOK], 0);
    abort;
  end;
  if MessageBox(0, Pchar('Deseja excluir a pasta ' +
    Tree_PastaRelatorio.Selected.Text + '?'), 'Confirmação', mb_yesno) = id_yes
  then
  begin
    Tree_PastaRelatorio.DeletaConta(Tree_PastaRelatorio.Selected);
    ModificouRelatorios := true;
    //frmManTelaRelatorios.ConstruirArvoreTelasPersonalizadas;;
  end;

end;

procedure TfrmGeradorSQL.btnApagarRelatorioClick(Sender: TObject);
var
  Trans: TTransactionDesc;
begin
  if MessageBox(0, Pchar('Deseja excluir o SQL ' + lvRelatorios.Items.Item
    [lvRelatorios.ItemIndex].Caption + '?'), 'Confirmação', mb_yesno) = id_yes
  then
  begin
    DMGeradorSQL.fdqry_relatorios.Locate('CDARQUIVO',
      inttostr(lvRelatorios.Items.Item[lvRelatorios.ItemIndex].StateIndex), []);
    DMGeradorSQL.fdqry_relatorios.delete;
    if not DMGeradorSQL.fdtrnsSQL.Active then
      DMGeradorSQL.fdtrnsSQL.StartTransaction; // Inicio a transacao
    try
      DMGeradorSQL.fdtrnsSQL.CommitRetaining;
    except
      if DMGeradorSQL.fdtrnsSQL.Active then
        DMGeradorSQL.fdtrnsSQL.Rollback;
    end;
    ModificouRelatorios := true;
    MostraRelatorios(Sender);
    //frmManTelaRelatorios.ConstruirArvoreTelasPersonalizadas;;
  end;

end;

procedure TfrmGeradorSQL.btnFecharClick(Sender: TObject);
begin
  keybd_event(27, 0, KEYEVENTF_EXTENDEDKEY, 0);
  keybd_event(27, 0, KEYEVENTF_KEYUP, 0);
end;

procedure TfrmGeradorSQL.btnNovoApartirOutroClick(Sender: TObject);

var
  NovoTag, MaiorTagPasta, MaiorTagRel: integer;
  PastaMae, FileName: string;
  OpenDialog: TOpenDialog;
begin
  if not assigned(Tree_PastaRelatorio.Selected) then
  begin
    MessageDlg('Selecione uma pasta mãe!', mtError, [mbOK], 0);
    abort;
  end;
  if Tree_PastaRelatorio.Selected.Text = 'Pasta dos SQLs' then
  begin
    MessageDlg('Selecione uma pasta sem ser o Root!', mtError, [mbOK], 0);
    abort;
  end;
  DMGeradorSQL.fdqry_ultimotagpasta.close;
  DMGeradorSQL.fdqry_ultimotagpasta.ParamByName('pasta').Value := Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
  DMGeradorSQL.fdqry_ultimotagpasta.Open;
  DMGeradorSQL.fdqry_ultimotagrel.close;
  DMGeradorSQL.fdqry_ultimotagrel.ParamByName('pasta').Value := Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
  DMGeradorSQL.fdqry_ultimotagrel.Open;
  if DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.Text = '' then
    MaiorTagPasta := 0
  else
    MaiorTagPasta := DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.AsInteger;
  if DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.Text = '' then
    MaiorTagRel := 0
  else
    MaiorTagRel := DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.AsInteger;
  if (MaiorTagPasta = 0) and (MaiorTagRel = 0) then
    NovoTag := strtoint(Tree_PastaRelatorio.PegaCdPasta
      (Tree_PastaRelatorio.Selected) + '01')
  else
  begin
    if length(Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected)) = 4
    then
    begin
      if MaiorTagPasta > MaiorTagRel then
        NovoTag :=
          strtoint('12' + copy(DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.Value, 3, 2) + formatfloat('00',
          strtofloat(copy(DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.Value, 5, 2)) + 1))
      else if MaiorTagRel > MaiorTagPasta then
        NovoTag :=
          strtoint('12' + copy(DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.Value, 3, 2) + formatfloat('00',
          strtofloat(copy(DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.Value, 5, 2)) + 1));

      if (copy(inttostr(MaiorTagPasta), 5, 2) = '99') or
        (copy(inttostr(MaiorTagRel), 5, 2) = '99') then
      begin
        MessageDlg('Não é possível inserir mais SQLs!', mtError, [mbOK], 0);
        abort;
      end;
    end
    else if length(Tree_PastaRelatorio.PegaCdPasta
      (Tree_PastaRelatorio.Selected)) = 6 then
    begin
      if MaiorTagPasta > MaiorTagRel then
        NovoTag :=
          strtoint('12' + copy(DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.Value, 3, 4) + formatfloat('00',
          strtofloat(copy(DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.Value, 7, 2)) + 1))
      else if MaiorTagRel > MaiorTagPasta then
        NovoTag :=
          strtoint('12' + copy(DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.Value, 3, 4) + formatfloat('00',
          strtofloat(copy(DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.Value, 7, 2)) + 1));

      if (copy(inttostr(MaiorTagPasta), 7, 2) = '99') or
        (copy(inttostr(MaiorTagRel), 7, 2) = '99') then
      begin
        MessageDlg('Não é possível inserir mais SQLs!', mtError, [mbOK], 0);
        abort;
      end;
    end;
  end;

  OpenDialog := TOpenDialog.Create(nil);
  OpenDialog.InitialDir := ExtractFilePath(Application.ExeName);
  If OpenDialog.Execute then
  begin
    FileName := OpenDialog.FileName;
    cdsExport.CreateDataSet;
    cdsExport.LoadFromFile(FileName);
    cdsExport.Open;

    PastaMae := frmGeradorSQL.Tree_PastaRelatorio.PegaCdPasta(frmGeradorSQL.Tree_PastaRelatorio.Selected);
    DMGeradorSQL.fdqry_relatorios.insert;
    DMGeradorSQL.fdqry_relatoriosCDARQUIVO.Value := inttostr(NovoTag);
    DMGeradorSQL.fdqry_relatoriosCDPASTAMAE.Value := PastaMae;
    DMGeradorSQL.fdqry_relatoriosNOME.Value := cdsExportNome.Value;
    DMGeradorSQL.fdqry_relatoriosDESCRICAO.Value := cdsExportDescricao.Value;
    DMGeradorSQL.fdqry_relatoriosARQUIVO.asstring := cdsExportSQL.asstring;
    DMGeradorSQL.fdqry_relatoriosGRID.asstring := cdsExportGRID.asstring;
    DMGeradorSQL.fdqry_relatoriosTIMER.Value := cdsExportTimer.Value;
    DMGeradorSQL.fdqry_relatorios.Post;
    DMGeradorSQL.fdtrnsSQL.CommitRetaining;

    cdsExport.close;
    ModificouRelatorios := true;
    MostraRelatorios(Sender);

  end

  { Application.CreateForm(TfrmNovoSQL, frmNovoSQL);
    try
    frmNovoSQL.TagNovoRel := NovoTag;
    frmNovoSQL.CodigoForm := 1;
    frmNovoSQL.Tag := 999;
    frmNovoSQL.Caption := 'Novo SQL';
    frmNovoSQL.lbl_nome.Caption := 'Digite o nome do novo SQL:';
    frmNovoSQL.lbl_descricao.Caption := 'Digite a descrição do novo SQL:';
    OpenDialog := TOpenDialog.Create(nil);
    try
    OpenDialog.InitialDir := ExtractFilePath(Application.ExeName);
    If OpenDialog.Execute then
    begin
    FileName := OpenDialog.FileName;
    frmNovoSQL.memSQL.Lines.LoadFromFile(FileName);
    end
    else
    Exit;
    finally
    FreeAndNil(OpenDialog);
    end;

    PastaMae := Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
    if (frmNovoSQL.ShowModal = mrOk) then
    begin
    if (UGeradorSQL.NovoRelatorioApartirSQL(PastaMae,
    frmNovoSQL.edt_nome.text, frmNovoSQL.edt_descricao.text, NovoTag)) Then
    begin
    ModificouRelatorios := true;
    MostraRelatorios(Sender);
    frmManTelaRelatorios.ConstruirArvoreTelasPersonalizadas;;
    end;
    end;
    finally
    FreeAndNil(frmNovoSQL);
    end; }

end;

procedure TfrmGeradorSQL.btnNovoFolderClick(Sender: TObject);
var
  NovoTag: integer;
  PastaMae: string;
begin
  DMGeradorSQL.fdqry_ultimotagpasta.close;
  DMGeradorSQL.fdqry_ultimotagpasta.ParamByName('pasta').Value := '11';
  DMGeradorSQL.fdqry_ultimotagpasta.Open;
  if (DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.Text = '') then
    NovoTag := 1101
  else
    NovoTag := strtoint('11' + formatfloat('00',
      strtofloat(copy(DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.Value, 3,
      4)) + 1));
  if copy(DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.Value, 3, 4) = '97' then
  begin
    MessageDlg('Não é possível inserir mais pastas!', mtError, [mbOK], 0);
    abort;
  end;
  // frmNovaPastaRel := TfrmNovaPastaRel.Create(Self);
  Application.CreateForm(TfrmNovaPastaSQL, frmNovaPastaSQL);
  try
    frmNovaPastaSQL.TagNovaPasta := NovoTag;
    frmNovaPastaSQL.CodigoForm := 1;
    if (frmNovaPastaSQL.ShowModal = mrOk) then
    begin
      Tree_PastaRelatorio.InsereConta(inttostr(NovoTag), '11',
      frmNovaPastaSQL.edt_nome.Text, frmNovaPastaSQL.edt_descricao.Text,
      IIf(frmNovaPastaSQL.chkInvisivel.Checked, 'S', 'N'));
      ModificouRelatorios := true;
      //frmManTelaRelatorios.ConstruirArvoreTelasPersonalizadas;;
    end;
  finally
    FreeAndNil(frmNovaPastaSQL);
  end;
end;

procedure TfrmGeradorSQL.btnNovoRelatorioClick(Sender: TObject);
var
  NovoTag, MaiorTagPasta, MaiorTagRel: integer;
  PastaMae: string;
begin
  if not assigned(Tree_PastaRelatorio.Selected) then
  begin
    MessageDlg('Selecione uma pasta mãe!', mtError, [mbOK], 0);
    abort;
  end;
  if Tree_PastaRelatorio.Selected.Text = 'Pasta dos SQLs' then
  begin
    MessageDlg('Selecione uma pasta sem ser o Root!', mtError, [mbOK], 0);
    abort;
  end;

  DMGeradorSQL.fdqry_ultimotagpasta.close;
  DMGeradorSQL.fdqry_ultimotagpasta.ParamByName('pasta').Value :=
    Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
  DMGeradorSQL.fdqry_ultimotagpasta.Open;
  DMGeradorSQL.fdqry_ultimotagrel.close;
  DMGeradorSQL.fdqry_ultimotagrel.ParamByName('pasta').Value :=
    Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
  DMGeradorSQL.fdqry_ultimotagrel.Open;
  if DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.Text = '' then
    MaiorTagPasta := 0
  else
    MaiorTagPasta := DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.AsInteger;
  if DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.Text = '' then
    MaiorTagRel := 0
  else
    MaiorTagRel := DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.AsInteger;
  if (MaiorTagPasta = 0) and (MaiorTagRel = 0) then
    NovoTag := strtoint(Tree_PastaRelatorio.PegaCdPasta
      (Tree_PastaRelatorio.Selected) + '01')
  else
  begin
    if length(Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected)) = 4
    then
    begin
      if MaiorTagPasta > MaiorTagRel then
        NovoTag :=
          strtoint('12' + copy(DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.
          Value, 3, 2) + formatfloat('00',
          strtofloat(copy(DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.Value,
          5, 2)) + 1))
      else if MaiorTagRel > MaiorTagPasta then
        NovoTag :=
          strtoint('12' + copy(DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.Value,
          3, 2) + formatfloat('00',
          strtofloat(copy(DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.Value, 5,
          2)) + 1));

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
        NovoTag :=
          strtoint('12' + copy(DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.
          Value, 3, 4) + formatfloat('00',
          strtofloat(copy(DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.Value,
          7, 2)) + 1))
      else if MaiorTagRel > MaiorTagPasta then
        NovoTag :=
          strtoint('12' + copy(DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.Value,
          3, 4) + formatfloat('00',
          strtofloat(copy(DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.Value, 7,
          2)) + 1));

      if (copy(inttostr(MaiorTagPasta), 7, 2) = '99') or
        (copy(inttostr(MaiorTagRel), 7, 2) = '99') then
      begin
        MessageDlg('Não é possível inserir mais relatórios!', mtError,
          [mbOK], 0);
        abort;
      end;
    end;
  end;

  Application.CreateForm(TfrmNovoSQL, frmNovoSQL);
  try
    frmNovoSQL.TagNovoRel := NovoTag;
    frmNovoSQL.CodigoForm := 1;
    frmNovoSQL.Caption := 'Novo Relatório';
    frmNovoSQL.lbl_nome.Caption := 'Digite o nome do novo SQL:';
    frmNovoSQL.lbl_descricao.Caption := 'Digite a descrição do novo SQL:';
    PastaMae := Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
    if (frmNovoSQL.ShowModal = mrOk) then
    begin
      if (UGeradorSQL.NovoSQL(PastaMae,
                             frmNovoSQL.edt_nome.Text,
                             frmNovoSQL.edt_descricao.Text,
                             frmNovoSQL.memSQL.lines.text,
                             frmNovoSQL.sp_timer.Value,
                             NovoTag,
                             iif(frmNovoSQL.chkAlerta.Checked, 'S', 'N'),
                             iif(frmNovoSQL.chkExportar.Checked, 'S', 'N'))) then
      begin
        ModificouRelatorios := true;
        MostraRelatorios(Sender);
        //frmManTelaRelatorios.ConstruirArvoreTelasPersonalizadas;;
      end;
    end;
  finally
    FreeAndNil(frmNovoSQL);
  end;
end;

procedure TfrmGeradorSQL.btnRenomearFolderClick(Sender: TObject);
begin
  if (not assigned(Tree_PastaRelatorio.Selected)) or
    (Tree_PastaRelatorio.Selected.Text = 'Pasta dos SQLs') then
    abort;
  // frmNovaPastaRel := TfrmNovaPastaRel.Create(Application);
  Application.CreateForm(TfrmNovaPastaSQL, frmNovaPastaSQL);
  try
    frmNovaPastaSQL.Caption := 'Renomear Pasta';
    frmNovaPastaSQL.lbl_nome.Caption := 'Digite o novo nome da pasta:';
    frmNovaPastaSQL.lbl_descricao.Caption :=
      'Digite a nova descrição da pasta:';
    frmNovaPastaSQL.Node := Tree_PastaRelatorio.Selected;
    frmNovaPastaSQL.edt_nome.Text := Tree_PastaRelatorio.Selected.Text;
    frmNovaPastaSQL.chkInvisivel.Checked :=
      (Tree_PastaRelatorio.BuscaInvisivel(Tree_PastaRelatorio.Selected) = 'S');
    if (frmNovaPastaSQL.ShowModal = mrOk) then
    begin
      Tree_PastaRelatorio.RenomeiaConta(Tree_PastaRelatorio.Selected,
      frmNovaPastaSQL.edt_nome.Text, frmNovaPastaSQL.edt_descricao.Text,
      IIf(frmNovaPastaSQL.chkInvisivel.Checked, 'S', 'N'));
      ModificouRelatorios := true;
      //frmManTelaRelatorios.ConstruirArvoreTelasPersonalizadas;;
    end;
  finally
    FreeAndNil(frmNovaPastaSQL);
  end;
end;

procedure TfrmGeradorSQL.btnSalvarComoClick(Sender: TObject);
Var
  FileName: string;
  SaveDialog: TSaveDialog;

begin

  DMGeradorSQL.fdqry_relatorios.Locate('CDARQUIVO',
    inttostr(lvRelatorios.Items.Item[lvRelatorios.ItemIndex].StateIndex), []);

  SaveDialog := TSaveDialog.Create(nil);
  try
    SaveDialog.InitialDir := ExtractFilePath(Application.ExeName);
    If SaveDialog.Execute then
    begin
      FileName := SaveDialog.FileName;
      cdsExport.CreateDataSet;
      cdsExport.Open;
      cdsExport.insert;
      cdsExportNome.Value := DMGeradorSQL.fdqry_relatoriosNOME.Value;
      cdsExportDescricao.Value := DMGeradorSQL.fdqry_relatoriosDESCRICAO.Value;
      cdsExportSQL.asstring := DMGeradorSQL.fdqry_relatoriosARQUIVO.asstring;
      cdsExportGRID.asstring := DMGeradorSQL.fdqry_relatoriosGRID.asstring;
      cdsExportTimer.Value := DMGeradorSQL.fdqry_relatoriosTIMER.Value;
      cdsExport.Post;

      cdsExport.SaveToFile(FileName);
      cdsExport.close;
      // DMGeradorSQL.fdqry_relatoriosARQUIVO.SaveToFile(FileName);
    end
    else
      Exit;
  finally
    FreeAndNil(SaveDialog);
  end;

end;

procedure TfrmGeradorSQL.btnSubPastaClick(Sender: TObject);
var
  NovoTag, MaiorTagPasta, MaiorTagRel: integer;
  PastaMae: string;
begin
  if not assigned(Tree_PastaRelatorio.Selected) then
  begin
    MessageDlg('Selecione uma pasta mãe!', mtError, [mbOK], 0);
    abort;
  end;
  if Tree_PastaRelatorio.Selected.Text = 'Pasta dos SQLs' then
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
  DMGeradorSQL.fdqry_ultimotagpasta.close;
  DMGeradorSQL.fdqry_ultimotagpasta.ParamByName('pasta').Value :=
    Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
  DMGeradorSQL.fdqry_ultimotagpasta.Open;
  DMGeradorSQL.fdqry_ultimotagrel.close;
  DMGeradorSQL.fdqry_ultimotagrel.ParamByName('pasta').Value :=
    Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
  DMGeradorSQL.fdqry_ultimotagrel.Open;
  if DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.Text = '' then
    MaiorTagPasta := 0
  else
    MaiorTagPasta := DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.AsInteger;
  if DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.Text = '' then
    MaiorTagRel := 0
  else
    MaiorTagRel := DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.AsInteger;
  if (MaiorTagPasta = 0) and (MaiorTagRel = 0) then
    NovoTag := strtoint(Tree_PastaRelatorio.PegaCdPasta
      (Tree_PastaRelatorio.Selected) + '01')
  else
  begin
    if MaiorTagPasta > MaiorTagRel then
      NovoTag :=
        strtoint('12' + copy(DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.Value,
        3, 2) + formatfloat('00',
        strtofloat(copy(DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.Value,
        5, 2)) + 1))
    else if MaiorTagRel > MaiorTagPasta then
      NovoTag :=
        strtoint('12' + copy(DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.Value, 3,
        2) + formatfloat('00',
        strtofloat(copy(DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.Value, 5,
        2)) + 1));
  end;
  if (copy(inttostr(MaiorTagPasta), 5, 2) = '99') or
    (copy(inttostr(MaiorTagRel), 5, 2) = '99') then
  begin
    MessageDlg('Não é possível inserir mais sub-pastas!', mtError, [mbOK], 0);
    abort;
  end;
  Application.CreateForm(TfrmNovaPastaSQL, frmNovaPastaSQL);
  try
    frmNovaPastaSQL.TagNovaPasta := NovoTag;
    frmNovaPastaSQL.CodigoForm := 2;
    frmNovaPastaSQL.Caption := 'Nova Sub-Pasta';
    frmNovaPastaSQL.lbl_nome.Caption := 'Digite o nome da nova sub-pasta:';
    frmNovaPastaSQL.lbl_descricao.Caption :=
      'Digite a descrição da nova sub-pasta:';
    if (frmNovaPastaSQL.ShowModal = mrOk) then
    begin
      PastaMae := Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected);
      Tree_PastaRelatorio.InsereConta(inttostr(NovoTag), PastaMae,
      frmNovaPastaSQL.edt_nome.Text, frmNovaPastaSQL.edt_descricao.Text,
      IIf(frmNovaPastaSQL.chkInvisivel.Checked, 'S', 'N'));
      ModificouRelatorios := true;
      //frmManTelaRelatorios.ConstruirArvoreTelasPersonalizadas;
    end;
  finally
    FreeAndNil(frmNovaPastaSQL);
  end;
end;

procedure TfrmGeradorSQL.btnAbrirClick(Sender: TObject);
begin
  UGeradorSQL.AbreSQL(inttostr(lvRelatorios.Items.Item[lvRelatorios.ItemIndex].StateIndex));
end;

procedure TfrmGeradorSQL.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := Cafree;
  //frmManTelaRelatorios.ConstruirArvoreTelasPersonalizadas;
end;

procedure TfrmGeradorSQL.FormCreate(Sender: TObject);
begin
  LockWindowUpdate(self.Handle);
  try
    Screen.Cursor := crSQLWait;
    ModificouRelatorios := false;
    Tree_PastaRelatorio := TDBXTreeTelaSQL.Create(self);
    Tree_PastaRelatorio.Parent := pnl_treerelpasta;
    Tree_PastaRelatorio.align := alClient;
    Tree_PastaRelatorio.Connection := DMBase.fdconBase;
    Tree_PastaRelatorio.Transaction := DMGeradorSQL.fdtrnsSQL;
    Tree_PastaRelatorio.MostrarInvisivel := true;
    Tree_PastaRelatorio.Tabela := 'SQLPASTA';
    Tree_PastaRelatorio.Images := imglst_rel;
    Tree_PastaRelatorio.StateImages := imglst_rel;
    Tree_PastaRelatorio.BuildTree('Telas Personalizadas');
    Tree_PastaRelatorio.ReadOnly := true;
    Tree_PastaRelatorio.OnClick := MostraRelatorios;
    Tree_PastaRelatorio.OnKeyPress := TreeKeyPress;
    Tree_PastaRelatorio.OnKeyUp := TreeKeyUp;
    Screen.Cursor := crDefault;
    Tree_PastaRelatorio.FullExpand;
    self.WindowState := wsNormal;
    self.BringToFront;
  finally
    LockWindowUpdate(0);
  end;
end;

procedure TfrmGeradorSQL.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = vk_escape) then
    btnFechar.Click
  else if (Key = vk_F1) and (btnNovoFolder.enabled) and (btnNovoFolder.Visible)
  then
    btnNovoFolder.Click
  else if (Key = vk_F2) and (btnSubPasta.enabled) and (btnSubPasta.Visible) then
    btnSubPasta.Click
  else if (Key = vk_F3) and (btnRenomearFolder.enabled) and
    (btnRenomearFolder.Visible) then
    btnRenomearFolder.Click
  else if (Key = vk_F4) and (btnApagarFolder.enabled) and
    (btnApagarFolder.Visible) then
    btnApagarFolder.Click
  else if (Key = vk_F5) and (btnNovoRelatorio.enabled) and
    (btnNovoRelatorio.Visible) then
    btnNovoRelatorio.Click
  else if (Key = vk_F6) and (btnNovoApartirOutro.enabled) and
    (btnNovoApartirOutro.Visible) then
    btnNovoApartirOutro.Click
  else if (Key = vk_F7) and (btnAlterarLayout.enabled) and
    (btnAlterarLayout.Visible) then
    btnAlterarLayout.Click
  else if (Key = vk_F8) and (btnSalvarComo.enabled) and (btnSalvarComo.Visible)
  then
    btnSalvarComo.Click
    // else if (Key = vk_F9) and (btnAlterarRelatorio.enabled) and
    // (btnAlterarRelatorio.Visible) then
    // btnAlterarRelatorio.Click
  else if (Key = vk_F10) and (btnAlteraPasta.enabled) and
    (btnAlteraPasta.Visible) then
    btnAlteraPasta.Click
  else if (Key = vk_F11) and (btnApagarRelatorio.enabled) and
    (btnApagarRelatorio.Visible) then
    btnApagarRelatorio.Click;
end;

function TfrmGeradorSQL.IIf(Expressao: Variant;
  ParteTRUE, ParteFALSE: Variant): Variant;
begin
  if Expressao then
    Result := ParteTRUE
  else
    Result := ParteFALSE;
end;

end.

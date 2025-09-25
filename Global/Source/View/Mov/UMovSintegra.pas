unit UMovSintegra;

interface

uses
  System.Classes, System.SysUtils, Vcl.Dialogs,
  Vcl.Controls, Vcl.Forms, UCadPadrao,
  Data.DB,
  cxGridDBTableView, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox,
  cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView, cxGrid,
  Vcl.Buttons, Vcl.ExtCtrls, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPSPrVwRibbon, dxPSPrVwAdv, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus,
  System.ImageList, Vcl.ImgList, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter,
  System.Zip, cxButtons, Vcl.FileCtrl, ShellApi, Winapi.Windows, UMovPadrao, cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxCheckBox, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList;

type
  TFrmMovSintegra = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1SIN_MES: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIN_ANO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIN_DT_GERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIN_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIN_DT_INICIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIN_DT_FIM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIN_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    btnGerar: TBitBtn;
    btnEmail: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnGerarClick(Sender: TObject);
    procedure btnEmailClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure EnviarEmailContador();
    function RetornaMesSintegra(pMes, pAno: Integer): string;

  public
    { Public declarations }
  end;

var
  FrmMovSintegra: TFrmMovSintegra;
  vDirZip, vDirArquivo: string;

implementation

{$R *.dfm}

uses UDMSintegra, UManSintegra, UClassSintegra, URelSintegraResumo,
  UClassGlobal, UManCompactarArquivos, UManEMailXmlContador;

{ TFrmMovSintegra }

procedure TFrmMovSintegra.AbrirFormularioManutencao;
begin
  if (DMSintegra.fdqryLISTA_SINTEGRA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMSintegra.fdqryLISTA_SINTEGRASIN_MES.AsInteger;
    ParametroAbertura.pInteger02 := DMSintegra.fdqryLISTA_SINTEGRASIN_ANO.AsInteger;
    FrmManSintegra := TFrmManSintegra.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManSintegra.ShowModal;
  finally
    FrmManSintegra.Release;
  end;
  DMSintegra.fdqryLISTA_SINTEGRA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovSintegra.btnGerarClick(Sender: TObject);
begin
  inherited;
  if (DMSintegra.fdqryLISTA_SINTEGRA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMSintegra.fdqryLISTA_SINTEGRASIN_MES.AsInteger;
    ParametroAbertura.pInteger02 := DMSintegra.fdqryLISTA_SINTEGRASIN_ANO.AsInteger;
    FrmManSintegra := TFrmManSintegra.Create(nil, 'G', ParametroAbertura);
    UClassSintegra.IniciarCadastro('G', ParametroAbertura);
    FrmManSintegra.btnGerarSintegraClick(nil);
    UClassSintegra.FinalizarCadastro('CON', 'G');
  finally
    FrmManSintegra.Release;
  end;
  DMSintegra.fdqryLISTA_SINTEGRA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovSintegra.btnEmailClick(Sender: TObject);
begin
  inherited;

  vDirZip := ExtractFilePath(Application.ExeName) + 'XML_Contador';
  vDirArquivo := TGlobal.GetInstance.EmpCaminhoDocFiscais +
                 DMSintegra.fdqryLISTA_SINTEGRASIN_CAMINHO_ARQUIVO.AsString;

  if not DirectoryExists(vDirZip)then
  begin
    if not CreateDir(vDirZip) then
      ForceDirectories(vDirZip);
  end;

  if FileExists(vDirZip + '\Sintegra.zip') then
    DeleteFile(PChar(vDirZip + '\Sintegra.zip'));

  if FileExists(DMSintegra.fdqryLISTA_SINTEGRASIN_CAMINHO_ARQUIVO.AsString) then
  begin
    Application.CreateForm(TfrmManCompactarArquivos, frmManCompactarArquivos);
    try
      frmManCompactarArquivos.EditArquivoZip.Text := vDirZip + '\Sintegra.zip';
      frmManCompactarArquivos.lbListagem.Items.Add(vDirArquivo);
      frmManCompactarArquivos.ShowModal;
    finally
      FreeAndNil(frmManCompactarArquivos);
    end;
    //Envio o e-mail
    EnviarEmailContador;
  end
  else
    MessageDlg('Nenhum registro selecionado.', mtWarning, [mbOK], 0);
end;

procedure TFrmMovSintegra.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSintegra.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSintegra.btnImprimirClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmRelSintegraResumo, frmRelSintegraResumo);
  try
    frmRelSintegraResumo.edtDataInicial.Date := DMSintegra.fdqryLISTA_SINTEGRASIN_DT_INICIO.AsDateTime;
    frmRelSintegraResumo.edtDataFinal.Date := DMSintegra.fdqryLISTA_SINTEGRASIN_DT_FIM.AsDateTime;
    frmRelSintegraResumo.ShowModal;
  finally
    frmRelSintegraResumo.Release;
  end;
end;

procedure TFrmMovSintegra.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_SINTEGRA', 'sin_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovSintegra.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSintegra.EnviarEmailContador;
var
  vMesSintegra: string;
begin
  try
    ParametroAbertura.pString01 := vDirZip + '\Sintegra.zip';

    if (TGlobal.GetInstance.EmpEMailContador <> EmptyStr) then
      ParametroAbertura.pString02 := TGlobal.GetInstance.EmpEMailContador;

    vMesSintegra := RetornaMesSintegra(DMSintegra.fdqryLISTA_SINTEGRASIN_MES.AsInteger,
                                       DMSintegra.fdqryLISTA_SINTEGRASIN_ANO.AsInteger);

    ParametroAbertura.pString03 := 'Sintegra ' +
                                   vMesSintegra +
                                   ' ' +
                                   TGlobal.GetInstance.EmpRazao_social;

    ParametroAbertura.pString04 := 'Segue em anexo o sintegra ' +
                                   vMesSintegra;

    FrmManEMailXmlContador := TFrmManEMailXmlContador.Create(Self, 'A', ParametroAbertura);
    FrmManEMailXmlContador.ShowModal;
  finally
    FrmManEMailXmlContador.Release;
  end;
end;

procedure TFrmMovSintegra.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassSintegra.FecharQueryLista();
end;

procedure TFrmMovSintegra.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F9) then
  begin
    btnGerarClick(Sender);
    Exit;
  end
  else
  if (Key = VK_F11) then
  begin
    btnEmailClick(Sender);
    Exit;
  end;
end;

procedure TFrmMovSintegra.FormShow(Sender: TObject);

begin
  vAction:='act_Mov_Sintegra';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMSintegra.fdqryLISTA_SINTEGRA.SQL.Text;
  UClassSintegra.FecharQueryLista;
  UClassSintegra.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

function TFrmMovSintegra.RetornaMesSintegra(pMes, pAno: Integer): string;
var
  vMes: string;
begin
  case pMes of
    1: vMes := 'JANEIRO';
    2: vMes := 'FEVEREIRO';
    3: vMes := 'MARCO';
    4: vMes := 'ABRIL';
    5: vMes := 'MAIO';
    6: vMes := 'JUNHO';
    7: vMes := 'JULHO';
    8: vMes := 'AGOSTO';
    9: vMes := 'SETEMBRO';
    10: vMes := 'OUTUBRO';
    11: vMes := 'NOVEMBRO';
    12: vMes := 'DEZEMBRO';
  end;

  Result := vMes +
            ' ' +
            FormatFloat('####', pAno);
end;

end.

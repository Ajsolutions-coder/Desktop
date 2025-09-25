unit UMovSpedFiscal;

interface

uses
  System.Classes, System.SysUtils,
  Vcl.Controls, Vcl.Forms, UCadPadrao,
  Data.DB, vcl.Dialogs, cxGridDBTableView, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox,
  cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView, cxGrid,
  Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  System.ImageList, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, cxButtons, Winapi.Windows, UMovPadrao, cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList;

type
  TFrmMovSpedFiscal = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1SPF_MES: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPF_ANO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPF_DT_GERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPF_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPF_DT_INICIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPF_DT_FIM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPF_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    btnConfNFe: TBitBtn;
    cxgrdCadastroDBTableView1SPF_DT_INVENTARIO: TcxGridDBColumn;
    btnGerar: TBitBtn;
    btnEmail: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnGerarClick(Sender: TObject);
    procedure btnEmailClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnConfiguraClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure EnviarEmailContador();
    function RetornaMesSintegra(pMes, pAno: Integer): string;

  public
    { Public declarations }
  end;

var
  FrmMovSpedFiscal: TFrmMovSpedFiscal;
  vDirZip, vDirArquivo: string;

implementation

{$R *.dfm}

uses UDMSpedFiscal, UClassSpedFiscal, UManSpedFiscal, UClassGlobal, UManConfiguraSpedFiscal, UManCompactarArquivos, UManEMailXmlContador;

procedure TFrmMovSpedFiscal.AbrirFormularioManutencao;
begin
  if (DMSpedFiscal.fdqryLISTA_SPED_FISCAL.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMSpedFiscal.fdqryLISTA_SPED_FISCALSPF_ID.AsInteger;
    FrmManSpedFiscal := TFrmManSpedFiscal.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManSpedFiscal.ShowModal;
  finally
    FrmManSpedFiscal.Release;
  end;
  DMSpedFiscal.fdqryLISTA_SPED_FISCAL.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovSpedFiscal.btnAlterarClick(Sender: TObject);
begin
  inherited;
//  UClassSpedFiscal.CorrigirValorICMSCupomItem;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSpedFiscal.btnConfiguraClick(Sender: TObject);
var
  vAberturaConfig: TParametro;
begin
  inherited;
  UClassSpedFiscal.AbrirQuerySpedFiscalConfig();
  vAberturaConfig.pInteger01 := TGlobal.GetInstance.EmpId;
  try
    if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIG.RecordCount > 0) then
      frmManConfiguraSpedFiscal := TfrmManConfiguraSpedFiscal.Create(Self, 'A', vAberturaConfig)
    else
      frmManConfiguraSpedFiscal := TfrmManConfiguraSpedFiscal.Create(Self, 'I', vAberturaConfig);
    frmManConfiguraSpedFiscal.ShowModal;
  finally
    frmManConfiguraSpedFiscal.Release;
    UClassSpedFiscal.FecharQuerySpedFiscalConfig();
  end;
end;

procedure TFrmMovSpedFiscal.btnEmailClick(Sender: TObject);
begin
  inherited;
  vDirZip := ExtractFilePath(Application.ExeName) + 'XML_Contador';
  vDirArquivo := TGlobal.GetInstance.EmpCaminhoDocFiscais +
                  DMSpedFiscal.fdqryLISTA_SPED_FISCALSPF_CAMINHO_ARQUIVO.AsString;

  if not DirectoryExists(vDirZip)then
  begin
    if not CreateDir(vDirZip) then
      ForceDirectories(vDirZip);
  end;

  if FileExists(vDirZip + '\SpedFiscal.zip') then
    DeleteFile(PChar(vDirZip + '\SpedFiscal.zip'));

  if FileExists(DMSpedFiscal.fdqryLISTA_SPED_FISCALSPF_CAMINHO_ARQUIVO.AsString) then
  begin
    Application.CreateForm(TfrmManCompactarArquivos, frmManCompactarArquivos);
    try
      frmManCompactarArquivos.EditArquivoZip.Text := vDirZip + '\SpedFiscal.zip';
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

procedure TFrmMovSpedFiscal.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSpedFiscal.btnGerarClick(Sender: TObject);
begin
  inherited;
  if (DMSpedFiscal.fdqryLISTA_SPED_FISCAL.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMSpedFiscal.fdqryLISTA_SPED_FISCALSPF_ID.AsInteger;
    FrmManSpedFiscal := TFrmManSpedFiscal.Create(nil, 'G', ParametroAbertura);
    UClassSpedFiscal.IniciarCadastro('G', ParametroAbertura);
    FrmManSpedFiscal.btnGerarSpedFiscalClick(nil);
    UClassSpedFiscal.FinalizarCadastro('CON', 'G');
  finally
    FrmManSpedFiscal.Release;
  end;
  DMSpedFiscal.fdqryLISTA_SPED_FISCAL.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovSpedFiscal.btnIncluirClick(Sender: TObject);
begin
  inherited;
//  UClassSpedFiscal.CorrigirValorICMSCupomItem;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_SPED_FISCAL', 'spf_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovSpedFiscal.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSpedFiscal.EnviarEmailContador;
var
  vMesArquivo: string;
begin
  try
    ParametroAbertura.pString01 := vDirZip + '\SpedFiscal.zip';

    if (TGlobal.GetInstance.EmpEMailContador <> EmptyStr) then
      ParametroAbertura.pString02 := TGlobal.GetInstance.EmpEMailContador;

    vMesArquivo := RetornaMesSintegra(DMSpedFiscal.fdqryLISTA_SPED_FISCALSPF_MES.AsInteger,
                                      DMSpedFiscal.fdqryLISTA_SPED_FISCALSPF_ANO.AsInteger);

    ParametroAbertura.pString03 := 'SPED Fiscal ' +
                                   vMesArquivo +
                                   ' ' +
                                   TGlobal.GetInstance.EmpRazao_social;

    ParametroAbertura.pString04 := 'Segue em anexo o SPED Fiscal ' +
                                   vMesArquivo;

    FrmManEMailXmlContador := TFrmManEMailXmlContador.Create(Self, 'A', ParametroAbertura);
    FrmManEMailXmlContador.ShowModal;
  finally
    FrmManEMailXmlContador.Release;
  end;
end;

procedure TFrmMovSpedFiscal.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassSpedFiscal.FecharQueryLista();
end;

procedure TFrmMovSpedFiscal.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TFrmMovSpedFiscal.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Sped_Fiscal';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMSpedFiscal.fdqryLISTA_SPED_FISCAL.SQL.Text;
  UClassSpedFiscal.FecharQueryLista;
  UClassSpedFiscal.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

function TFrmMovSpedFiscal.RetornaMesSintegra(pMes, pAno: Integer): string;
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

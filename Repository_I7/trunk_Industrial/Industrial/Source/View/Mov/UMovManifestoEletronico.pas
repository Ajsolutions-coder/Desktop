unit UMovManifestoEletronico;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox, ShellApi,
  Vcl.Menus, System.ImageList, Vcl.ImgList, cxButtons, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter;

type
  TfrmMovManifestoEletronico = class(TFrmMovPadrao)
    lbl1: TLabel;
    lblAberto: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    img4: TImage;
    img5: TImage;
    img6: TImage;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    btnMDF: TBitBtn;
    cxgrdbclmnCadastroDBTableView1MAN_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MAN_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MAN_NUMERO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MAN_MODELO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MAN_SERIE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MAN_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MAN_UF_INICIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MAN_UF_TERMINO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MAN_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MAN_VALOR_CARGA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VEI_PLACA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MEM_CHAVE_ACESSO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MEM_DATA_HORA_TRANS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MEM_PROTOCOLO_AUT: TcxGridDBColumn;
    lbl6: TLabel;
    mniN1: TMenuItem;
    mniConsultarMDFenoencerrados1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnMDFClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure mniConsultarMDFenoencerrados1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovManifestoEletronico: TfrmMovManifestoEletronico;

implementation

{$R *.dfm}

uses UDMManifestoEletronico, UClassManifestoEletronico, UManManifestoEletronico,
  UClassCidade, UFtrManifesto, UDMBase, UClassGlobal, UManConsultarMDFeNaoEncerrado;

procedure TfrmMovManifestoEletronico.AbrirFormularioManutencao;
begin
  if (DMManifestoEletronico.fdqryLISTA_MANIFESTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMManifestoEletronico.fdqryLISTA_MANIFESTOMAN_ID.AsInteger;
    frmManManifestoEletronico := TfrmManManifestoEletronico.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManManifestoEletronico.ShowModal;
  finally
    frmManManifestoEletronico.Release;
  end;
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovManifestoEletronico.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovManifestoEletronico.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovManifestoEletronico.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrManifesto.ShowModal;
end;

procedure TfrmMovManifestoEletronico.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    if (DMManifestoEletronico.fdqryLISTA_MANIFESTOMEM_CAMINHO_PDF.AsString = EmptyStr) then
    begin
      raise Exception.Create('MDF-e não possui PDF para visualização');
    end;
    ShellExecute(Handle, nil, pChar(TGlobal.GetInstance.EmpnCaminhoPDFMDFe + DMManifestoEletronico.fdqryLISTA_MANIFESTOMEM_CHAVE_ACESSO.AsString + '-mdfe.pdf'), nil, nil, SW_SHOWNORMAL);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TfrmMovManifestoEletronico.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_MANIFESTO_ELETRONICO', 'man_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmMovManifestoEletronico.btnMDFClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'MDFE';
  AbrirFormularioManutencao;
end;

procedure TfrmMovManifestoEletronico.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovManifestoEletronico.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassManifestoEletronico.FecharQueryLista();
  DMManifestoEletronico.fdqryLISTA_MANIFESTO.SQL.Text := SqlPadrao;
//  FreeAndNil(FrmFtrNotaFiscalEmitida);
  frmMovManifestoEletronico.Release;
  frmMovManifestoEletronico := nil;
end;

procedure TfrmMovManifestoEletronico.FormShow(Sender: TObject);
begin
  inherited;
  vAction := 'act_Manifesto_eletronico_mdfe';
  inherited;
  Self.Height := 653;
  Self.Width := 1200;
  // Guarda Sql Query
  SqlPadrao := DMManifestoEletronico.fdqryLISTA_MANIFESTO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TfrmFtrManifesto, frmFtrManifesto);
  // Abrir a Query que apresenta os dados no GRID
  UClassManifestoEletronico.FecharQueryLista;
  UClassManifestoEletronico.AbrirQueryLista();
  UClassCidade.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

procedure TfrmMovManifestoEletronico.mniConsultarMDFenoencerrados1Click(Sender: TObject);
begin
  inherited;
  try
    frmManConsultarMDFeNaoEncerrado := TfrmManConsultarMDFeNaoEncerrado.Create(Self, 'V', ParametroAbertura);
    frmManConsultarMDFeNaoEncerrado.ShowModal;
  finally
    frmManConsultarMDFeNaoEncerrado.Release;
  end;
end;

end.

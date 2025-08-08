unit UCadLicencas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxControls, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls,
  cxButtons, Vcl.Buttons, Vcl.ExtCtrls, UDMLicencas, dxGDIPlusClasses, UDMBase,
  cxImageComboBox, UClassLicencas, UClassGlobal, UManLicenca, UManLicencaAlterar,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, cxDBLookupComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar;

type
  TFrmCadLicencas = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1CLI_CNPJ_CPF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_VALIDADE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_ENDERECO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_BAIRRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_CIDADE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_UF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_CEP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_TELEFONE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_CELULAR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_EMAIL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_CRT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_CONTATO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_VERSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_FANTASIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_IE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_ULTIMO_ACESSO: TcxGridDBColumn;
    grp1: TGroupBox;
    lbl1: TLabel;
    img2: TImage;
    lbl4: TLabel;
    img5: TImage;
    bvl1: TBevel;
    lbl2: TLabel;
    img1: TImage;
    Label1: TLabel;
    Image1: TImage;
    cxgrdCadastroDBTableView1CLI_SISTEMA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_SELECIONADO: TcxGridDBColumn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdCadastroDBTableView1Column1: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadLicencas: TFrmCadLicencas;

implementation

{$R *.dfm}

procedure TFrmCadLicencas.AbrirManutencao;
begin
  Application.CreateForm(TFrmManLicenca, FrmManLicenca);
  try
    FrmManLicenca.ShowModal
  finally
    FreeAndNil(FrmManLicenca);
  end;
  if not(DMLicencas.fdconBaseLicencas.Connected) then
    UClassLicencas.ConectarBDSeriais;
end;

procedure TFrmCadLicencas.btnAlterarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMLicencas.fdqryLISTA_CLIENTES.State in [dsEdit, dsInsert]) then
      DMLicencas.fdqryLISTA_CLIENTES.Post;

    UClassLicencas.VerificarSelecao;
    Application.CreateForm(TFrmManLicencaAlterar, FrmManLicencaAlterar);
    try
      if (FrmManLicencaAlterar.ShowModal = mrOk) then
        DMLicencas.fdqryLISTA_CLIENTES.Refresh;
    finally
      FreeAndNil(FrmManLicencaAlterar);
    end;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLicencas.fdqryLISTA_CLIENTES), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadLicencas.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassLicencas.AlterarSelecaoLicencas('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadLicencas.btnExcluirClick(Sender: TObject);
begin
  inherited;
  try
    UClassLicencas.VerificarSelecao;
    if (MessageDlg('Tem certeza que deseja excluir Licenças selecionadas?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;
    UClassLicencas.ExcluirLicencasSelecionadas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLicencas.fdqryLISTA_CLIENTES), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadLicencas.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassLicencas.AlterarSelecaoLicencas('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadLicencas.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadLicencas.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  DMLicencas.fdconBaseLicencas.Connected := False;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
  UClassLicencas.DesmarcarTodasLicencas;
end;

procedure TFrmCadLicencas.FormShow(Sender: TObject);
begin
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  DMLicencas.fdconTestarConexao.Connected := False;
  vAction:='act_Cad_Licencas';
  inherited;
  btnAlterar.Visible := TGlobal.GetInstance.EmpCnpj = '04871082000109';
  btnExcluir.Visible := TGlobal.GetInstance.EmpCnpj = '04871082000109';
  try
    UClassLicencas.ConectarBDSeriais;
    UClassLicencas.AbrirListaLicencas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLicencas.fdqryLISTA_CLIENTES), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.

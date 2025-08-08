unit UCadRevenda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  cxControls, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, Vcl.StdCtrls, System.ImageList, Vcl.ImgList, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, cxClasses, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxButtons, Vcl.Buttons, Vcl.ExtCtrls,
  dxGDIPlusClasses, cxImageComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar;

type
  TfrmCadRevenda = class(TFrmCadPadrao)
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    grp1: TGroupBox;
    lbl1: TLabel;
    img2: TImage;
    lbl2: TLabel;
    img1: TImage;
    gridItensDBTableViewCadastroDBTableView1REV_ID: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1REV_NOME: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1REV_SELECIONADO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1REV_STATUS: TcxGridDBColumn;
    procedure btnVisualizarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirManutencao();
  public
    { Public declarations }
  end;

var
  frmCadRevenda: TfrmCadRevenda;

implementation

uses
  UDMLicencas, UManRevenda, UClassLicencas, UClassGlobal, UDMBase;

{$R *.dfm}

procedure TfrmCadRevenda.AbrirManutencao;
begin
  try
    frmManRevenda := TfrmManRevenda.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManRevenda.ShowModal;
  finally
    frmManRevenda.Release;
  end;

  if not(DMLicencas.fdconBaseLicencas.Connected) then
    UClassLicencas.ConectarBDSeriais;
end;

procedure TfrmCadRevenda.btnAlterarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMLicencas.fdqryLISTA_REVENDA.State in [dsEdit, dsInsert]) then
      DMLicencas.fdqryLISTA_REVENDA.Post;

    AbrirManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLicencas.fdqryLISTA_REVENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmCadRevenda.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassLicencas.AlterarSelecaoRevenda('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmCadRevenda.btnExcluirClick(Sender: TObject);
begin
  inherited;
  try
    UClassLicencas.VerificarSelecaoRevenda;
    if (MessageDlg('Tem certeza que deseja excluir a(s) Revenda(s) selecionada(s)?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;
    UClassLicencas.ExcluirRevendasSelecionadas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLicencas.fdqryLISTA_CLIENTES), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmCadRevenda.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    if (DMLicencas.fdqryLISTA_REVENDA.State in [dsEdit, dsInsert]) then
      DMLicencas.fdqryLISTA_REVENDA.Post;

    DMLicencas.fdqryLISTA_REVENDA.Insert;
    AbrirManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLicencas.fdqryLISTA_REVENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmCadRevenda.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassLicencas.AlterarSelecaoRevenda('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmCadRevenda.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TfrmCadRevenda.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  DMLicencas.fdconBaseLicencas.Connected := False;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
  UClassLicencas.DesmarcarTodasLicencas;
end;

procedure TfrmCadRevenda.FormShow(Sender: TObject);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  DMLicencas.fdconTestarConexao.Connected := False;
  vAction:='act_Cad_Revenda';
  inherited;
  btnIncluir.Visible := TGlobal.GetInstance.EmpCnpj = '04871082000109';
  btnAlterar.Visible := TGlobal.GetInstance.EmpCnpj = '04871082000109';
  btnExcluir.Visible := TGlobal.GetInstance.EmpCnpj = '04871082000109';
  Self.Height := 440;
  Self.Width := 750;
  try
    UClassLicencas.ConectarBDSeriais;
    UClassLicencas.AbrirListaRevenda;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLicencas.fdqryLISTA_REVENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.

unit UCadMsgSistema;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack,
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
  cxControls, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, cxImageComboBox, dxGDIPlusClasses, Vcl.ExtCtrls,
  Vcl.StdCtrls, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu,
  cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxButtons, Vcl.Buttons, UDMLicencas, UClassLicencas, cxDBLookupComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar;

type
  TfrmCadMsgSistema = class(TFrmCadPadrao)
    grp1: TGroupBox;
    lbl1: TLabel;
    img2: TImage;
    lbl2: TLabel;
    img1: TImage;
    cxgrdCadastroDBTableView1MSG_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MSG_DT_INICIAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MSG_DT_FINAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MSG_TIPO_SISTEMA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MSG_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MSG_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1MSG_SELECIONADO: TcxGridDBColumn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    gridItensDBTableViewCadastroDBTableView1Column1: TcxGridDBColumn;
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirManutencao();
  public
    { Public declarations }
  end;

var
  frmCadMsgSistema: TfrmCadMsgSistema;

implementation

uses
  UManMsgSistema, UClassGlobal, UDMBase;

{$R *.dfm}

procedure TfrmCadMsgSistema.AbrirManutencao;
begin
  try
    ParametroAbertura.pInteger01 := DMLicencas.fdqryLISTA_MSG_SISTEMAMSG_ID.AsInteger;
    frmManMsgSistema := TfrmManMsgSistema.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManMsgSistema.ShowModal;
  finally
    frmManMsgSistema.Release;
  end;

  if not(DMLicencas.fdconBaseLicencas.Connected) then
    UClassLicencas.ConectarBDSeriais;
end;

procedure TfrmCadMsgSistema.btnAlterarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMLicencas.fdqryLISTA_MSG_SISTEMA.State in [dsEdit, dsInsert]) then
      DMLicencas.fdqryLISTA_MSG_SISTEMA.Post;

    DMLicencas.fdqryLISTA_MSG_SISTEMA.Edit;
    AbrirManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLicencas.fdqryLISTA_MSG_SISTEMA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmCadMsgSistema.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassLicencas.AlterarSelecaoMsgSistema('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmCadMsgSistema.btnExcluirClick(Sender: TObject);
begin
  inherited;
  try
    UClassLicencas.VerificarSelecaoMsgSistema;
    if (MessageDlg('Tem certeza que deseja excluir Mensagem selecionadas?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;
    UClassLicencas.ExcluirMsgSistemaSelecionadas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLicencas.fdqryLISTA_MSG_SISTEMA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmCadMsgSistema.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    if (DMLicencas.fdqryLISTA_MSG_SISTEMA.State in [dsEdit, dsInsert]) then
      DMLicencas.fdqryLISTA_MSG_SISTEMA.Post;

    DMLicencas.fdqryLISTA_MSG_SISTEMA.Insert;
    AbrirManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLicencas.fdqryLISTA_MSG_SISTEMA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmCadMsgSistema.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassLicencas.AlterarSelecaoMsgSistema('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmCadMsgSistema.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TfrmCadMsgSistema.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Cad_Msg_Sistema';
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  DMLicencas.fdconTestarConexao.Connected := False;
  inherited;
//  btnIncluir.Visible := TGlobal.GetInstance.EmpCnpj = '04871082000109';
//  btnAlterar.Visible := TGlobal.GetInstance.EmpCnpj = '04871082000109';
//  btnExcluir.Visible := TGlobal.GetInstance.EmpCnpj = '04871082000109';
  Self.Height := 535;
  Self.Width := 855;
  try
    UClassLicencas.ConectarBDSeriais;
    UClassLicencas.AbrirListaMsgSistema;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLicencas.fdqryLISTA_MSG_SISTEMA), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.

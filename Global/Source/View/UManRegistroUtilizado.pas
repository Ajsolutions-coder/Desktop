unit UManRegistroUtilizado;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,
  Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  Data.DB, cxGridLevel,
  cxGridDBTableView,
  cxGrid, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses,
  cxGridCustomTableView, cxGridTableView, cxGridCustomView, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, dxSkinsCore, dxSkinBlack,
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
  dxSkinscxPCPainter, System.ImageList, Vcl.Menus, cxButtons, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations, dxSkinWXI,
  dxUIAClasses, UManPadrao, cxContainer, dxBarBuiltInMenu, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxImageList, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxProgressBar,
  Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxCheckBox, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls;

type
  TFrmManRegistroUtilizado = class(TFrmCadPadrao)
    ilRegUtilizado: TImageList;
    btnDesbloquear: TcxButton;
    btnAtualizar: TcxButton;
    mntmN1: TMenuItem;
    mntmDesbloqueartodososregistros1: TMenuItem;
    actnmngrLegenda: TActionManager;
    act: TAction;
    act3: TAction;
    act1: TAction;
    act2: TAction;
    cxgrdbclmnCadastroDBTableView1REG_TABELA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REG_ID_REGISTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REG_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REG_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REG_DT_LANCAMENTO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFecharClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnAtualizarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure mntmDesbloqueartodososregistros1Click(Sender: TObject);
    procedure actExecute(Sender: TObject);
    procedure act3Execute(Sender: TObject);
    procedure act1Execute(Sender: TObject);
    procedure act2Execute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManRegistroUtilizado: TFrmManRegistroUtilizado;

implementation

{$R *.dfm}

uses UDMRegistroUtilizado, UClassRegistroUtilizado, UClassGlobal, UDMBase;

procedure TFrmManRegistroUtilizado.act1Execute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmManRegistroUtilizado.act2Execute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmManRegistroUtilizado.act3Execute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmManRegistroUtilizado.actExecute(Sender: TObject);
begin
  inherited;
//
end;

procedure TFrmManRegistroUtilizado.btnAtualizarClick(Sender: TObject);
begin
  inherited;
  try
    UClassRegistroUtilizado.FecharRegistroUtilizado;
    UClassRegistroUtilizado.AbrirQueryRegistroUtilizado;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegistroUtilizado.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja desbloquear o registro?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      UClassRegistroUtilizado.ExcluirRegistroUtilizado(DMRegistroUtilizado.fdqryLISTA_REGISTRO_UTILIZADOREG_TABELA.AsString, DMRegistroUtilizado.fdqryLISTA_REGISTRO_UTILIZADOREG_ID_REGISTRO.AsString);
      UClassRegistroUtilizado.FecharRegistroUtilizado;
      UClassRegistroUtilizado.AbrirQueryRegistroUtilizado;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegistroUtilizado.btnFecharClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManRegistroUtilizado.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  try
    // Fechar Query
    UClassRegistroUtilizado.FecharRegistroUtilizado();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegistroUtilizado.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F10) then
    btnDesbloquear.Click
  else
    btnAtualizar.Click;
end;

procedure TFrmManRegistroUtilizado.FormShow(Sender: TObject);
begin
  inherited;
  try
    //btnConfirmar.Visible := False;
    //btnCancelar.Visible  := False;
    //btnFechar.Visible    := True;
    // Abrir Query
    UClassRegistroUtilizado.AbrirQueryRegistroUtilizado();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegistroUtilizado.mntmDesbloqueartodososregistros1Click(
  Sender: TObject);
begin
  inherited;
  try
    if (cxgrdCadastro.ActiveLevel = cxgrdCadastroLevel1) then
    begin
      if (MessageDlg('Deseja desbloquear todos registros?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        UClassRegistroUtilizado.ExcluirTodosRegistrosUtilizados;
        UClassRegistroUtilizado.FecharRegistroUtilizado;
        UClassRegistroUtilizado.AbrirQueryRegistroUtilizado;
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

end.

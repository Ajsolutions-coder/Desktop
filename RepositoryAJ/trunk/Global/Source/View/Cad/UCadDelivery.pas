unit UCadDelivery;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxControls, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar;

type
  TfrmCadDelivery = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1DEL_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEL_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEL_TIPO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEL_DESCONTO_ACRESCIMO: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    actTodos: TAction;
    actAtivo: TAction;
    actInativo: TAction;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure actTodosExecute(Sender: TObject);
    procedure actInativoExecute(Sender: TObject);
    procedure actAtivoExecute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadDelivery: TfrmCadDelivery;

implementation

uses
  UDMDelivery, UDMBase, UClassDelivery, UClassRegistroUtilizado, UManDelivery;

{$R *.dfm}

procedure TfrmCadDelivery.AbrirFormularioManutencao;
begin
  if (DMDelivery.fdqryLISTA_DELIVERY.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PLATAFORMA', DMDelivery.fdqryLISTA_DELIVERYDEL_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('PLATAFORMA', DMDelivery.fdqryLISTA_DELIVERYDEL_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMDelivery.fdqryLISTA_DELIVERYDEL_ID.AsInteger;
    frmManDelivery := TfrmManDelivery.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManDelivery.ShowModal;
  finally
    frmManDelivery.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PLATAFORMA', DMDelivery.fdqryLISTA_DELIVERYDEL_ID.AsString);
  end;
  DMDelivery.fdqryLISTA_DELIVERY.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadDelivery.actAtivoExecute(Sender: TObject);
begin
  inherited;
  UClassDelivery.FiltrarQuery('DEL_STATUS', 'A', True);
end;

procedure TfrmCadDelivery.actInativoExecute(Sender: TObject);
begin
  inherited;
  UClassDelivery.FiltrarQuery('DEL_STATUS', 'I', True);
end;

procedure TfrmCadDelivery.actTodosExecute(Sender: TObject);
begin
  inherited;
  UClassDelivery.FiltrarQuery('DEL_STATUS', EmptyStr, True);
end;

procedure TfrmCadDelivery.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadDelivery.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadDelivery.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadDelivery.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadDelivery.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassDelivery.FecharQueryLista();
  DMDelivery.fdqryLISTA_DELIVERY.SQL.Text := SqlPadrao;
  frmCadDelivery.Release;
  frmCadDelivery := nil;
end;

procedure TfrmCadDelivery.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Delivery';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMDelivery.fdqryLISTA_DELIVERY.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassDelivery.FecharQueryLista;
  UClassDelivery.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.

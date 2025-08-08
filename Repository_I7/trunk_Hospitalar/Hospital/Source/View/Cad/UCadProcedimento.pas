unit UCadProcedimento;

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
  dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls,
  System.StrUtils, cxImageComboBox, dxGDIPlusClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  cxProgressBar;

type
  TfrmCadProcedimento = class(TFrmCadPadrao)
    btnImportar: TBitBtn;
    cxgrdbclmnCadastroDBTableView1PRO_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRO_CO_PROCEDIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRO_NO_PROCEDIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRO_DT_COMPETENCIA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1Column1: TcxGridDBColumn;
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure cbb1PropertiesChange(Sender: TObject);
    procedure btnImportarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioImportacao();
  public
    { Public declarations }
  end;

var
  frmCadProcedimento: TfrmCadProcedimento;

implementation

{$R *.dfm}

uses UDMProcedimento, UClassProcedimento, UManProcedimento, UClassRegistroUtilizado,
  UClassGlobal, UDMBase, UManImportaArquivoProcedimento;

procedure TfrmCadProcedimento.AbrirFormularioImportacao;
begin
  try
    frmManImportaArquivoProcedimento := TfrmManImportaArquivoProcedimento.Create(Self, 'A', ParametroAbertura);
    frmManImportaArquivoProcedimento.ShowModal;
  finally
    frmManImportaArquivoProcedimento.Release;
  end;
  DMProcedimento.fdqryLISTA_PROCEDIMENTO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadProcedimento.AbrirFormularioManutencao;
begin
  if (DMProcedimento.fdqryLISTA_PROCEDIMENTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PROCEDIMENTO', DMProcedimento.fdqryLISTA_PROCEDIMENTOPRO_CO_PROCEDIMENTO.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('PROCEDIMENTO', DMProcedimento.fdqryLISTA_PROCEDIMENTOPRO_CO_PROCEDIMENTO.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pString01 := DMProcedimento.fdqryLISTA_PROCEDIMENTOPRO_CO_PROCEDIMENTO.AsString;
    frmManProcedimento := TfrmManProcedimento.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManProcedimento.ShowModal;
  finally
    frmManProcedimento.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PROCEDIMENTO', DMProcedimento.fdqryLISTA_PROCEDIMENTOPRO_CO_PROCEDIMENTO.AsString);
  end;
  DMProcedimento.fdqryLISTA_PROCEDIMENTO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadProcedimento.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadProcedimento.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadProcedimento.btnImportarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioImportacao;
end;

procedure TfrmCadProcedimento.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadProcedimento.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadProcedimento.cbb1PropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TfrmCadProcedimento.edtFiltroPropertiesChange(Sender: TObject);
//var
//  vCampo, vValor: String;
//  vTodaParte: Boolean;
begin
  inherited;
//  if (cbbFiltro.ItemIndex = -1) then
//    Exit;
//  case cbbFiltro.ItemIndex of
//    0: vCampo := 'pro_co_procedimento';
//    1: vCampo := 'pro_no_procedimento';
//  end;
//  vValor := edtFiltro.Text;
//  vTodaParte := TGlobal.GetInstance.iif(cbbTodaParte.ItemIndex = 0, True, False);
//  UClassProcedimento.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadProcedimento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassProcedimento.FecharQueryLista();
  DMProcedimento.fdqryLISTA_PROCEDIMENTO.SQL.Text := SqlPadrao;
end;

procedure TfrmCadProcedimento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F8) then
  begin
    AbrirFormularioImportacao;
    Exit;
  end;
end;

procedure TfrmCadProcedimento.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Procedimento';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMProcedimento.fdqryLISTA_PROCEDIMENTO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassProcedimento.FecharQueryLista;
  UClassProcedimento.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.

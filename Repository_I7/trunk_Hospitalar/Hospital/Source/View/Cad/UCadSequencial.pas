unit UCadSequencial;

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
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.ExtCtrls, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxGridLevel,
  cxGridCustomView, cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  Vcl.StdCtrls, Vcl.Buttons, cxButtons;

type
  TfrmCadSequencial = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1SEQ_TABELA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1SEQ_SEQUENCIAL: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadSequencial: TfrmCadSequencial;

implementation

uses
  UDMBase, UDMSequencial, UClassSequencial, UClassRegistroUtilizado, UManSequencial;

{$R *.dfm}

{ TfrmCadSequencial }

procedure TfrmCadSequencial.AbrirFormularioManutencao;
begin
  if (DMSequencial.fdqryLISTA_SEQUENCIAL.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pString01 := DMSequencial.fdqryLISTA_SEQUENCIALSEQ_TABELA.AsString;
    frmManSequencial := TfrmManSequencial.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManSequencial.ShowModal;
  finally
    frmManSequencial.Release;
  end;
  DMSequencial.fdqryLISTA_SEQUENCIAL.Refresh;
  edtFiltro.SetFocus;

end;

procedure TfrmCadSequencial.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSequencial.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSequencial.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSequencial.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSequencial.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassSequencial.FecharQueryLista();
end;

procedure TfrmCadSequencial.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Sequencial';
  inherited;

  // Guarda Sql Query
  SqlPadrao := DMSequencial.fdqryLISTA_SEQUENCIAL.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassSequencial.FecharQueryLista;
  UClassSequencial.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.

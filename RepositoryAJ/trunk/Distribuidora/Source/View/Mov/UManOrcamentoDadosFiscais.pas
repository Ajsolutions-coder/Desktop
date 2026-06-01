unit UManOrcamentoDadosFiscais;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel, cxGridCustomView, cxGrid,
  cxImageComboBox, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations, cxButtons;

type
  TfrmManOrcamentoDadosFiscais = class(TFrmManPadrao)
    cxgrdNotasInutilizadas: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxgrdbclmnGridDBTableView1ORCI_SEQUENCIAL: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1ORCI_PRODUTO_DIGITADO: TcxGridDBColumn;
    btnAlterar: TBitBtn;
    cxgrdbclmnGridDBTableView1PRD_NCM: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1PRDT_ICMS_CSOSN: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1PRDT_CEST: TcxGridDBColumn;
    pnl1: TPanel;
    cxgrdbclmnGridDBTableView1NCM_STATUS: TcxGridDBColumn;
    procedure btnFecharClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdbclmnGridDBTableView1PRD_NCMCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
  private
    { Private declarations }
    procedure AbrirFormularioManutencaoProduto();
  public
    { Public declarations }
  end;

var
  frmManOrcamentoDadosFiscais: TfrmManOrcamentoDadosFiscais;

implementation

uses
  UDMOrcamento, UClassOrcamento, UManProduto, UDMBase;

{$R *.dfm}

procedure TfrmManOrcamentoDadosFiscais.AbrirFormularioManutencaoProduto;
var
  vCodigoProduto: integer;
  vTexto: String;
begin
  ParametroAbertura.pInteger01 := DMOrcamento.fdqryLISTA_DADOS_FISCAISPRD_ID.AsInteger;
  try
    FrmManProduto := TFrmManProduto.Create(Self, 'A', ParametroAbertura);
    FrmManProduto.ShowModal;
  finally
    FrmManProduto.Release;
  end;
end;

procedure TfrmManOrcamentoDadosFiscais.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoProduto;
end;

procedure TfrmManOrcamentoDadosFiscais.btnFecharClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
end;

procedure TfrmManOrcamentoDadosFiscais.cxgrdbclmnGridDBTableView1PRD_NCMCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdbclmnGridDBTableView1NCM_STATUS.Index] <> 'A') then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TfrmManOrcamentoDadosFiscais.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F3)and(btnAlterar.Enabled) then
    btnAlterar.Click;
end;

end.

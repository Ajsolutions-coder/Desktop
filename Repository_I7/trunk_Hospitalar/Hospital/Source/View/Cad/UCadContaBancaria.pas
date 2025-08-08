unit UCadContaBancaria;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, UCadPadrao,
  cxContainer,
  Data.DB,

  cxGridDBTableView,
  cxCheckBox, cxTextEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, cxGridCustomTableView,
  cxGridTableView, dxGDIPlusClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxMaskEdit, Vcl.Buttons,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  Vcl.Menus, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList, cxButtons,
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
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls;

type
  TFrmCadContaBancaria = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1CBC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBC_DT_ABERTURA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBC_BANCO_AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBC_NUMERO_CONTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBC_BANCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BCO_NOME_BANCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBC_TITULAR: TcxGridDBColumn;
    ilContaBancaria: TImageList;
    bvl1: TBevel;
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    gridItensDBTableView1VALOR_SALDO: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    act: TAction;
    act3: TAction;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure actExecute(Sender: TObject);
    procedure act3Execute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadContaBancaria: TFrmCadContaBancaria;

implementation

{$R *.dfm}

uses UDMContaBancaria, UClassContaBancaria, UManContaBancaria, UDMBase;

procedure TFrmCadContaBancaria.AbrirFormularioManutencao;
begin
  if (DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pString01 := DMContaBancaria.fdqryLISTA_CONTA_BANCARIACBC_BANCO.AsString;
    ParametroAbertura.pString02 := DMContaBancaria.fdqryLISTA_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
    ParametroAbertura.pString03 := DMContaBancaria.fdqryLISTA_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
    FrmManContaBancaria := TFrmManContaBancaria.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManContaBancaria.ShowModal;
  finally
    FrmManContaBancaria.Release;
  end;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.Refresh;
end;

procedure TFrmCadContaBancaria.act3Execute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmCadContaBancaria.actExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmCadContaBancaria.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadContaBancaria.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadContaBancaria.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadContaBancaria.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadContaBancaria.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadContaBancaria.edtFiltroPropertiesChange(Sender: TObject);
//var
//  vCampo, vValor: String;
//  vTodaParte: Boolean;
begin
  inherited;
//  if (cbbFiltro.ItemIndex = -1) then
//    Exit;
//  case cbbFiltro.ItemIndex of
//    0: vCampo := 'cbc_numero_conta';
//    1: vCampo := 'cbc_banco_agencia';
//    2: vCampo := 'cbc_nome_banco';
//    3: vCampo := 'cbc_titular';
//  end;
//  vValor := edtPesquisa.Text;
//  vTodaParte := chkTodaParte.Checked;
//  UClassContaBancaria.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadContaBancaria.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassContaBancaria.FecharQueryLista();
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.SQL.Text := SqlPadrao;
//  FrmCadContaBancaria.Release;
//  FrmCadContaBancaria := nil;
end;

procedure TFrmCadContaBancaria.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Conta_Bancaria';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassContaBancaria.FecharQueryLista;
  UClassContaBancaria.AbrirQueryLista();
end;

end.


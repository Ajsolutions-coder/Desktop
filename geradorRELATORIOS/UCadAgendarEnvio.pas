unit UCadAgendarEnvio;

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
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu,
  cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxTextEdit,
  cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls,
  UDMAgendarEnvio, cxImageComboBox, UDMBase, UClassAgendarEnvio,
  UManAgendarEnvio, dxDateRanges, dxBarBuiltInMenu;

type
  TFrmCadAgendarEnvio = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1AGD_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AGD_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AGD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AGD_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AGD_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AGD_ASSUNTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AGD_TIPO_ENVIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AGD_DIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AGD_HORA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AGD_DATA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1QUANDO_ENVIAR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AGD_DESTINATARIOS: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure ImpressoporEmail1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirManutencao;
  public
    { Public declarations }
  end;

var
  FrmCadAgendarEnvio: TFrmCadAgendarEnvio;

implementation

{$R *.dfm}

uses UClassGlobal;

procedure TFrmCadAgendarEnvio.AbrirManutencao;
begin
  try
    ParametroAbertura.pInteger01 := DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIOAGD_ID.AsInteger;
    FrmManAgendarEnvio := TFrmManAgendarEnvio.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManAgendarEnvio.ShowModal;
  finally
    FrmManAgendarEnvio.Release;
  end;

  if DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIO.Active then
     DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIO.Refresh;
end;

procedure TFrmCadAgendarEnvio.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadAgendarEnvio.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadAgendarEnvio.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    UClassAgendarEnvio.FiltrarQuery(MontarFiltroGrid, MontarOrderBy)
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmCadAgendarEnvio.btnImprimirClick(Sender: TObject);
begin
  inherited;
  AbrirImpressao(DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIOAGD_ID.AsInteger);
end;

procedure TFrmCadAgendarEnvio.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadAgendarEnvio.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadAgendarEnvio.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassAgendarEnvio.FecharQueryLista();
  DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIO.SQL.Text := SqlPadrao;
end;

procedure TFrmCadAgendarEnvio.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Agendar_Envio';
  inherited;
   // Guarda Sql Query
  SqlPadrao := DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassAgendarEnvio.FecharQueryLista;
  UClassAgendarEnvio.AbrirQueryLista();
end;

procedure TFrmCadAgendarEnvio.ImpressoporEmail1Click(Sender: TObject);
begin
  inherited;
  EnviarEmailImpressao(DMAgendarEnvio.fdqryLISTA_AGENDAR_ENVIOAGD_ID.AsInteger);
end;

end.

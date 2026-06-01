unit UMovFechamentoCxHotel;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, Vcl.Menus, Vcl.ImgList, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses, ACBrBase,
  ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, dxGDIPlusClasses,
  System.ImageList, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovFechamentoCxHotel = class(TFrmMovPadrao)
    cxgrdbclmnCadastroDBTableView1FCX_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FCX_CAIXA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FCX_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FCX_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FCX_DT_FECHAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FCX_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FCX_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FCX_VALOR_CAIXA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FCX_VALOR_DIFERENCA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    lbl1: TLabel;
    lbl2: TLabel;
    img5: TImage;
    img7: TImage;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovFechamentoCxHotel: TFrmMovFechamentoCxHotel;

implementation

{$R *.dfm}

uses UDMFechamentoCxFin, UFtrFechamentoCxFin, UClassFechamentoCxFin,
  UManFechamentoCxHotel, UClassGlobal, UDMBase, UDMHospedagem, UClassHospedagem;

procedure TFrmMovFechamentoCxHotel.AbrirFormularioManutencao;
begin
  try
    try
      ParametroAbertura.pInteger01 := DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FINFCX_ID.AsInteger;
      FrmManFechamentoCxHotel := TFrmManFechamentoCxHotel.Create(Self, vAcaoManutencao, ParametroAbertura);
      FrmManFechamentoCxHotel.ShowModal;
    finally
      FrmManFechamentoCxHotel.Release;
    end;
    DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.Refresh;
    cxgrdCadastro.SetFocus;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovFechamentoCxHotel.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFechamentoCxHotel.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFechamentoCxHotel.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFechamentoCxHotel.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrFechamentoCxFin.ShowModal;
end;

procedure TFrmMovFechamentoCxHotel.btnImprimirClick(Sender: TObject);
var
  vImpArquivo: string;
begin
  inherited;

  UClassHospedagem.AbrirQueryConfig;

  vImpArquivo := EmptyStr;
  vImpArquivo := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAMINHO_FEC_CX.AsString;

  try
    UClassFechamentoCxFin.AbrirQueryImprimirCaixa(DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FINFCX_ID.AsInteger);

    if (DMFechamentoCxFin.fdqryREL_FECHA_CX.RecordCount > 0) then
    begin
      if FileExists(vImpArquivo) then
      begin
        DMFechamentoCxFin.frxREL_FECHA_CAIXA.Clear;
        DMFechamentoCxFin.frxREL_FECHA_CAIXA.LoadFromFile(vImpArquivo);

        DMFechamentoCxFin.frxREL_FECHA_CAIXA.variables['vEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMFechamentoCxFin.frxREL_FECHA_CAIXA.variables['vDescOrigem'] := QuotedStr(DMFechamentoCxFin.fdqryREL_FECHA_CXFCX_DT_FECHAMENTO.AsString);
        DMFechamentoCxFin.frxREL_FECHA_CAIXA.PrepareReport(True);
        DMFechamentoCxFin.frxREL_FECHA_CAIXA.ShowReport(True);
      end
      else
      begin
        DMFechamentoCxFin.frxREL_FECHA_CAIXA.variables['vEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMFechamentoCxFin.frxREL_FECHA_CAIXA.variables['vDescOrigem'] := QuotedStr(DMFechamentoCxFin.fdqryREL_FECHA_CXFCX_DT_FECHAMENTO.AsString);
        DMFechamentoCxFin.frxREL_FECHA_CAIXA.ShowReport();
      end
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);

  finally
    DMFechamentoCxFin.fdqryREL_FECHA_CX.Close;
    DMFechamentoCxFin.fdqryREL_FECHA_CX_ITEM.Close;
    DMFechamentoCxFin.fdqryREL_LISTA_APTO_CX.Close;
  end;
end;

procedure TFrmMovFechamentoCxHotel.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFechamentoCxHotel.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFechamentoCxHotel.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassFechamentoCxFin.FecharQueryLista();
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrFechamentoCxFin);
  FrmMovFechamentoCxHotel.Release;
  FrmMovFechamentoCxHotel := nil;
end;

procedure TFrmMovFechamentoCxHotel.FormShow(Sender: TObject);
begin
   vAction:='act_Mov_Fechamento_Cx_Hotel';
  inherited;
  Self.Height := 650;
  Self.Width := 1050;

  // Guarda Sql Query
  SqlPadrao := DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.SQL.Text;

  // Criar tela de filtro
  Application.CreateForm(TFrmFtrFechamentoCxFin, FrmFtrFechamentoCxFin);
  // Abrir a Query que apresenta os dados no GRID
  UClassFechamentoCxFin.FecharQueryLista;
  UClassFechamentoCxFin.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.

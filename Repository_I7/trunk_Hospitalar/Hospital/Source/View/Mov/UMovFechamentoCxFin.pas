unit UMovFechamentoCxFin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, UMovPadrao, cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.ToolWin, Vcl.ActnCtrls, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit;

type
  TFrmMovFechamentoCxFin = class(TFrmCadPadrao)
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
    actmgrLegenda: TActionManager;
    act: TAction;
    act3: TAction;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure actExecute(Sender: TObject);
    procedure act3Execute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovFechamentoCxFin: TFrmMovFechamentoCxFin;

implementation

{$R *.dfm}

uses UDMFechamentoCxFin, UFtrFechamentoCxFin, UClassFechamentoCxFin,
  UManFechamentoCxFin, UClassGlobal, UDMBase;

procedure TFrmMovFechamentoCxFin.AbrirFormularioManutencao;
begin
  try
    try
      ParametroAbertura.pInteger01 := DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FINFCX_ID.AsInteger;
      FrmManFechamentoCxFin := TFrmManFechamentoCxFin.Create(Self, vAcaoManutencao, ParametroAbertura);
      FrmManFechamentoCxFin.ShowModal;
    finally
      FrmManFechamentoCxFin.Release;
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

procedure TFrmMovFechamentoCxFin.act3Execute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovFechamentoCxFin.actExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovFechamentoCxFin.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFechamentoCxFin.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFechamentoCxFin.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFechamentoCxFin.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrFechamentoCxFin.ShowModal;
end;

procedure TFrmMovFechamentoCxFin.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    if (DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FINFCX_ID.AsInteger > 0) then
      UClassFechamentoCxFin.ImprimirFechamentoCxFin(DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FINFCX_ID.AsInteger);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovFechamentoCxFin.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFechamentoCxFin.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFechamentoCxFin.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassFechamentoCxFin.FecharQueryLista();
  DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.SQL.Text := SqlPadrao;
//  FreeAndNil(FrmFtrFechamentoCxFin);
//  FrmMovFechamentoCxFin.Release;
//  FrmMovFechamentoCxFin := nil;
end;

procedure TFrmMovFechamentoCxFin.FormShow(Sender: TObject);
begin
   vAction:='act_Mov_Fechamento_Cx_Fin';
  inherited;
//  Self.Height := 650;
//  Self.Width := 1050;

//  // Guarda Sql Query
  SqlPadrao := DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_FIN.SQL.Text;

//  // Criar tela de filtro
  Application.CreateForm(TFrmFtrFechamentoCxFin, FrmFtrFechamentoCxFin);
//  // Abrir a Query que apresenta os dados no GRID
  UClassFechamentoCxFin.FecharQueryLista;
  UClassFechamentoCxFin.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.

unit UMovHospedagemPeriodo;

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
  cxControls, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxButtons,
  Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses, UMovPadrao,
  cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxProgressBar, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxCheckBox,
  cxTextEdit, cxMaskEdit, cxDropDownEdit;

type
  TFrmMovHospedagemPeriodo = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1HOS_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_DT_INICIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_HR_INICIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_DT_TERMINO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_HR_TERMINO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_DT_CHEGADA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_HR_CHEGADA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_DT_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_HR_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_PESSOA_RESERVOU: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_TELEFONE_RESERVOU: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_QTDE_HOSPEDE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TAP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TAP_ABREV: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_APARTAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_VALOR_DIARIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_TOTAL_DIARIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_TOTAL_PRODUTOS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_VALOR_RECEBER: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_VALOR_RECEBIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_VALOR_DIFERENCA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_CAIXA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_DIAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirManutencao;
  public
    { Public declarations }
  end;

var
  FrmMovHospedagemPeriodo: TFrmMovHospedagemPeriodo;

implementation

{$R *.dfm}

uses UDMHospedagem, UClassHospedagem, UFtrHospedagem, UManHospedagem, UDMBase;

procedure TFrmMovHospedagemPeriodo.AbrirManutencao;
begin
  if (DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.RecordCount = 0) and (vAcaoManutencao <> 'I') and (vAcaoManutencao <> 'G') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODOHOS_ID.AsInteger;
    FrmManHospedagem := TFrmManHospedagem.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManHospedagem.ShowModal;
  finally
    FrmManHospedagem.Release;
  end;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovHospedagemPeriodo.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmMovHospedagemPeriodo.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmMovHospedagemPeriodo.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrHospedagem.ShowModal;
end;

procedure TFrmMovHospedagemPeriodo.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmMovHospedagemPeriodo.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmMovHospedagemPeriodo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassHospedagem.FecharQueryListaPeriodo();
  DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.SQL.Text := SqlPadrao;
end;

procedure TFrmMovHospedagemPeriodo.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Hospedagem_Periodo';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODO.SQL.Text;
  Application.CreateForm(TfrmFtrHospedagem, frmFtrHospedagem);
  // Abrir a Query que apresenta os dados no GRID
  UClassHospedagem.FecharQueryListaPeriodo;
  UClassHospedagem.AbrirQueryListaPeriodo();
  cxgrdcadastro.SetFocus;
end;

end.

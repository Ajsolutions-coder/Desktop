unit UPesquisarClassTrib;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxImageComboBox, cxTextEdit, cxCheckBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxContainer, Vcl.Menus, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls, dxUIAClasses;

type
  TFrmPesquisarClassTrib = class(TForm)
    lblCaption: TLabel;
    pnlResultado: TPanel;
    grpResultado: TGroupBox;
    edtPesquisa: TcxTextEdit;
    pnlControles: TPanel;
    btnConfirmar: TcxButton;
    btnCancelar: TcxButton;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwGridDBPesquisa: TcxGridDBTableView;
    cxgrdbtblvwGridDBPesquisaCST_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_STATUS: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_CODIGO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_REDUCAO_BC: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_PERC_REDUCAO_IBS: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_PERC_REDUCAO_CBS: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_TRIBUTACAO_REGULAR: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_CREDITO_PRESUMIDO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCST_CODIGO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCST_STATUS: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_CST: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCST_EXIGE_TRIBUTACAO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCST_REDUCAO_BC: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCST_REDUCAO_ALIQUOTA: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCST_TRANSFERENCIA_CREDITO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCST_DIFERIMENTO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCST_MONOFASICA: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaSITUACAO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_ESTORNO_CREDITO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCST_CPRES_IBS_ZFM: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCST_AJUSTE_CREDITO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_NFE: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_NFCE: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_CTE: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_CTE_OS: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_NF3E: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_BPE: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_NFCOM: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_NFSE: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_BPE_TM: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_BPE_TA: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_NFAG: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_NFSVIA: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_NFABI: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_NFGAS: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_DERE: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_LEGISLACAO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_ANEXO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_TIPO_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaQTDE_NCM: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_LISTA_NCM: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    cxstylSel: TcxStyle;
    cxstylInativo: TcxStyle;
    cxstylcod: TcxStyle;
    procedure edtPesquisaPropertiesChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxgrdbtblvwGridDBPesquisaCellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPesquisarClassTrib: TFrmPesquisarClassTrib;

implementation

{$R *.dfm}

uses UDMClassTrib;

procedure TFrmPesquisarClassTrib.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmPesquisarClassTrib.btnConfirmarClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TFrmPesquisarClassTrib.cxgrdbtblvwGridDBPesquisaCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  btnConfirmar.Click;
end;

procedure TFrmPesquisarClassTrib.edtPesquisaPropertiesChange(Sender: TObject);
begin
  cxgrdbtblvwGridDBPesquisa.DataController.FindCriteria.text:=(edtPesquisa.Text);
end;

procedure TFrmPesquisarClassTrib.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F12) then
    btnConfirmar.Click
  else
  if (Key = VK_ESCAPE) then
    btnCancelar.Click
  else
  if ((Shift = [ssCtrl]) and ((Key = 112) or (Key = 80))) then
    edtPesquisa.SetFocus;
end;

procedure TFrmPesquisarClassTrib.FormShow(Sender: TObject);
begin
  edtPesquisa.SetFocus;
end;

end.

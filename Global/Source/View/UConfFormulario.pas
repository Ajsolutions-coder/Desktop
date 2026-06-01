unit UConfFormulario;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons, Vcl.ExtCtrls,
  cxStyles,

  Data.DB, Vcl.AppEvnts,
  ACBrEnterTab, cxGridLevel,
  cxGridDBTableView, cxGrid, ActnMan, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, cxDBData, cxCheckBox, cxClasses, ACBrBase, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, Vcl.StdCtrls, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, Vcl.Menus, cxButtons, dxSkinWXI, dxUIAClasses;

type
  TfrmConfFormulario = class(TForm)
    pnlTitulo: TPanel;
    pnlControles: TPanel;
    cxgrdFormulario: TcxGrid;
    cxgrdFormularioDBTableView1: TcxGridDBTableView;
    cxgrdFormularioLevel1: TcxGridLevel;
    ACBrEnterTab: TACBrEnterTab;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    ApplicationEvents: TApplicationEvents;
    cxgrdFormularioDBTableView1FORM_ID: TcxGridDBColumn;
    cxgrdFormularioDBTableView1FORM_ACAO: TcxGridDBColumn;
    cxgrdFormularioDBTableView1FORM_DESCRICAO: TcxGridDBColumn;
    cxgrdFormularioDBTableView1FORM_HABILITAR: TcxGridDBColumn;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    btnCancelar: TcxButton;
    btnGravar: TcxButton;
    btnAtualizar: TcxButton;
    constructor Create(AOwner: TComponent; pAction: TActionManager );
    procedure btnAtualizarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmConfFormulario: TfrmConfFormulario;
  vAcoes: TActionManager;

implementation

{$R *.dfm}

uses UDMFormulario, UClassFormulario, UClassGlobal;

procedure TfrmConfFormulario.btnAtualizarClick(Sender: TObject);
begin
  try
    UClassFormulario.PreencherTabelaAcoes(vAcoes);
    DMFormulario.fdqryTB_FORMULARIO.Refresh;
    MessageDlg('Tabela de Formulários Atualizadas com sucesso!',mtInformation,[mbOK],0);
  except
    on Exc : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(Exc.Message, nil),mtWarning,[mbOk],0);
    end;
  end;
end;

procedure TfrmConfFormulario.btnCancelarClick(Sender: TObject);
begin
  try
    UClassFormulario.CancelarFormularios;
    MessageDlg('Alterações nos formularios canceladas com sucesso',mtInformation,[mbOK],0);
    Self.Close;
  except
    on Exc : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(Exc.Message, nil),mtWarning,[mbOk],0);
    end;
  end;
end;

procedure TfrmConfFormulario.btnDesmarcarClick(Sender: TObject);
begin
  UClassFormulario.MarcarDesmarcarFormularios('N');
end;

procedure TfrmConfFormulario.btnGravarClick(Sender: TObject);
begin
  try
    UClassFormulario.SalvarFormularios;
    MessageDlg('Alterações nos formularios gravadas no Banco de Dados com sucesso',mtInformation,[mbOK],0);
    Self.Close;
  except
    on Exc : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(Exc.Message, nil),mtWarning,[mbOk],0);
    end;
  end;
end;

procedure TfrmConfFormulario.btnMarcarClick(Sender: TObject);
begin
  UClassFormulario.MarcarDesmarcarFormularios('S');
end;

constructor TfrmConfFormulario.Create(AOwner: TComponent;
  pAction: TActionManager);
begin
  inherited Create(AOwner);
  vAcoes := pAction;
end;

procedure TfrmConfFormulario.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F3)and(btnAtualizar.Enabled) then
    btnAtualizar.Click
  else
  if (Key = VK_F12)and(btnGravar.Enabled) then
    btnGravar.Click
  else
  if (Key = VK_F10)and(btnCancelar.Enabled) then
    btnCancelar.Click;
end;

procedure TfrmConfFormulario.FormShow(Sender: TObject);
begin
  UClassFormulario.AbrirQuery;
end;

end.

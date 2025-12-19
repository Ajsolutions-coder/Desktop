unit UManUsuEscolherForm;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  cxStyles,
  Data.DB,
  cxGridLevel, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls,
  ACBrEnterTab, UClassGlobal, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, cxDBData, cxCheckBox, ACBrBase, cxClasses, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, Vcl.StdCtrls, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations, Vcl.Menus,
  cxButtons;

type
  TFrmManUsuEscolherForm = class(TForm)
    pnl1: TPanel;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdEscolherAcoes: TcxGrid;
    GridEscolherAcoesDBTableView: TcxGridDBTableView;
    GridEscolherAcoesLevel: TcxGridLevel;
    Panel1: TPanel;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    ACBrEnterTab: TACBrEnterTab;
    GridEscolherAcoesDBTableViewFORM_ID: TcxGridDBColumn;
    GridEscolherAcoesDBTableViewFORM_DESCRICAO: TcxGridDBColumn;
    GridEscolherAcoesDBTableViewFORM_ESCOLHER: TcxGridDBColumn;
    cxstylCorSel: TcxStyle;
    btnCancelar: TcxButton;
    btnConfirmar: TcxButton;
    constructor Create(AOwner: TComponent; pAbertura: TParametro);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManUsuEscolherForm: TFrmManUsuEscolherForm;
  ParametroAbertura: TParametro;

implementation

{$R *.dfm}

uses UClassUsuario, UDMUsuario;

procedure TFrmManUsuEscolherForm.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmManUsuEscolherForm.btnConfirmarClick(Sender: TObject);
var
  vFormMarcado: Boolean;     // Variavel controlar se foi marcado Algum Formulario
begin
  // Varrer Query Forms Habilitado e se estiver marcado chamar Incluir
  try
    vFormMarcado := False;
    DMUsuario.fdqryTB_FORMULARIO_HABILITADO.First;
    while (not(DMUsuario.fdqryTB_FORMULARIO_HABILITADO.Eof)) do
    begin
      // Se Registro marcado Chama Incluir
      if (DMUsuario.fdqryTB_FORMULARIO_HABILITADOFORM_ESCOLHER.AsString = 'S') then
      begin
        UClassUsuario.IncluirFormularioPermissao(DMUsuario.fdqryTB_FORMULARIO_HABILITADOFORM_ID.AsInteger, 'F', 'F', 'F', 'F');
        vFormMarcado := True;
      end;
      // Proximo registro
      DMUsuario.fdqryTB_FORMULARIO_HABILITADO.Next;
    end;
    if (vFormMarcado) then
      ModalResult := mrOk
    else
      ModalResult := mrCancel;
  except
    on Exc : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(Exc.Message, DMUsuario.fdqryTB_FORMULARIO_HABILITADO),mtWarning,[mbOk], 0);
    end;
  end;
end;

procedure TFrmManUsuEscolherForm.btnDesmarcarClick(Sender: TObject);
begin
  UClassUsuario.MarcarTodosForms('N');
end;

procedure TFrmManUsuEscolherForm.btnMarcarClick(Sender: TObject);
begin
  UClassUsuario.MarcarTodosForms('S');
end;

constructor TFrmManUsuEscolherForm.Create(AOwner: TComponent;
  pAbertura: TParametro);
begin
  inherited Create(AOwner);
  ParametroAbertura := pAbertura;
end;

procedure TFrmManUsuEscolherForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  // Desmarcar Todos Forms
  UClassUsuario.MarcarTodosForms('N');
  // Fechar Query Forms Habilitados
  UClassUsuario.FecharQueryHabilitado();
end;

procedure TFrmManUsuEscolherForm.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F12)and(btnConfirmar.Visible)and(btnConfirmar.Enabled) then
  begin
    btnConfirmar.SetFocus;
    btnConfirmar.Click
  end
  else
  if (Key = VK_ESCAPE)and(btnCancelar.Visible)and(btnCancelar.Enabled) then
  begin
    btnCancelar.SetFocus;
    btnCancelar.Click
  end;
end;

procedure TFrmManUsuEscolherForm.FormShow(Sender: TObject);
begin
  try
    // Abrir Query Formulario Habilitados para Escolha
    UClassUsuario.AbrirQueryHabilitado(ParametroAbertura);
    cxgrdEscolherAcoes.SetFocus;
  except
    on Exc : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(Exc.Message, DMUsuario.fdqryTB_FORMULARIO_HABILITADO),mtWarning,[mbOk], 0);
      Self.Close;
    end;
  end;
end;

end.

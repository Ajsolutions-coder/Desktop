unit UManUsuPerfilEscolherForm;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  cxStyles,
  Data.DB,
  cxGridLevel, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, UClassGlobal,
  ACBrEnterTab, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData,
  cxCheckBox, cxClasses, ACBrBase, cxGridCustomTableView, cxGridTableView,
  cxGridCustomView, Vcl.StdCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations, Vcl.Menus,
  cxButtons;

type
  TFrmManUsuPerfilEscolherForm = class(TForm)
    pnl1: TPanel;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdEscolherAcoes: TcxGrid;
    GridEscolherAcoesDBTableView: TcxGridDBTableView;
    GridEscolherAcoesDBTableViewFORM_ESCOLHER: TcxGridDBColumn;
    GridEscolherAcoesDBTableViewFORM_ID: TcxGridDBColumn;
    GridEscolherAcoesDBTableViewFORM_DESCRICAO: TcxGridDBColumn;
    GridEscolherAcoesLevel: TcxGridLevel;
    Panel1: TPanel;
    ACBrEnterTab: TACBrEnterTab;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxstylCorSel: TcxStyle;
    btnCancelar: TcxButton;
    btnConfirmar: TcxButton;
    constructor Create(AOwner: TComponent; pAbertura: TParametro);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManUsuPerfilEscolherForm: TFrmManUsuPerfilEscolherForm;
  ParametroAbertura: TParametro;

implementation

{$R *.dfm}

uses UDMUsuPerfil, UClassUsuPerfil;

procedure TFrmManUsuPerfilEscolherForm.btnCancelarClick(Sender: TObject);
begin
  self.Close;
end;

procedure TFrmManUsuPerfilEscolherForm.btnConfirmarClick(Sender: TObject);
begin
  // Varrer Query Forms Habilitado e se estiver marcado chamar Incluir
  try
    DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADO.First;
    while (not(DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADO.Eof)) do
    begin
      // Se Registro marcado Chama Incluir
      if (DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADOFORM_ESCOLHER.AsString = 'S') then
        UClassUsuPerfil.IncluirFormularioPerfil(DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADOFORM_ID.AsInteger);
      // Proximo registro
      DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADO.Next;
    end;
    self.Close;
  except
    on Exc : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(Exc.Message, DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADO),mtWarning,[mbOk], 0);
    end;
  end;
end;

procedure TFrmManUsuPerfilEscolherForm.btnDesmarcarClick(Sender: TObject);
begin
  UClassUsuPerfil.MarcarTodosForm('N');
end;

procedure TFrmManUsuPerfilEscolherForm.btnMarcarClick(Sender: TObject);
begin
  UClassUsuPerfil.MarcarTodosForm('S');
end;

constructor TFrmManUsuPerfilEscolherForm.Create(AOwner: TComponent;
  pAbertura: TParametro);
begin
  inherited Create(AOwner);
  ParametroAbertura := pAbertura;
end;

procedure TFrmManUsuPerfilEscolherForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  // Desmarcar Todos Forms
  UClassUsuPerfil.MarcarTodosForm('N');
  // Fechar Query Forms Habilitados
  UClassUsuPerfil.FecharQueryHabilitado();
end;

procedure TFrmManUsuPerfilEscolherForm.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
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

procedure TFrmManUsuPerfilEscolherForm.FormShow(Sender: TObject);
begin
  try
    // Abrir Query Formulario Habilitados para Escolha
    UClassUsuPerfil.AbrirQueryHabilitado(ParametroAbertura);
    cxgrdEscolherAcoes.SetFocus;
  except
    on Exc : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(Exc.Message, DMUsuarioPerfil.fdqryTB_FORMULARIO_HABILITADO),mtWarning,[mbOk], 0);
      Self.Close;
    end;
  end;
end;

end.

unit UManClienteExportar;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, cxDBLookupComboBox, JvGradient, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, JvExControls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.Buttons, Vcl.ExtCtrls,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Menus, cxButtons;

type
  TFrmManClienteExportar = class(TFrmManPadrao)
    lblEmpresa: TLabel;
    cbbEmpresa: TcxLookupComboBox;
    btnExportarTodos: TBitBtn;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnExportarTodosClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManClienteExportar: TFrmManClienteExportar;
  vHint: THintWindow;

implementation

{$R *.dfm}

uses UDMEmpresa, UClassCliente, UClassGlobal;

procedure TFrmManClienteExportar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManClienteExportar.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('EXPORTANDO CLIENTE...', 0);
    try
      UClassCliente.ExportarCliente(DMEmpresa.fdqryLISTA_EMPRESAEMP_ID.AsInteger);
    finally
      FreeAndNil(vHint);
    end;
    MessageDlg('Cliente exportado com Sucesso!', mtInformation, [mbYes], 0);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClienteExportar.btnExportarTodosClick(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('EXPORTANDO TODOS OS CLIENTES...', 0);
    try
      UClassCliente.ExportarTodosClientes(DMEmpresa.fdqryLISTA_EMPRESAEMP_ID.AsInteger);
    finally
      FreeAndNil(vHint);
    end;
    MessageDlg('Clientes exportados com Sucesso!', mtInformation, [mbYes], 0);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClienteExportar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMEmpresa.fdqryLISTA_EMPRESA.Close;
end;

procedure TFrmManClienteExportar.FormShow(Sender: TObject);
begin
  inherited;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  DMEmpresa.fdqryLISTA_EMPRESA.Open();
end;

end.

unit UManClienteLimite;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, UDMCliente, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Mask,
  JvExMask, JvToolEdit, JvBaseEdits, JvDBControls, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  UClassEmpresa, UClassCliente, UClassGlobal;

type
  TFrmManClienteLimite = class(TFrmManPadrao)
    Label2: TLabel;
    dbcbbCLIL_EMPRESA: TcxDBLookupComboBox;
    grpCredito: TGroupBox;
    lbl45: TLabel;
    lbl46: TLabel;
    lbl47: TLabel;
    dbedtCLIL_LIMITE_CREDITO: TJvDBCalcEdit;
    dbedtLIMITE_DISPONIVEL: TJvDBCalcEdit;
    dbedtLIMITE_UTILIZADO: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManClienteLimite: TFrmManClienteLimite;

implementation

{$R *.dfm}

procedure TFrmManClienteLimite.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Limite do Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    UClassCliente.FinalizarCadastroLimite('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE_LIMITE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClienteLimite.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Limite do Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassCliente.FinalizarCadastroLimite('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE_LIMITE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClienteLimite.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassEmpresa.FecharQueryLista();
end;

procedure TFrmManClienteLimite.FormShow(Sender: TObject);
begin
  inherited;
  UClassEmpresa.AbrirQueryLista();
  try
    UClassCliente.IniciarCadastroLimite(Acao, ParametroAbertura);
    dbcbbCLIL_EMPRESA.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE_LIMITE), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.

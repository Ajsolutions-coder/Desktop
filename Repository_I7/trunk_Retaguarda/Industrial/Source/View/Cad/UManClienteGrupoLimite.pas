unit UManClienteGrupoLimite;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDMClienteGrupo, UManPadrao, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits,
  JvDBControls, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, UClassGlobal,
  UClassClienteGrupo, UClassEmpresa;

type
  TFrmManClienteGrupoLimite = class(TFrmManPadrao)
    Label2: TLabel;
    dbcbbCLGL_EMPRESA: TcxDBLookupComboBox;
    grpCredito: TGroupBox;
    lbl45: TLabel;
    lbl46: TLabel;
    lbl47: TLabel;
    dbedtCLGL_LIMITE_CREDITO: TJvDBCalcEdit;
    dbedtLIMITE_DISPONIVEL: TJvDBCalcEdit;
    dbedtLIMITE_UTILIZADO: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }

    var
      vLimiteCredito: Currency;
  public
    { Public declarations }
  end;

var
  FrmManClienteGrupoLimite: TFrmManClienteGrupoLimite;

implementation

{$R *.dfm}



{ TFrmManClienteGrupoLimite }

procedure TFrmManClienteGrupoLimite.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Limite do Grupo de Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    UClassClienteGrupo.FinalizarCadastroLimite('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClienteGrupoLimite.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Limite do Grupo de Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    if (Acao = 'I') or (Acao = 'A') then
      UClassClienteGrupo.AlterarLimiteClientes(DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITECLGL_GRUPO.AsInteger,
                                               DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITECLGL_EMPRESA.AsInteger,
                                               DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITECLGL_LIMITE_CREDITO.AsCurrency);

    UClassClienteGrupo.FinalizarCadastroLimite('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClienteGrupoLimite.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassEmpresa.FecharQueryLista();
end;

procedure TFrmManClienteGrupoLimite.FormShow(Sender: TObject);
begin
  inherited;
  UClassEmpresa.AbrirQueryLista();
  try
    UClassClienteGrupo.IniciarCadastroLimite(Acao, ParametroAbertura);
    vLimiteCredito := DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITECLGL_LIMITE_CREDITO.AsCurrency;
    dbcbbCLGL_EMPRESA.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMClienteGrupo.fdqryTB_CLIENTE_GRUPO_LIMITE), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.

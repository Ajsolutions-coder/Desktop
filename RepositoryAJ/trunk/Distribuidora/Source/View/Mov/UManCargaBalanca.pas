unit UManCargaBalanca;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxProgressBar,
  Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxTextEdit,
  cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  ACBrCargaBal, JvBaseDlg, JvSelectDirectory, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, Vcl.Menus, cxButtons, dxSkinWXI, dxUIAClasses,
  dxBarBuiltInMenu, cxPC;

type
  TFrmManCargaBalanca = class(TFrmManPadrao)
    lblStatus: TLabel;
    lbl4: TLabel;
    lbl2: TLabel;
    dbedtCBAL_USUARIO: TcxDBTextEdit;
    edtNomeUsuario: TcxTextEdit;
    lbl1: TLabel;
    lbl28: TLabel;
    dbedtCBAL_CAMINHO_ARQUIVO: TJvDBComboEdit;
    Label76: TLabel;
    dbedtCBAL_DT_LANCAMENTO: TcxDBTextEdit;
    Label2: TLabel;
    dbedtCBAL_DT_EMISSAO: TJvDBDateEdit;
    lbl41: TLabel;
    dbedtCBAL_ID: TcxDBTextEdit;
    dbcbbCBAL_MODELO_BALANCA: TJvDBComboBox;
    JvSelectDirectory: TJvSelectDirectory;
    btnGerarArquivo: TBitBtn;
    ProgressBar: TcxProgressBar;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtCBAL_CAMINHO_ARQUIVOButtonClick(Sender: TObject);
    procedure btnGerarArquivoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManCargaBalanca: TFrmManCargaBalanca;

implementation

{$R *.dfm}

uses UDMCargaBalanca, UClassCargaBalanca, UClassGlobal, UClassUsuario;

procedure TFrmManCargaBalanca.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Carga da Balança?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassCargaBalanca.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaBalanca.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassCargaBalanca.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaBalanca.btnGerarArquivoClick(Sender: TObject);
begin
  inherited;
  try
    if (DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCACBAL_MODELO_BALANCA.AsString = EmptyStr) then
    begin
      dbcbbCBAL_MODELO_BALANCA.SetFocus;
      raise Exception.Create('Informe o modelo da balança.');
    end;
    UClassCargaBalanca.GerarArquivoBalanca;
    pnlDadosPrincipais.Enabled := False;
    btnCancelar.Visible := False;
    btnFechar.Visible   := True;
    MessageDlg('Arquivo gerado com sucesso!', mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaBalanca.dbedtCBAL_CAMINHO_ARQUIVOButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory.Execute) then
    DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCACBAL_CAMINHO_ARQUIVO.AsString :=  JvSelectDirectory.Directory;
end;

procedure TFrmManCargaBalanca.FormShow(Sender: TObject);
begin
  inherited;
  try
    btnConfirmar.Visible := False;
    btnGerarArquivo.Visible := (Acao = 'I');
    UClassCargaBalanca.IniciarCadastro(Acao, ParametroAbertura);
    edtNomeUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCACBAL_USUARIO.AsInteger).UsuNome;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbCBAL_MODELO_BALANCA.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCargaBalanca.fdqryTB_PROD_CARGA_BALANCA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

end.

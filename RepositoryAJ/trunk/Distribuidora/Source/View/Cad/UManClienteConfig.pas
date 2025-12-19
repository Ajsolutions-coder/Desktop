unit UManClienteConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxCheckBox,
  cxDBEdit, cxTextEdit, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.ExtDlgs, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Menus, cxButtons,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TfrmManClienteConfig = class(TFrmManPadrao)
    pnlConfig1: TPanel;
    grpImpressaoConfig: TGroupBox;
    lbl5: TLabel;
    dbcbbCLIC_TIPO_IMPRESSAO: TJvDBComboBox;
    grpMostrar: TGroupBox;
    lbl11: TLabel;
    lbl12: TLabel;
    dbcbbCLIC_MOSTRAR_PREVIEW: TJvDBComboBox;
    dbcbbCLIC_MOSTRAR_IMP: TJvDBComboBox;
    dlgOpenPicPicture: TOpenPictureDialog;
    grpFiltrar: TGroupBox;
    chckCLIC_IMP_CUPOM: TcxDBCheckBox;
    chckCLIC_IMP_ORCAMENTO: TcxDBCheckBox;
    chckCLIC_IMP_PEDIDO_VENDA: TcxDBCheckBox;
    pnlConfig2: TPanel;
    grpImpressao: TGroupBox;
    lbl6: TLabel;
    dbedtCLIC_ARQUIVO_IMPRESSAO: TcxDBTextEdit;
    btnArquivo: TBitBtn;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    dbcbbCLIC_VALIDAR_CAMPOS: TJvDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManClienteConfig: TfrmManClienteConfig;

implementation

{$R *.dfm}

uses UDMCliente, UClassCliente, UClassGlobal;

procedure TfrmManClienteConfig.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMCliente.fdqryCLIENTE_CONFIGCLIC_ARQUIVO_IMPRESSAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManClienteConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração do Cliente?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassCliente.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryCLIENTE_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteConfig.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração de Cliente?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassCliente.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryCLIENTE_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteConfig.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCliente.IniciarCadastroConf();
    dbcbbCLIC_TIPO_IMPRESSAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryCLIENTE_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.


unit UManCargaConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.ExtDlgs, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons;

type
  TfrmManCargaConfig = class(TFrmManPadrao)
    grpImpressao: TGroupBox;
    lbl5: TLabel;
    lbl6: TLabel;
    dbcbbCARGC_TIPO_IMPRESSAO: TJvDBComboBox;
    dbedtCARGC_ARQUIVO_IMPRESAO: TcxDBTextEdit;
    btnArquivo: TBitBtn;
    dlgOpenPicPicture: TOpenPictureDialog;
    grpConfiguracoes: TGroupBox;
    Label9: TLabel;
    dbcbbCARGC_ENVIAR_EMAIL: TJvDBComboBox;
    Label1: TLabel;
    dbcbbCARGC_TIPO_CARGA: TJvDBComboBox;
    Label2: TLabel;
    dbcbbCARGC_STATUS_PEDIDO: TJvDBComboBox;
    lblDeletar: TLabel;
    dbcbbCARGC_DELETAR_PEDIDO: TJvDBComboBox;
    Label3: TLabel;
    dbcbbCARGC_ORDEM_ROMANEIO: TJvDBComboBox;
    Label4: TLabel;
    dbcbbCARGC_ALTERAR_FATURADO: TJvDBComboBox;
    procedure btnArquivoClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbcbbCARGC_STATUS_PEDIDOChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManCargaConfig: TfrmManCargaConfig;

implementation

{$R *.dfm}

uses UClassGlobal, UDMCarga, UClassCarga;

procedure TfrmManCargaConfig.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMCarga.fdqryCARGA_CONFIGCARGC_ARQUIVO_IMPRESAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManCargaConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração da Carga?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassCarga.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryCARGA_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCargaConfig.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração da Carga?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassCarga.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryCARGA_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCargaConfig.dbcbbCARGC_STATUS_PEDIDOChange(Sender: TObject);
begin
  inherited;
  if (dbcbbCARGC_STATUS_PEDIDO.Text = 'TODOS') then
  begin
    dbcbbCARGC_DELETAR_PEDIDO.Visible := True;
    lblDeletar.Visible := True;
  end
  else
  if (dbcbbCARGC_STATUS_PEDIDO.Text = 'ABERTO') then
  begin
    dbcbbCARGC_DELETAR_PEDIDO.Visible := False;
    lblDeletar.Visible := False;
    DMCarga.fdqryCARGA_CONFIGCARGC_DELETAR_PEDIDO.AsString := 'A';
    dbcbbCARGC_DELETAR_PEDIDO.Refresh;
  end
  else
  if (dbcbbCARGC_STATUS_PEDIDO.Text = 'FATURADO') then
  begin
    dbcbbCARGC_DELETAR_PEDIDO.Visible := False;
    lblDeletar.Visible := False;
    DMCarga.fdqryCARGA_CONFIGCARGC_DELETAR_PEDIDO.AsString := 'F';
    dbcbbCARGC_DELETAR_PEDIDO.Refresh;
  end;
end;

procedure TfrmManCargaConfig.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.IniciarCadastroConf();
    dbcbbCARGC_TIPO_IMPRESSAO.SetFocus;
    dbcbbCARGC_STATUS_PEDIDOChange(Self);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryCARGA_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.

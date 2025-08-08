unit UManBuscaPreco;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, JvDBControls,
  cxTextEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, cxDBEdit, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxProgressBar, JvBaseDlg, JvSelectDirectory, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TfrmManBuscaPreco = class(TFrmManPadrao)
    lbl1: TLabel;
    lbl6: TLabel;
    lbl2: TLabel;
    lbl7: TLabel;
    dbedtCBP_ID: TcxDBTextEdit;
    dbedtCBP_USUARIO: TcxDBTextEdit;
    edtNomeUsuario: TcxTextEdit;
    dbcbbCBP_CAMINHO_ARQUIVO: TJvDBComboEdit;
    btnGerarArquivo: TBitBtn;
    JvSelectDirectory: TJvSelectDirectory;
    lbl3: TLabel;
    lbl4: TLabel;
    dbedtCBP_DT_LANCAMENTO: TcxDBTextEdit;
    dbedtCBP_DT_EMISSAO: TJvDBDateEdit;
    lbl5: TLabel;
    lbl8: TLabel;
    ProgressBar: TcxProgressBar;
    lblStatus: TLabel;
    procedure btnGerarArquivoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbcbbCBP_CAMINHO_ARQUIVOButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManBuscaPreco: TfrmManBuscaPreco;

implementation

{$R *.dfm}

uses UDMBuscaPreco, UClassBuscaPreco, UClassGlobal, UClassUsuario;

procedure TfrmManBuscaPreco.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Carga do Busca Preço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassBuscaPreco.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBuscaPreco.fdqryTB_BUSCA_PRECO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBuscaPreco.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBuscaPreco.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBuscaPreco.fdqryTB_BUSCA_PRECO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBuscaPreco.btnGerarArquivoClick(Sender: TObject);
begin
  inherited;
  try
    if (DMBuscaPreco.fdqryTB_BUSCA_PRECOCBP_CAMINHO_ARQUIVO.AsString = EmptyStr) then
    begin
      dbcbbCBP_CAMINHO_ARQUIVO.SetFocus;
      raise Exception.Create('Informe o caminho do arquivo.');
    end;
    ProgressBar.Position := 0;
    frmManBuscaPreco.ProgressBar.Refresh;
    UClassBuscaPreco.GerarArquivo(dbcbbCBP_CAMINHO_ARQUIVO.Text);
    pnlDadosPrincipais.Enabled := False;
    btnCancelar.Visible := False;
    btnFechar.Visible   := True;
    MessageDlg('Arquivo gerado com sucesso!', mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBuscaPreco.fdqryTB_BUSCA_PRECO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBuscaPreco.dbcbbCBP_CAMINHO_ARQUIVOButtonClick(Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory.Execute) then
    DMBuscaPreco.fdqryTB_BUSCA_PRECOCBP_CAMINHO_ARQUIVO.AsString :=  JvSelectDirectory.Directory;
end;

procedure TfrmManBuscaPreco.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ((Key = VK_F12) and (btnGerarArquivo.Visible)) then
    btnGerarArquivoClick(Sender);
end;

procedure TfrmManBuscaPreco.FormShow(Sender: TObject);
begin
  inherited;
  try
    btnConfirmar.Visible := False;
    btnGerarArquivo.Visible := (Acao = 'I');
    UClassBuscaPreco.IniciarCadastro(Acao, ParametroAbertura);
    edtNomeUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMBuscaPreco.fdqryTB_BUSCA_PRECOCBP_USUARIO.AsInteger).UsuNome;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbCBP_CAMINHO_ARQUIVO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBuscaPreco.fdqryTB_BUSCA_PRECO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

end.

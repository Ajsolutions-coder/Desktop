unit UManExportacaoTekSystem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls,
  cxDBEdit, JvBaseDlg, JvSelectDirectory, cxProgressBar, JvExStdCtrls,
  JvCombobox, JvDBCombobox, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons;

type
  TfrmManExportacaoTekSystem = class(TFrmManPadrao)
    lbl1: TLabel;
    dbedtETS_ID: TcxDBTextEdit;
    lbl3: TLabel;
    dbedtETS_DATA_GERACAO: TcxDBTextEdit;
    dbedtETS_DATA_FINAL: TJvDBDateEdit;
    lbl4: TLabel;
    dbedtETS_DATA_INICIAL: TJvDBDateEdit;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl2: TLabel;
    dbedtETS_USUARIO: TcxDBTextEdit;
    edtNomeUsuario: TcxTextEdit;
    lbl7: TLabel;
    btnGerarArquivo: TBitBtn;
    dlgOpen: TOpenDialog;
    jvSelectDirectory: TJvSelectDirectory;
    dbcbbETS_CAMINHO: TJvDBComboEdit;
    lbl8: TLabel;
    dbcbbETS_TIPO: TJvDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnGerarArquivoClick(Sender: TObject);
    procedure dbcbbETS_CAMINHOButtonClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManExportacaoTekSystem: TfrmManExportacaoTekSystem;

implementation

{$R *.dfm}

uses UClassExportacaoTekSystem, UDMExportacaoTekSystem, UClassGlobal,
  UClassUsuario;

procedure TfrmManExportacaoTekSystem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Exportação do Arquivo de Notas Fiscais?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassExportacaoTekSystem.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMExportacaoTekSystem.fdqryTB_EXPORTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManExportacaoTekSystem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassExportacaoTekSystem.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMExportacaoTekSystem.fdqryTB_EXPORTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManExportacaoTekSystem.btnGerarArquivoClick(Sender: TObject);
var
  Hint: THintWindow;
  vNomeArquivo, vTeminoArq: string;
begin
  inherited;
  try
    if (dbcbbETS_TIPO.Text = EmptyStr) then
    begin
      raise Exception.Create('Filtro não informado.');
      dbcbbETS_TIPO.SetFocus;
    end;
    if (dbedtETS_DATA_INICIAL.Date > dbedtETS_DATA_FINAL.Date) then
    begin
      raise Exception.Create('Data inicial não pode ser maior que a Final');
      dbedtETS_DATA_INICIAL.SetFocus;
    end;

    if (DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_TIPO.AsString = 'T') then
      vTeminoArq := 'ES'
    else
    if (DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_TIPO.AsString = 'E') then
      vTeminoArq := 'E'
    else
    if (DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_TIPO.AsString = 'S') then
      vTeminoArq := 'S';

    UClassExportacaoTekSystem.GerarArquivo(dbcbbETS_CAMINHO.Text, DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_TIPO.AsString, DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_DATA_INICIAL.AsDateTime, DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_DATA_FINAL.AsDateTime, 0);
    UClassExportacaoTekSystem.AtualizarDadosGeracao;
    pnlDadosPrincipais.Enabled := False;
    btnCancelar.Visible := False;
    btnGerarArquivo.Visible := False;
    btnFechar.Visible   := True;
    vNomeArquivo := (dbcbbETS_CAMINHO.Text + '\' + sLineBreak + 'NES' + TGlobal.GetInstance.EmpCnpj + vTeminoArq + '.LF');
    MessageDlg('Arquivo gerado com sucesso!' + sLineBreak + vNomeArquivo , mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMExportacaoTekSystem.fdqryTB_EXPORTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManExportacaoTekSystem.dbcbbETS_CAMINHOButtonClick(
  Sender: TObject);
begin
  inherited;
  if (jvSelectDirectory.Execute) then
    DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_CAMINHO.AsString :=  jvSelectDirectory.Directory;
end;

procedure TfrmManExportacaoTekSystem.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ((Key = VK_F12) and (btnGerarArquivo.Visible)) then
    btnGerarArquivoClick(Sender);
end;

procedure TfrmManExportacaoTekSystem.FormShow(Sender: TObject);
begin
  inherited;
  try
    btnConfirmar.Visible := False;
    btnGerarArquivo.Visible := (Acao = 'I');
    UClassExportacaoTekSystem.IniciarCadastro(Acao, ParametroAbertura);
    edtNomeUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMExportacaoTekSystem.fdqryTB_EXPORTACAOETS_USUARIO.AsInteger).UsuNome;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtETS_DATA_INICIAL.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMExportacaoTekSystem.fdqryTB_EXPORTACAO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManExportacaoTekSystem.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA INICIAL', dbedtETS_DATA_INICIAL.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtETS_DATA_INICIAL.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA FINAL', dbedtETS_DATA_FINAL.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtETS_DATA_FINAL.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.

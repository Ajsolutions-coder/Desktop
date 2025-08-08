unit UManInventarioTekSystem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, JvDBControls,
  cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, cxDBEdit, JvBaseDlg,
  JvSelectDirectory, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TfrmManInventarioTekSystem = class(TFrmManPadrao)
    lbl1: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl2: TLabel;
    lbl7: TLabel;
    dbedtETS_ID: TcxDBTextEdit;
    dbedtETS_DATA_GERACAO: TcxDBTextEdit;
    dbedtETS_DATA_ESTOQUE: TJvDBDateEdit;
    dbedtETS_USUARIO: TcxDBTextEdit;
    edtNomeUsuario: TcxTextEdit;
    dbcbbETS_CAMINHO: TJvDBComboEdit;
    btnGerarArquivo: TBitBtn;
    jvSelectDirectory: TJvSelectDirectory;
    dlgOpen: TOpenDialog;
    dbedtETS_DATA_FINAL: TJvDBDateEdit;
    dbcbbPRD_TIPO_PRODUTO: TJvDBComboBox;
    lbl42: TLabel;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnGerarArquivoClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbcbbETS_CAMINHOButtonClick(Sender: TObject);
    procedure dbedtETS_DATA_ESTOQUEExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManInventarioTekSystem: TfrmManInventarioTekSystem;

implementation

{$R *.dfm}

uses UClassGlobal, UClassInventarioTekSystem,
  UClassUsuario, UDMInventarioTekSystem;

{ TfrmManInventarioTekSystem }

procedure TfrmManInventarioTekSystem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Exportação do Arquivo de Inventário?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassInventarioTekSystem.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMInventarioTekSystem.fdqryTB_INVENTARIO_TK), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManInventarioTekSystem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassInventarioTekSystem.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMInventarioTekSystem.fdqryTB_INVENTARIO_TK), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManInventarioTekSystem.btnGerarArquivoClick(Sender: TObject);
var
  Hint: THintWindow;
  vNomeArquivo: string;
begin
  inherited;
  try
    if (dbedtETS_DATA_ESTOQUE.Date = 0) then
    begin
      raise Exception.Create('Data do Estoque não pode ser vazio.');
      dbedtETS_DATA_ESTOQUE.SetFocus;
    end;
    UClassInventarioTekSystem.GerarArquivo(dbcbbETS_CAMINHO.Text,
                                           DMInventarioTekSystem.fdqryTB_INVENTARIO_TKETS_TIPO.AsString,
                                           DMInventarioTekSystem.fdqryTB_INVENTARIO_TKETS_DATA_INICIAL.AsDateTime);
    UClassInventarioTekSystem.AtualizarDadosGeracao;
    pnlDadosPrincipais.Enabled := False;
    btnCancelar.Visible := False;
    btnGerarArquivo.Visible := False;
    btnFechar.Visible   := True;
    vNomeArquivo := (dbcbbETS_CAMINHO.Text + '\' + sLineBreak + 'INVLIVRO_' + TGlobal.GetInstance.EmpCnpj + '_' + DeleteChar('/', DateToStr(dbedtETS_DATA_ESTOQUE.Date)) + '.LF');
    MessageDlg('Arquivo gerado com sucesso!' + sLineBreak + vNomeArquivo , mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMInventarioTekSystem.fdqryTB_INVENTARIO_TK), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManInventarioTekSystem.dbcbbETS_CAMINHOButtonClick(
  Sender: TObject);
begin
  inherited;
  if (jvSelectDirectory.Execute) then
    DMInventarioTekSystem.fdqryTB_INVENTARIO_TKETS_CAMINHO.AsString :=  jvSelectDirectory.Directory;
end;

procedure TfrmManInventarioTekSystem.dbedtETS_DATA_ESTOQUEExit(Sender: TObject);
begin
  inherited;
  dbedtETS_DATA_FINAL.Date := dbedtETS_DATA_ESTOQUE.Date;
end;

procedure TfrmManInventarioTekSystem.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ((Key = VK_F12) and (btnGerarArquivo.Visible)) then
    btnGerarArquivoClick(Sender);
end;

procedure TfrmManInventarioTekSystem.FormShow(Sender: TObject);
begin
  inherited;
  try
    btnConfirmar.Visible := False;
    btnGerarArquivo.Visible := (Acao = 'I');
    UClassInventarioTekSystem.IniciarCadastro(Acao, ParametroAbertura);
    edtNomeUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMInventarioTekSystem.fdqryTB_INVENTARIO_TKETS_USUARIO.AsInteger).UsuNome;
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      dbedtETS_DATA_ESTOQUE.Date := getNow;
      dbedtETS_DATA_ESTOQUE.SetFocus;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMInventarioTekSystem.fdqryTB_INVENTARIO_TK), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManInventarioTekSystem.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA DO ESTOQUE', dbedtETS_DATA_ESTOQUE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtETS_DATA_ESTOQUE.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.

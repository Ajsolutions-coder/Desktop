unit UFrmManBorderoCobrancaItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvBaseEdits, JvDBControls, Vcl.Mask, JvExMask,
  JvToolEdit, cxTextEdit, cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  Vcl.Menus, cxButtons;

type
  TfrmManBorderoCobrancaItem = class(TFrmManPadrao)
    grpItem: TGroupBox;
    lbl1: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    dbedtBCI_SEQUENCIAL: TcxDBTextEdit;
    dbedtBCI_CLIENTE: TcxDBTextEdit;
    dbedtBCI_RECEBIMENTO: TcxDBTextEdit;
    dbedtBCI_DT_EMISSAO: TJvDBDateEdit;
    dbedtBCI_VALOR: TJvDBCalcEdit;
    dbcbbBCI_STATUS: TJvDBComboBox;
    lbl2: TLabel;
    dbedtBCI_DT_VCTO: TJvDBDateEdit;
    lbl9: TLabel;
    lbl5: TLabel;
    edtNomeCliente: TcxTextEdit;
    edtUsuario: TcxTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    edtNomeVendedor: TcxTextEdit;
    dbcbbBCI_VENDEDOR: TJvDBComboEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbBCI_VENDEDORExit(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarcontrolesTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosCliente();
    procedure CarregarDadosUsuario();
    procedure CarregarVendedor;

  public
    { Public declarations }
  end;

var
  frmManBorderoCobrancaItem: TfrmManBorderoCobrancaItem;

implementation

{$R *.dfm}

uses UDMBorderoCobranca, UClassBorderoCobranca, UClassGlobal, UClassUsuario,
  UClassCliente, UntPesquisar;

procedure TfrmManBorderoCobrancaItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosCliente();
    CarregarDadosUsuario();
    CarregarVendedor();
    if (Acao = 'A') then
    begin
      dbedtBCI_DT_VCTO.SetFocus
    end;
    UClassBorderoCobranca.CalcularBordero(Acao);
  end;
end;

procedure TfrmManBorderoCobrancaItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Cobrança no Borderô?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassBorderoCobranca.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoCobrancaItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    UClassBorderoCobranca.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoCobrancaItem.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEMBCI_CLIENTE.AsString = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEMBCI_CLIENTE.AsInteger);
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmManBorderoCobrancaItem.CarregarDadosUsuario;
Var
  vUsuario: TUsuario;
begin
  edtUsuario.Text := EmptyStr;
  vUsuario := TUsuario.Create;
  try
    if (not (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_USUARIO.AsInteger > 0)) then
      exit;
    vUsuario := UClassUsuario.RetornarDadosUsuario(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_USUARIO.AsInteger);
    edtUsuario.Text := vUsuario.UsuNome;
    // se Não encontrar Usuário para o ID informado
    if (vUsuario.UsuId = 0) then
    begin
      MessageDlg('Não existe Usuário Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_USUARIO.Clear;
    end;
  finally
    vUsuario.Free;
  end;
end;

procedure TfrmManBorderoCobrancaItem.CarregarVendedor;
begin
end;

procedure TfrmManBorderoCobrancaItem.dbcbbBCI_VENDEDORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoCobrancaItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoCobranca.IniciarCadastroItem(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEMBCI_SEQUENCIAL.AsInteger;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManBorderoCobrancaItem.ValidarCampos(
  var mensagem: string): Boolean;
var
  vQtde: Integer; //Auxiliar na validação da qtde digitada com a caixa master
  vResto: Currency;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA VENCIMENTO', DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEMBCI_DT_VCTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtBCI_DT_VCTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VALOR DA COBRANÇA', DMBorderoCobranca.fdqryTB_BORDERO_COB_ITEMBCI_VALOR.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtBCI_VALOR.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.


unit UManHospedes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxDBEdit,
  cxMaskEdit, cxSpinEdit, cxTimeEdit, JvToolEdit, JvDBControls, Vcl.Mask,
  JvExMask, cxTextEdit, UDMHospedagem, cxMemo, UClassHospedagem, UClassGlobal,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmManHospedes = class(TFrmManPadrao)
    Label8: TLabel;
    btnIncluirCliente: TSpeedButton;
    btnAlterarCliente: TSpeedButton;
    Label9: TLabel;
    edtNomeCliente: TcxTextEdit;
    dbedtHHOS_CLIENTE: TJvDBComboEdit;
    grpChegada: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dbedtHHOS_DATA_CHEGADA: TJvDBDateEdit;
    dbedtHOS_HR_CHEGADA: TcxDBTimeEdit;
    grpSaida: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    dbedtHHOS_DATA_SAIDA: TJvDBDateEdit;
    dbedtHHOS_HORA_SAIDA: TcxDBTimeEdit;
    Label13: TLabel;
    Label14: TLabel;
    Label17: TLabel;
    dbedtHHOS_USUARIO: TcxDBTextEdit;
    edtNomeUsuarioBloqueio: TcxTextEdit;
    dbedtHHOS_DT_LANCAMENTO: TcxDBTextEdit;
    lbl20: TLabel;
    dbedtHHOS_SEQUENCIA: TcxDBTextEdit;
    grpObservacao: TGroupBox;
    dbmmoPEV_OBSERVACAO: TcxDBMemo;
    grpPlaca: TGroupBox;
    dbedtHHOS_PLACA: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtHHOS_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtHHOS_CLIENTEExit(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtHHOS_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosUsuario;
    procedure CarregarDadosCliente;
  public
    { Public declarations }
  end;

var
  FrmManHospedes: TFrmManHospedes;

implementation

uses
  UClassUsuario, UntPesquisar, UDMCliente, UClassCliente, UManCliente;

{$R *.dfm}

procedure TFrmManHospedes.AjustarControlesTela(pSituacao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
    dbedtHHOS_CLIENTE.SetFocus;

  CarregarDadosUsuario;
  CarregarDadosCliente;
end;

procedure TFrmManHospedes.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Hóspede?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassHospedagem.FinalizarCadastroHospede('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSP_HOSPEDE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedes.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Hóspede?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassHospedagem.FinalizarCadastroHospede('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSP_HOSPEDE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedes.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNomeCliente.Clear;
  if (DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_CLIENTE.AsString = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_CLIENTE.AsInteger);
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_CLIENTE.Clear;
      edtNomeCliente.Clear;
      dbedtHHOS_CLIENTE.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManHospedes.CarregarDadosUsuario;
var
  vUsuario: TUsuario;
begin
  edtNomeUsuarioBloqueio.Clear;
  if (dbedtHHOS_USUARIO.Text = EmptyStr) then
    Exit;
  vUsuario := UClassUsuario.RetornarDadosUsuario(DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_USUARIO.AsInteger);
  try
    edtNomeUsuarioBloqueio.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TFrmManHospedes.dbedtHHOS_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmManHospedes.dbedtHHOS_CLIENTEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedes.dbedtHHOS_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtHHOS_CLIENTE.text = EmptyStr) then
    dbedtHHOS_CLIENTEButtonClick(self);
end;

procedure TFrmManHospedes.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.IniciarCadastroHospede(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSP_HOSPEDE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedes.btnIncluirClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  try
    vAberturaCliente.pString01 := 'HOSPEDE';
    FrmManCliente := TFrmManCliente.Create(Self, 'I', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
end;

procedure TFrmManHospedes.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
  CarregarDadosCliente;
end;

function TFrmManHospedes.ValidarCampos(var mensagem: string): Boolean;
begin
  result := True;
end;

end.

unit UManObras;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.UITypes, System.Variants, System.Classes, Vcl.Graphics,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxTextEdit, cxDBEdit, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TFrmManObras = class(TFrmManPadrao)
    lbl1: TLabel;
    dbedtCAS_ID: TcxDBTextEdit;
    Label1: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label2: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label3: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    DbedtOBR_CLIENTE: TJvDBComboEdit;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    edtRazaoSocial: TcxTextEdit;
    Label4: TLabel;
    lbl17: TLabel;
    procedure DbedtOBR_CLIENTEButtonClick(Sender: TObject);
    procedure DbedtOBR_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DbedtOBR_CLIENTEExit(Sender: TObject);

  private
    { Private declarations }
    procedure CarregarDadosCliente();
    function ValidarCampos(var mensagem: string): Boolean;

  public
    { Public declarations }
  end;

var
  FrmManObras: TFrmManObras;

implementation

{$R *.dfm}

uses UDMObras, UDMCliente, UClassCliente, UntPesquisar, UClassGlobal,
  UClassObras, UDMCascalho;

procedure TFrmManObras.DbedtOBR_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMObras.fdqryTB_OBRASOBR_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmManObras.DbedtOBR_CLIENTEExit(Sender: TObject);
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

procedure TFrmManObras.DbedtOBR_CLIENTEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
 begin
  inherited;
  if (Key = VK_RETURN) and (dbedtObr_CLIENTE.text = EmptyStr) then
    dbedtObr_CLIENTEButtonClick(self);
end;

procedure TFrmManObras.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassObras.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMObras.fdqryTB_OBRASOBR_ID.AsInteger;
    //AjustarControlesTela('SHOW');
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMObras.fdqryTB_OBRAS), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;

  if (Acao = 'I') or (Acao = 'A') then
    DbedtOBR_CLIENTE.SetFocus;
end;

procedure TFrmManObras.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Cadastro de Obras?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassObras.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMObras.fdqryTB_OBRAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManObras.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda Obras de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir esta Obra?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassObras.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMObras.fdqryTB_OBRAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManObras.CarregarDadosCliente;
Var
  objCliente : TCliente;
begin
  edtRazaoSocial.Clear;

  objCliente := TCliente.Create;
  try
    if (not (DMObras.fdqryTB_OBRASOBR_CLIENTE.AsInteger > 0)) then
      exit;
    //Carregando o objeto cliente;
    objCliente := UClassCliente.RetornarDadosCliente(DMObras.fdqryTB_OBRASOBR_CLIENTE.AsInteger);
    {Caso não encontrar CLIENTE para o ID informado}
    if (objCliente.CliId = 0) then
    begin

      MessageDlg('Não existe Cliente cadastrado para o ID informado', mtWarning, [mbOK], 0);
      dbedtObr_CLIENTE.Clear;
      dbedtObr_CLIENTE.SetFocus;
      Exit;
    end;

    //Carregando os campos
    edtRazaoSocial.Text    := objCliente.CliRSocialNome;

  finally
    objCliente.Free;
  end;
end;

function TFrmManObras.ValidarCampos(var mensagem: string): Boolean;
begin

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', dbedtObr_CLIENTE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtObr_CLIENTE.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ENDEREÇO', cxDBTextEdit3.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    cxDBTextEdit3.SetFocus;
    Result := False;
    Exit;
  end;



  Result := True;
end;

end.

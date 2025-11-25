unit UFrmManClienteAvulso;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit, Vcl.Mask, JvExMask,
  JvToolEdit, cxTextEdit, UClassCliente, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, UClassOrcamento,
  UFrmOrcamentoPesquisaCliente, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmManClienteAvulso = class(TFrmManPadrao)
    lbl25: TLabel;
    lbl23: TLabel;
    lbl24: TLabel;
    lbl26: TLabel;
    lbl28: TLabel;
    lbl29: TLabel;
    lbl30: TLabel;
    lbl31: TLabel;
    lbl1: TLabel;
    lbl3: TLabel;
    ACBrEnterTab1: TACBrEnterTab;
    dbedtORC_CLIENTE_NOME: TcxDBTextEdit;
    dbedtORC_CLIENTE_CNPJ_CPF: TcxDBTextEdit;
    dbedtORC_CLIENTE_IE_CI: TcxDBTextEdit;
    dbedtORC_CLIENTE_ENDERECO: TcxDBTextEdit;
    dbedtORC_CLIENTE_ESTADO: TcxDBTextEdit;
    dbedtORC_CLIENTE_BAIRRO: TcxDBTextEdit;
    dbedtORC_CLIENTE_TEL: TcxDBTextEdit;
    dbedtORC_CLIENTE_CEP: TcxDBTextEdit;
    dbedtORC_CLIENTE_NUMERO: TcxDBTextEdit;
    Label1: TLabel;
    dbcbbORC_CLIENTE_COD_CIDADE: TcxDBLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbcbbORC_CLIENTE_COD_CIDADEExit(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCliente();
    procedure CarregarDadosCidade();
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
    var
      vCliente: TCliente;
      vValorPrazo, vLimiteCredito, vTotalChequeInadiplente, vTotalRecVencidos: Currency;
      vMsgCheque, vMsgRcbtoVcto, vMsgLimite: string;
  end;

var
  frmManClienteAvulso: TfrmManClienteAvulso;

implementation

{$R *.dfm}

uses UClassGlobal, UntPesquisar, UDMOrcamento, UDMCliente, UDMCidade, UClassCidade, UFrmFinalizaOrcamentoPrazo;

procedure TfrmManClienteAvulso.btnCancelarClick(Sender: TObject);
begin
  inherited;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_AVULSO.AsString   := 'N';
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_NOME.AsString     := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CNPJ_CPF.AsString := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_IE_CI.AsString    := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_ENDERECO.AsString := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_BAIRRO.AsString   := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CIDADE.AsString   := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CEP.AsString      := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_ESTADO.AsString   := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_TEL.AsString      := EmptyStr;
  Self.Close;
end;

procedure TfrmManClienteAvulso.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (not(ValidarCampos(mensagem))) then
    raise Exception.Create(mensagem);

  //Tudo ok, então pode fecha e alimentar a variavel no frmFinalizaCupom
  ModalResult := mrOk;
end;

procedure TfrmManClienteAvulso.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_ESTADO.AsString := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CIDADE.AsString := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_COD_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_COD_CIDADE.AsInteger, EmptyStr);

    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_ESTADO.AsString := vCidade.CidUF;

    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CEP.AsString = EmptyStr)then
      DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CEP.AsString := vCidade.CidCep;

    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CIDADE.AsString := vCidade.CidNome;

    if not(DMCliente.fdqryCLIENTE_CONFIGCLIC_VALIDAR_CAMPOS.AsString = 'N') then
    begin
      // se Não encontrar CIDADE para o ID informado
      if (vCidade.CidId = 0) then
      begin
        MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
        DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_COD_CIDADE.Clear;
        dbcbbORC_CLIENTE_COD_CIDADE.SetFocus;
      end;
    end;

  finally
    vCidade.Free;
  end;
end;

procedure TfrmManClienteAvulso.CarregarDadosCliente;
begin
  try
    if (vCliente.CliId = 0) then
      raise Exception.Create('Cliente informado não Existe');
    if (vCliente.CliStatus = 'I') then
      raise Exception.Create('Cliente INATIVO não pode ser informado.');

    vLimiteCredito          := vCliente.CliLimiteDisponivel;
    vTotalChequeInadiplente := UClassCliente.TotalChequeInadiplente(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);
    vTotalRecVencidos       := UClassCliente.TotalRecebimentosVencidos(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);

    if Assigned(FrmFinalizaOrcamentoPrazo) then
    begin
      if (vTotalChequeInadiplente > 0) then
      begin
        vMsgCheque := 'Total em CHEQUES DEVOLVIDOS: ' + FormatFloat('R$ ,0.00', vTotalChequeInadiplente) + sLineBreak + sLineBreak;
      end;

      if (vTotalRecVencidos > 0) then
      begin
        vMsgRcbtoVcto := 'Total de RECEBIMENTOS VENCIDOS: ' + FormatFloat('R$ ,0.00', vTotalRecVencidos) + sLineBreak + sLineBreak;
      end;

      if (vLimiteCredito < vValorPrazo) or (vTotalChequeInadiplente > 0) or (vTotalRecVencidos > 0) then
      begin
        if MessageDlg('Cliente possui pendências financeiras.' + sLineBreak + sLineBreak + sLineBreak +
                       vMsgCheque +
                       vMsgRcbtoVcto +
                      'Deseja liberar a venda?',  mtWarning, mbYesNoCancel, 0) = mrYes
        then
        begin
          if not(UClassOrcamento.VerificarPermissao('Libera Limite')) then
            raise Exception.Create('Cliente não foi liberado!');
        end;
      end;
    end;

    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger            := vCliente.CliId;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_NOME.AsString        := vCliente.CliRSocialNome;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CNPJ_CPF.AsString    := vCliente.CliCnpjCpf;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_IE_CI.AsString       := vCliente.CliIeRg;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_ENDERECO.AsString    := vCliente.CliEndereco;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_NUMERO.AsString      := vCliente.CliNumero;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_BAIRRO.AsString      := vCliente.CliBairro;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_COD_CIDADE.AsInteger := vCliente.CliCidade.CidId;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CIDADE.AsString      := vCliente.CliCidade.CidNome;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CEP.AsString         := vCliente.CliCep;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_ESTADO.AsString      := vCliente.CliCidade.CidUF;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_TEL.AsString         := vCliente.CliTelefone;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmManClienteAvulso.dbcbbORC_CLIENTE_COD_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteAvulso.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassOrcamento.FecharQueryListaCidade;
end;

procedure TfrmManClienteAvulso.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  vAbertura: TParametro;
begin
  inherited;
  if (Key = VK_F4) then
  begin
    try
      UClassOrcamento.AbrirQueryPesquisaCliente;
      try
        // Abre tela para finalizar Cupom
        if (FrmOrcamentoPesquisaCliente.ShowModal = mrOk) then
        begin
          //DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger := DMOrcamento.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
          //vCliente := UClassCliente.RetornarDadosCliente(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);
          vCliente := UClassCliente.RetornarDadosCliente(DMOrcamento.fdqryPESQUISA_CLIENTECLI_ID.AsInteger);
          CarregarDadosCliente;
          dbedtORC_CLIENTE_NOME.SetFocus;
        end;
      finally
        UClassOrcamento.FecharQueryPesquisaCliente;
      end;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TfrmManClienteAvulso.FormKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if key = #13 then
    key := #0;
end;

procedure TfrmManClienteAvulso.FormShow(Sender: TObject);
begin
  inherited;
  dbedtORC_CLIENTE_NOME.SetFocus;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_AVULSO.AsString := 'S';
  UClassOrcamento.AbrirQueryListaCidade;
end;

function TfrmManClienteAvulso.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'RAZÃO SOCIAL', dbedtORC_CLIENTE_NOME.Text))
  then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtORC_CLIENTE_NOME.SetFocus;
    Result := False;
    Exit;
  end;
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CNPJ/CPF', dbedtORC_CLIENTE_CNPJ_CPF.Text))
//  then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtORC_CLIENTE_CNPJ_CPF.SetFocus;
//    Result := False;
//    Exit;
//  end;
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ENDEREÇO', dbedtORC_CLIENTE_ENDERECO.Text))
//  then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtORC_CLIENTE_ENDERECO.SetFocus;
//    Result := False;
//    Exit;
//  end;
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO', dbedtORC_CLIENTE_NUMERO.Text))
//  then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtORC_CLIENTE_NUMERO.SetFocus;
//    Result := False;
//    Exit;
//  end;
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'BAIRRO', dbedtORC_CLIENTE_BAIRRO.Text))
//  then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtORC_CLIENTE_BAIRRO.SetFocus;
//    Result := False;
//    Exit;
//  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CIDADE', dbcbbORC_CLIENTE_COD_CIDADE.Text))
  then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbORC_CLIENTE_COD_CIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'UF', dbedtORC_CLIENTE_ESTADO.Text))
  then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtORC_CLIENTE_ESTADO.SetFocus;
    Result := False;
    Exit;
  end;
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CEP', dbedtORC_CLIENTE_CEP.Text))
//  then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtORC_CLIENTE_CEP.SetFocus;
//    Result := False;
//    Exit;
//  end;
  Result := True;
end;

end.

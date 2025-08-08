unit UManEndereco;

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
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxTextEdit, UDMEndereco, UClassEndereco, UClassAuditoria, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxImageComboBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, UClassGlobal, UDMCidade,
  UClassCidade, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus,
  dxDateRanges, dxScrollbarAnnotations, cxButtons, ACBrCEP;

type
  TFrmManEndereco = class(TFrmManPadrao)
    Panel6: TPanel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label40: TLabel;
    Label52: TLabel;
    Label26: TLabel;
    dbedtEND_ENDERECO: TcxDBTextEdit;
    dbedtEND_COMPLEMENTO: TcxDBTextEdit;
    dbedtEND_NUMERO: TcxDBTextEdit;
    dbedtEND_BAIRRO: TcxDBTextEdit;
    dbcbbEND_CIDADE: TcxDBLookupComboBox;
    dbmskEND_CEP: TcxDBMaskEdit;
    dbmskEND_CNPJ: TcxDBMaskEdit;
    Label1: TLabel;
    dbedtEND_ID: TcxDBTextEdit;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    edtUF: TcxTextEdit;
    edtCodMunicipio: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbcbbEND_CIDADEExit(Sender: TObject);
    procedure dbmskEND_CEPExit(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela();
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosCidade();
  public
    { Public declarations }
    vIDEndereco: Integer;
  end;

var
  FrmManEndereco: TFrmManEndereco;


implementation

uses
  UDMBase;

{$R *.dfm}

procedure TFrmManEndereco.AjustarControlesTela;
begin
  CarregarDadosCidade;
  if ((Acao = 'I') or (Acao = 'A')) then
    dbmskEND_CEP.SetFocus;
end;

procedure TFrmManEndereco.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    UClassEndereco.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEndereco.fdqryTB_ENDERECO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEndereco.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Endereço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    UClassEndereco.FinalizarCadastro('CON', Acao);
    ModalResult := mrOK;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEndereco.fdqryTB_ENDERECO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEndereco.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  edtUF.Clear;
  edtCodMunicipio.Clear;
  if (not (DMEndereco.fdqryTB_ENDERECOEND_CIDADE.AsInteger > 0)) then
    exit;
  try
    vCidade := UClassCidade.RetornarDadosCidade(DMEndereco.fdqryTB_ENDERECOEND_CIDADE.AsInteger, EmptyStr);
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      dbcbbEND_CIDADE.SetFocus;
    end;

    edtUF.Text := vCidade.CidUF;
    edtCodMunicipio.Text := vCidade.CidCodMunicipio;

    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMEndereco.fdqryTB_ENDERECOEND_CEP.AsString = EmptyStr)then
      DMEndereco.fdqryTB_ENDERECOEND_CEP.AsString     := vCidade.CidCep;
  finally
    FreeAndNil(vCidade);
  end;
end;

procedure TFrmManEndereco.dbcbbEND_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEndereco.fdqryTB_ENDERECO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEndereco.dbmskEND_CEPExit(Sender: TObject);
var
   i : integer;
   pEstado, pCidade: string;
   vHint: THintWindow;
begin
  inherited;
  if (DMEndereco.fdqryTB_ENDERECOEND_ENDERECO.AsString = EmptyStr) then
  begin
    try
      vHint := Tglobal.GetInstance.MensagemAviso('AGUARDE! CONSULTANDO O CEP...', 100);

      DMBase.ACBrCEP.WebService := TACBrCEPWebService(TGlobal.GetInstance.EmpcBuscaCEP);
      DMBase.ACBrCEP.BuscarPorCEP(TGlobal.GetInstance.FormatarCampo('CEP', DMEndereco.fdqryTB_ENDERECOEND_CEP.AsString));

      for i := 0 to DMBase.ACBrCEP.Enderecos.Count -1 do
      begin
        DMEndereco.fdqryTB_ENDERECOEND_ENDERECO.AsString    := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Tipo_Logradouro + ' ' + DMBase.ACBrCEP.Enderecos[i].Logradouro, False)));
        DMEndereco.fdqryTB_ENDERECOEND_COMPLEMENTO.AsString := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Complemento, False)));

        DMEndereco.fdqryTB_ENDERECOEND_BAIRRO.AsString      := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Bairro, False)));

        pCidade := DMBase.ACBrCEP.Enderecos[i].Municipio;
        pEstado := DMBase.ACBrCEP.Enderecos[i].UF;

        if (pCidade = 'Diamante-Ubá') then
          pCidade := 'DIAMANTE';

        if (pCidade = EmptyStr) then
        begin
          pCidade := 'UBA';
          pEstado := 'MG';
        end;

        pCidade := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(pCidade, False)));

        //Procuro estado
        if (DMCidade.fdqryLISTA_ESTADO.Locate('EST_SIGLA', pEstado)) then
        begin
          if (DMCidade.fdqryLISTA_CIDADE.Locate('CID_NOME; CID_ESTADO', VarArrayOf([pCidade, DMCidade.fdqryLISTA_ESTADOEST_ID.AsInteger]), [])) then
          begin
            DMEndereco.fdqryTB_ENDERECOEND_CIDADE.AsInteger := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;
            CarregarDadosCidade;
          end;
        end
      end;
    finally
      FreeAndNil(vHint);
    end;
  end;
end;

procedure TFrmManEndereco.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Endereco';
  inherited;
  try
    UClassEndereco.IniciarCadastro(Acao, ParametroAbertura);
    vIDEndereco := DMEndereco.fdqryTB_ENDERECOEND_ID.AsInteger;
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEndereco.fdqryTB_ENDERECO), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManEndereco.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := False;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ENDEREÇO', DMEndereco.fdqryTB_ENDERECOEND_ENDERECO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtEND_ENDERECO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO', DMEndereco.fdqryTB_ENDERECOEND_NUMERO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtEND_NUMERO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'BAIRRO', DMEndereco.fdqryTB_ENDERECOEND_BAIRRO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtEND_BAIRRO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CIDADE', DMEndereco.fdqryTB_ENDERECOEND_CIDADE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbEND_CIDADE.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CEP', DMEndereco.fdqryTB_ENDERECOEND_CEP.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbmskEND_CEP.SetFocus;
    Result := False;
    Exit;
  end;
  // Validar Cep
  if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'CEP','', DMEndereco.fdqryTB_ENDERECOEND_CEP.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbmskEND_CEP.SetFocus;
    Result := false;
    Exit;
  end;

  Result := True;
end;

end.

unit UManProdutoGradeIdentificacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits,
  JvDBControls, cxTextEdit, cxDBEdit, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, JvExStdCtrls,
  JvCombobox, JvDBCombobox;

type
  TfrmManProdutoGradeIdentificacao = class(TFrmManPadrao)
    grpProduto: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtPRDGI_PRODUTO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    dbedtPRDGI_GRADE: TcxDBTextEdit;
    Label1: TLabel;
    Label9: TLabel;
    dbedtPRDGI_QUANTIDADE: TJvDBCalcEdit;
    dbedtPRDGI_DESCRICAO: TcxDBTextEdit;
    dbedtGRA_DESCRICAO: TcxDBTextEdit;
    dbedtPRDGI_PRECO_VENDA: TJvDBCalcEdit;
    lbl3: TLabel;
    dbcbbPRDGI_DEPENDENTE: TJvDBComboBox;
    lbl19: TLabel;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManProdutoGradeIdentificacao: TfrmManProdutoGradeIdentificacao;

implementation

uses
  UClassGlobal, UClassProduto, UDMProduto;

{$R *.dfm}

{ TfrmManProdutoGradeIdentificao }

procedure TfrmManProdutoGradeIdentificacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Grade de Descrição?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroPromocao('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManProdutoGradeIdentificacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Grade de Descrição?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroGradeIdentificacao('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManProdutoGradeIdentificacao.FormShow(Sender: TObject);
begin
  inherited;
  try
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
    ParametroAbertura.pInteger02 := DMProduto.fdqryLISTA_PRODUTO_GRADEPRDG_GRADE.AsInteger;
    ParametroAbertura.pInteger03 := DMProduto.fdqryLISTA_PROD_QTDE_GRADEPRDGI_SEQUENCIA.AsInteger;
    UClassProduto.IniciarCadastroGradeIdentificacao(Acao, ParametroAbertura);
    if (Acao = 'I') or (Acao = 'A') then
      dbedtPRDGI_DESCRICAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManProdutoGradeIdentificacao.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if (DMProduto.fdqryTB_PROD_QTDE_GRADEPRDGI_DESCRICAO.AsString = EmptyStr) then
  begin
    mensagem := ' O campo obrigatório DESCRIÇÃO não foi informado! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRDGI_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(DMProduto.fdqryTB_PROD_QTDE_GRADEPRDGI_PRECO_VENDA.AsCurrency > 0) then
  begin
    mensagem := ' O campo obrigatório PREÇO VENDA não foi informado! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRDGI_PRECO_VENDA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(DMProduto.fdqryTB_PROD_QTDE_GRADEPRDGI_QUANTIDADE.AsCurrency > 0) then
  begin
    mensagem := ' O campo obrigatório QUANTIDADE não foi informado! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRDGI_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.

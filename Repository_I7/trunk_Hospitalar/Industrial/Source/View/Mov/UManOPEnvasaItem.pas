unit UManOPEnvasaItem;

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
  dxSkinXmas2008Blue, cxTextEdit, cxDBEdit, JvBaseEdits, JvDBControls,
  Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, Vcl.Buttons, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls;

type
  TFrmManOPEnvasaItem = class(TFrmManPadrao)
    pnl3: TPanel;
    grpItem: TGroupBox;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl6: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    lbl7: TLabel;
    edtOP_PRODUTO: TJvDBComboEdit;
    edtPRDE_QUANTIDADE: TJvDBCalcEdit;
    dbedtOP_UNIDADE: TcxDBTextEdit;
    edtDescricaoProduto: TcxTextEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtOP_PRODUTOButtonClick(Sender: TObject);
    procedure edtOP_PRODUTOExit(Sender: TObject);
    procedure edtOP_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure CarregarDadosEnvasamento();
  public
    { Public declarations }
  end;

var
  FrmManOPEnvasaItem: TFrmManOPEnvasaItem;

implementation

{$R *.dfm}

uses UDMOrdemProducao, UClassOrdemProducao, UClassGlobal, UDMProduto,
  UClassProduto, UntPesquisar, UFrmPesquisaEnvasamento;

procedure TFrmManOPEnvasaItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Envasamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassOrdemProducao.FinalizarCadastroEnvasaItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOPEnvasaItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
//  try
//  if (validarcampos(mensagem)) then
//  begin
    UClassOrdemProducao.FinalizarCadastroEnvasaItem('CON', Acao);
    Self.Close;
//  end
//  else
//    raise Exception.Create(mensagem);
//
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ENVASAMENTO), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmManOPEnvasaItem.CarregarDadosEnvasamento;
var
  vProdutoEnv: TProduto;  // TEnvasamento;
begin
  edtDescricaoProduto.Clear;
  if (edtOP_PRODUTO.Text = EmptyStr) then
    Exit;

  vProdutoEnv := UClassProduto.RetornarDadosProduto(DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_PRODUTO.AsInteger);

  try
    edtDescricaoProduto.Text := vProdutoEnv.PrdDescricao; // .EnvEvasamentoDescricao;
    dbedtOP_UNIDADE.Text     := vProdutoEnv.PrdUNVenda;   // .EnvUnidade;
    if (Acao = 'I') then
    begin
      edtOP_PRODUTO.Enabled := False;
    end;
  finally
    FreeAndNil(vProdutoEnv);
  end;
  edtPRDE_QUANTIDADE.SetFocus;
end;

procedure TFrmManOPEnvasaItem.edtOP_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaEnvasamento(DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_PRODUTO.AsInteger);
    Application.CreateForm(TFrmPesquisarEnvasamento, FrmPesquisarEnvasamento);

      FrmPesquisar := TFrmPesquisar.Create(Self,  UClassProduto.RetornaQueryPesquisaEnvasamento, 800, 600);

      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Envasamento';
      try
        if (FrmPesquisar.ShowModal = mrOk) then
        begin
          //DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_ENVASAMENTOPRDE_PRODUTO_ENVASAMENTO.AsInteger;
          DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_PRODUTO.AsInteger := UClassProduto.RetornaQueryPesquisaEnvasamento.FieldByName('PRDE_PRODUTO_ENVASAMENTO').AsInteger;
          CarregarDadosEnvasamento();
          edtPRDE_QUANTIDADE.SetFocus;
        end;
      finally
        FrmPesquisar.Release;
        //UClassProduto.FecharQueryPesquisa;
      end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManOPEnvasaItem.edtOP_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEnvasamento;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOPEnvasaItem.edtOP_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtOP_PRODUTO.Text = EmptyStr) then
    edtOP_PRODUTOButtonClick(Self);
end;

procedure TFrmManOPEnvasaItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassOrdemProducao.IniciarCadastroEnvasaItem(Acao, ParametroAbertura);
    //AjustarControlesTela();

    if ((Acao = 'A') or (Acao = 'V')) then
      CarregarDadosEnvasamento();

    if ((Acao = 'I') ) then
      edtOP_PRODUTO.SetFocus;
      //edtOP_PRODUTOButtonClick(Sender);    // Vamos chamar o ON EXIT automaticamente para abrir já a pesquisa sem precisar dar um ENTER.
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ENVASAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;





end.

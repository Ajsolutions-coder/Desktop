unit UFrmManBalcaoQtdeTouch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.ExtCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls,
  Vcl.Buttons, FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  cxTextEdit, cxMemo;

type
  TfrmManBalcaoQtdeTouch = class(TFrmManPadrao)
    pnlFoto: TPanel;
    pnlBotoes: TPanel;
    pnlDescricao: TPanel;
    imgFoto: TImage;
    btnDiminui5: TBitBtn;
    btnDiminui3: TBitBtn;
    btnDiminui1: TBitBtn;
    btnAumenta1: TBitBtn;
    btnAumenta3: TBitBtn;
    btnAumenta5: TBitBtn;
    lblDescricao: TLabel;
    btnExcluir: TBitBtn;
    pnl1: TPanel;
    grpObservacao: TGroupBox;
    mmoObservacao: TcxMemo;
    procedure FormShow(Sender: TObject);
    procedure btnDiminui5Click(Sender: TObject);
    procedure btnDiminui3Click(Sender: TObject);
    procedure btnDiminui1Click(Sender: TObject);
    procedure btnAumenta1Click(Sender: TObject);
    procedure btnAumenta3Click(Sender: TObject);
    procedure btnAumenta5Click(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure imgFotoClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioComplementoTouch();
    procedure AjustarControleTela();
    procedure AlterarQtdePedido(pQtde: Integer);
    procedure AtualizaInformacaoProduto(pDescricao, pFoto: string; pQtde, pValor: Currency);
    procedure HabilitaDesabilitaBotoes();
  public
    { Public declarations }
    var
      vOrcamento, vProdutoTouch, vSequencial: Integer;
  end;

var
  frmManBalcaoQtdeTouch: TfrmManBalcaoQtdeTouch;
  vQtde, vTotal: Currency;

implementation

uses
  UDMOrcamento, UClassGlobal, UClassOrcamento, UDMBase, UFrmManComplementoTouch, UFrmManBalcaoTouch, UfrmOrcamentoAjustaPrecoVendaItem;

{$R *.dfm}

procedure TfrmManBalcaoQtdeTouch.AbrirFormularioComplementoTouch;
begin
  try
    ParametroAbertura.pInteger01 := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
    ParametroAbertura.pInteger02 := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger;
    frmManComplementoTouch := TfrmManComplementoTouch.Create(Self, 'A', ParametroAbertura);
    frmManComplementoTouch.ShowModal;
  finally
    frmManComplementoTouch.Release;
  end;
end;

procedure TfrmManBalcaoQtdeTouch.AjustarControleTela;
var
  vArqImagem: String;
begin
  inherited;
  vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString +
                '\' +
                DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMPRD_FOTO.AsString;

  if FileExists(vArqImagem) then
    imgFoto.Picture.LoadFromFile(vArqImagem)
  else
    imgFoto.Picture.LoadFromFile(vSemFoto);

  vQtde := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency;

  lblDescricao.Caption := Copy(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMPRD_DESCRICAO.AsString, 1, 20) +
                          sLineBreak +
                          'Qtde: ' + FormatCurr('###0.###', DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency) +
                          sLineBreak +
                          'R$ ' + FormatCurr('###0.00', DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency);

  mmoObservacao.Text := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_OBS_ITEM.AsString;
end;

procedure TfrmManBalcaoQtdeTouch.AlterarQtdePedido(pQtde: Integer);
var
  Query: TFDQuery;
begin
  //Busco o código do produto
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                          ');
    Query.SQL.Add('     tb_orcamento_item.orci_orcamento,                           ');
    Query.SQL.Add('     tb_orcamento_item.orci_sequencial,                          ');
    Query.SQL.Add('     tb_orcamento_item.orci_produto,                             ');
    Query.SQL.Add('     tb_orcamento_item.orci_quantidade,                          ');
    Query.SQL.Add('     tb_orcamento_item.orci_valor_unitario,                      ');
    Query.SQL.Add('     tb_orcamento_item.orci_sub_total,                           ');
    Query.SQL.Add('     tb_orcamento_item.orci_valor_total,                         ');
    Query.SQL.Add('     tb_orcamento_item.orci_valor_desconto,                      ');
    Query.SQL.Add('     tb_orcamento_item.orci_valor_acrescimo,                     ');
    Query.SQL.Add('     tb_produto.prd_descricao,                                   ');
    Query.SQL.Add('     tb_produto.prd_foto                                         ');
    Query.SQL.Add(' from tb_orcamento_item                                          ');
    Query.SQL.Add('    left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id) ');
    Query.SQL.Add(' where                                                           ');
    Query.SQL.Add('    (                                                            ');
    Query.SQL.Add('       (tb_orcamento_item.orci_empresa = :orci_empresa)          ');
    Query.SQL.Add('    and                                                          ');
    Query.SQL.Add('       (tb_orcamento_item.orci_orcamento = :orci_orcamento)      ');
    Query.SQL.Add('    and                                                          ');
    Query.SQL.Add('       (tb_orcamento_item.orci_sequencial = :orci_sequencial)    ');
    Query.SQL.Add('    )                                                            ');
    Query.ParamByName('orci_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('orci_orcamento').AsInteger  := vOrcamento;
    Query.ParamByName('orci_sequencial').AsInteger := vSequencial;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vQtde := Query.FieldByName('orci_quantidade').AsCurrency + pQtde;
      vTotal := ((vQtde * Query.FieldByName('orci_valor_unitario').AsCurrency) +
                (Query.FieldByName('orci_valor_acrescimo').AsCurrency -
                Query.FieldByName('orci_valor_desconto').AsCurrency));
      //Atualiza qtde
      UClassOrcamento.AlteraQtdeProdutoOrcamentoItemTouch(Query.FieldByName('orci_orcamento').AsInteger,
                                                          Query.FieldByName('orci_sequencial').AsInteger,
                                                          vQtde,
                                                          vTotal);
      //Atualiza informação na tela
      AtualizaInformacaoProduto(Query.FieldByName('prd_descricao').AsString,
                                Query.FieldByName('prd_foto').AsString,
                                vQtde,
                                vTotal);
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
    UClassOrcamento.CalcularOrcamento;
  end;
end;

procedure TfrmManBalcaoQtdeTouch.AtualizaInformacaoProduto(pDescricao, pFoto: string;
  pQtde, pValor: Currency);
var
  vArqImagem: String;
begin
  inherited;
  vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString + '\' + pFoto;

  try
    imgFoto.Picture.LoadFromFile(vArqImagem);
  except

  end;

  lblDescricao.Caption := Copy(pDescricao, 1, 20) +
                          sLineBreak +
                          'Qtde: ' + FormatCurr('###0.###', pQtde) +
                          sLineBreak +
                          'R$ ' + FormatCurr('###0.00', pValor);
end;

procedure TfrmManBalcaoQtdeTouch.btnDiminui5Click(Sender: TObject);
begin
  inherited;
  AlterarQtdePedido(-5);
  HabilitaDesabilitaBotoes;
end;

procedure TfrmManBalcaoQtdeTouch.btnExcluirClick(Sender: TObject);
begin
  inherited;
  UClassOrcamento.ExcluirItemTouch(vOrcamento,
                                   vProdutoTouch,
                                   vSequencial);

  btnCancelarClick(Sender);
end;

procedure TfrmManBalcaoQtdeTouch.btnDiminui3Click(Sender: TObject);
begin
  inherited;
  AlterarQtdePedido(-3);
  HabilitaDesabilitaBotoes;
end;

procedure TfrmManBalcaoQtdeTouch.btnDiminui1Click(Sender: TObject);
begin
  inherited;
  AlterarQtdePedido(-1);
  HabilitaDesabilitaBotoes;
end;

procedure TfrmManBalcaoQtdeTouch.btnAumenta1Click(Sender: TObject);
begin
  inherited;
  AlterarQtdePedido(1);
  HabilitaDesabilitaBotoes;
end;

procedure TfrmManBalcaoQtdeTouch.btnAumenta3Click(Sender: TObject);
begin
  inherited;
  AlterarQtdePedido(3);
  HabilitaDesabilitaBotoes;
end;

procedure TfrmManBalcaoQtdeTouch.btnAumenta5Click(Sender: TObject);
begin
  inherited;
  AlterarQtdePedido(5);
  HabilitaDesabilitaBotoes;
end;

procedure TfrmManBalcaoQtdeTouch.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TfrmManBalcaoQtdeTouch.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (Trim(mmoObservacao.Text) <> EmptyStr) then
  begin
    UClassOrcamento.AlterarObservacaoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                          DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger,
                                          mmoObservacao.Text);
  end;
  ModalResult := mrOk;
  //Self.Close;
end;

procedure TfrmManBalcaoQtdeTouch.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  //Tecla [CTRL+P] - Alteração de Preço de Venda do Item.
  if ((Shift = [ssCtrl]) and (Key = Ord('P'))) and ((Acao = 'I') or (Acao = 'A')) then
  begin
    if not(DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger > 0) then
    begin
      Application.CreateForm(TFrmManOrcamentoAjustaPrecoVendaItem, FrmManOrcamentoAjustaPrecoVendaItem);
      if (FrmManOrcamentoAjustaPrecoVendaItem.ShowModal = mrOk) then
      begin
        // Aplicar o novo preço de venda.
        UClassOrcamento.AlteraValorProdutoOrcamentoItem(FrmManOrcamentoAjustaPrecoVendaItem.vValor);
        // Atualizar
        DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
      end;
    end;
  end
end;

procedure TfrmManBalcaoQtdeTouch.FormShow(Sender: TObject);
begin
  inherited;
  AjustarControleTela;
  HabilitaDesabilitaBotoes;
end;

procedure TfrmManBalcaoQtdeTouch.HabilitaDesabilitaBotoes;
begin
  if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMPRD_TIPO_PRODUTO.AsString <> 'B') then
  begin
    btnDiminui5.Enabled := (vQtde >= 5);
    btnDiminui3.Enabled := (vQtde >= 3);
    btnDiminui1.Enabled := (vQtde > 1);
  end
  else
  begin
    if ((DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMPRD_TIPO_PRODUTO.AsString = 'B') and
       (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_UNIDADE.AsString <> 'KG'))
    then
    begin
      btnDiminui5.Enabled := (vQtde >= 5);
      btnDiminui3.Enabled := (vQtde >= 3);
      btnDiminui1.Enabled := (vQtde > 1);
    end
    else
    begin
      btnDiminui5.Enabled := False;
      btnDiminui3.Enabled := False;
      btnDiminui1.Enabled := False;
      btnAumenta1.Enabled := False;
      btnAumenta3.Enabled := False;
      btnAumenta5.Enabled := False;
    end;
  end;
end;

procedure TfrmManBalcaoQtdeTouch.imgFotoClick(Sender: TObject);
begin
  inherited;
  //Abro a query
  UClassOrcamento.AbrirQueryListaProdutoComplementoTouch(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger);
  //Abrir manutenção de complementos
  if (DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_SEM.RecordCount > 0) then
    AbrirFormularioComplementoTouch;
  //Atualiza Complementos
  UClassOrcamento.AbrirQueryListaProdutoComplementoVendidoTouch(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                                                DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger,
                                                                DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger);
  // Imprimir Complemento do Cupom na Tela
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.Refresh;
  // Calcular valor orçamento
  UClassOrcamento.CalcularOrcamento;
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
  //Coloco o foco no item no painel
  if frmManBalcaoTouch.vItemSelecionado > 0 then
    frmManBalcaoTouch.dbctrlgrdProdVendidos.PanelIndex := frmManBalcaoTouch.vItemSelecionado;
end;

end.

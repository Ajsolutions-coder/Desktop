unit UfrmManBalcaoQtde;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.ExtCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls,
  Vcl.Buttons, FireDAC.Comp.Client;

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
    procedure FormShow(Sender: TObject);
    procedure btnDiminui5Click(Sender: TObject);
    procedure btnDiminui3Click(Sender: TObject);
    procedure btnDiminui1Click(Sender: TObject);
    procedure btnAumenta1Click(Sender: TObject);
    procedure btnAumenta3Click(Sender: TObject);
    procedure btnAumenta5Click(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure imgFotoClick(Sender: TObject);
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
      vOrcamento, vSequencial: Integer;
  end;

var
  frmManBalcaoQtdeTouch: TfrmManBalcaoQtdeTouch;
  vQtde, vTotal: Currency;

implementation

uses
  UDMOrcamento, UClassGlobal, UClassOrcamento, UDMBase, UFrmManComplementoTouch, UFrmManBalcaoTouch;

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
  vArqImagem := TGlobal.GetInstance.EmpcCaminhoFotosProd +
                '\' +
                DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMPRD_FOTO.AsString;

  imgFoto.Picture.LoadFromFile(vArqImagem);

  vQtde := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency;

  lblDescricao.Caption := Copy(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMPRD_DESCRICAO.AsString, 1, 20) +
                          sLineBreak +
                          'Qtde: ' + FormatCurr('###0.###', DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency) +
                          sLineBreak +
                          'R$ ' + FormatCurr('###0.00', DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency);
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
  vArqImagem := TGlobal.GetInstance.EmpcCaminhoFotosProd + '\' + pFoto;
  imgFoto.Picture.LoadFromFile(vArqImagem);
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

procedure TfrmManBalcaoQtdeTouch.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManBalcaoQtdeTouch.FormShow(Sender: TObject);
begin
  inherited;
  AjustarControleTela;
  HabilitaDesabilitaBotoes;
end;

procedure TfrmManBalcaoQtdeTouch.HabilitaDesabilitaBotoes;
begin
  btnDiminui5.Enabled := (vQtde >= 5);
  btnDiminui3.Enabled := (vQtde >= 3);
  btnDiminui1.Enabled := (vQtde > 1);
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
                                                                DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger);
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

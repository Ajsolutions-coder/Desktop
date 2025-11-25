unit UManEtiqCostureiro;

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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  JvExStdCtrls, JvCombobox, cxGroupBox, cxRadioGroup, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxCheckBox, cxImageComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, Vcl.Consts;

type
  TFrmManEtiqCostureiro = class(TFrmManPadrao)
    pgc1: TPageControl;
    ts1: TTabSheet;
    pnl1: TPanel;
    tsConfGondola: TTabSheet;
    pnl2: TPanel;
    grpGondola: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    cbbModelo: TComboBox;
    cbbPorta: TComboBox;
    chkMemoria: TCheckBox;
    cbbDPI: TComboBox;
    edtTemperatura: TEdit;
    btnEtqSimples: TBitBtn;
    grpGondolaMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1RECP_SELECIONADO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdbclmnCadastroDBTableView1ETQTI_ETIQUETA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ETQTI_BARRAS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ETQTI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ETIQ_PONTOS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ETIQ_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1COST_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    btnReimprimir: TBitBtn;
    grpGondolaImportacaoChipIIEstoque: TGroupBox;
    cxrdgrpOpcoesImpressao: TcxRadioGroup;
    grpGondolaImportacaoChipII1: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    Label3: TLabel;
    edtAvanco: TEdit;
    cbbTipoEtq: TJvComboBox;
    edtEtiquetasBranco: TEdit;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    grpGondola1: TGroupBox;
    Label11: TLabel;
    edtCostureiro01: TEdit;
    Label12: TLabel;
    Label13: TLabel;
    edtCostureiro02: TEdit;
    edtFechamento: TEdit;
    procedure btnEtqSimplesClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cxrdgrpOpcoesImpressaoClick(Sender: TObject);
    procedure cxrdgrpOpcoesImpressaoExit(Sender: TObject);
    procedure cxrdgrpOpcoesImpressaoPropertiesChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnReimprimirClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
  private
    { Private declarations }
    procedure GravarConfGondola();
    procedure LerConfGondola();
    procedure AjustarControlesTela();
    procedure PreencherTipoGondola();
  public
    { Public declarations }
  end;

var
  FrmManEtiqCostureiro: TFrmManEtiqCostureiro;

implementation

{$R *.dfm}

uses UDMEtiqueta, UClassGlobal, UClassEtiqueta, UClassEtiquetaItens,
  UDMEtiquetaItens;

procedure TFrmManEtiqCostureiro.AjustarControlesTela;
var
  vIndice : Boolean;
  vImpressora : string;
begin
  if (cxrdgrpOpcoesImpressao.ItemIndex <> 3) then
  begin
    vIndice := True;
    vImpressora := 'G';
  end
  else
  begin
    vIndice := False;
    vImpressora := 'Z';
  end;

//  edtCopias.Enabled  := vIndice;
  edtAvanco.Enabled  := vIndice;

  if (vImpressora = 'Z') then
  begin
    btnEtqSimples.Enabled := True;
    cbbTipoEtq.Enabled  := True;
  end
  else
  begin
    btnEtqSimples.Enabled := vIndice;
    cbbTipoEtq.Enabled  := vIndice;
  end;

  grpGondola.Enabled := vIndice;
end;

procedure TFrmManEtiqCostureiro.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManEtiqCostureiro.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Gravar informções de Gondola
    GravarConfGondola();
    DMEtiqueta.fdqryLISTA_ETIQUETA.Refresh;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEtiqCostureiro.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassEtiquetaItens.AlterarSelecaoEtiquetas('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEtiqCostureiro.btnEtqSimplesClick(Sender: TObject);
var
  vEtiqueta   : string;
  vImpressora : string;
begin
  inherited;
  vEtiqueta := EmptyStr;

  if (cxrdgrpOpcoesImpressao.ItemIndex = 0) then
     begin
        vImpressora := 'Zebra';
     end
  else
     begin
        vImpressora := 'Argox';
     end;

  try
      GravarConfGondola();
      case (cbbTipoEtq.ItemIndex) of
        0: UClassEtiqueta.ImprimirGondolaSimples(UClassEtiqueta.RetornarConfGondola(), vImpressora);
      end;

      UClassEtiqueta.FecharQueryLista();
      UClassEtiqueta.AbrirQueryLista();
      MessageDlg('Etiquetas impressas com Sucesso!',  mtInformation, [mbOK], 0);
      podeFechar := True;
      Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEtiqCostureiro.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassEtiquetaItens.AlterarSelecaoEtiquetas('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEtiqCostureiro.btnReimprimirClick(Sender: TObject);
  var
  idEtiqueta  : Integer;
  registro    : Integer;
  vImpressora : string;
begin
  inherited;

  if (cxrdgrpOpcoesImpressao.ItemIndex = 0) then
     begin
        vImpressora := 'Zebra';
     end
  else
     begin
        vImpressora := 'Argox';
     end;

  if (DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.State in [dsEdit]) then
    DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Post;
  try
 //   registro := DMEtiquetaItens.fdqryLISTA_RECEPCAO_PEDIDO.GetBookmark;
    DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.DisableControls;
    try
      DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.First;
      while not(DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Eof) do
      begin
        if (DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENSETQTI_SELECIONADO.AsString <> 'S') then
        begin
          DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Next;
          continue;
        end;

        //vHint := TGlobal.GetInstance.MensagemAviso('IMPRIMINDO ETIQUETA Nº ' + DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENSETQTI_ETIQUETA.AsString, 0);
        try
          UClassEtiqueta.ReimprimirEitquetas(UClassEtiqueta.RetornarConfGondola(), vImpressora);
        finally
          //FreeAndNil(vHint);
        end;
        DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Next;
      end;

    finally
      DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Refresh;
      DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.EnableControls;
    end;
      MessageDlg('Etiquetas impressas com Sucesso!',  mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEtiqCostureiro.cxrdgrpOpcoesImpressaoClick(Sender: TObject);
begin
  inherited;
  PreencherTipoGondola;
end;

procedure TFrmManEtiqCostureiro.cxrdgrpOpcoesImpressaoExit(Sender: TObject);
begin
  inherited;
  PreencherTipoGondola;
end;

procedure TFrmManEtiqCostureiro.cxrdgrpOpcoesImpressaoPropertiesChange(
  Sender: TObject);
begin
  inherited;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  AjustarControlesTela;
end;

procedure TFrmManEtiqCostureiro.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassEtiquetaItens.FecharItensImpressao;
end;

procedure TFrmManEtiqCostureiro.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_F7) and (btnEtqSimples.Enabled) then
    btnEtqSimples.Click;
end;

procedure TFrmManEtiqCostureiro.FormShow(Sender: TObject);
begin
  inherited;
  pgcManutencao.Pages[0].Caption := '';
  pgc1.Pages[0].Caption          := 'Etiquetas';
  pgc1.Pages[1].Caption          := 'Configuração';

  pgcManutencao.ActivePage := tsDadosPrincipais;
  AjustarControlesTela;
  // Ler Configurações
  LerConfGondola;

  if (ParametroAbertura.pString01 = 'S') then
    btnEtqSimples.Enabled := False;

  UClassEtiquetaItens.AbrirItensImpressao(ParametroAbertura.pInteger01);
end;

procedure TFrmManEtiqCostureiro.GravarConfGondola;
var
  vGondola: TGondolaConf;
begin
  vGondola.Modelo        := cbbModelo.ItemIndex;
  vGondola.Porta         := cbbPorta.Text;
  vGondola.LimparMemoria := chkMemoria.Checked;
  vGondola.DPI           := cbbDPI.ItemIndex;
  vGondola.Temperatura   := StrToIntDef(edtTemperatura.Text, 0);
  vGondola.Avanco        := StrToIntDef(edtAvanco.Text, 0);
  vGondola.TipoImpressao := cxrdgrpOpcoesImpressao.ItemIndex;
  vGondola.TipoEtiqueta  := cbbTipoEtq.ItemIndex;
  //vGondola.Copias      := StrToIntDef(edtCopias.Text, 0);

  vGondola.Costureiro01  := StrToInt(edtCostureiro01.Text);
  vGondola.Costureiro02  := StrToInt(edtCostureiro02.Text);
  vGondola.Fechamento    := StrToInt(edtFechamento.Text);

  UClassEtiqueta.ConfigurarGondola(vGondola);
end;

procedure TFrmManEtiqCostureiro.LerConfGondola;
var
  vGondola: TGondolaConf;
begin
  vGondola                         := UClassEtiqueta.RetornarConfGondola();
  cbbModelo.ItemIndex              := vGondola.Modelo;
  cbbPorta.Text                    := vGondola.Porta;
  chkMemoria.Checked               := vGondola.LimparMemoria;
  cbbDPI.ItemIndex                 := vGondola.DPI;
  edtTemperatura.Text              := IntToStr(vGondola.Temperatura);
  edtAvanco.Text                   := IntToStr(vGondola.Avanco);
  cxrdgrpOpcoesImpressao.ItemIndex := vGondola.TipoImpressao;
  PreencherTipoGondola;
  cbbTipoEtq.ItemIndex             := vGondola.TipoEtiqueta;

  edtCostureiro01.Text             := IntToStr(vGondola.Costureiro01);
  edtCostureiro02.Text             := IntToStr(vGondola.Costureiro02);
  edtFechamento.Text               := IntToStr(vGondola.Fechamento);

end;

procedure TFrmManEtiqCostureiro.PreencherTipoGondola;
begin
  cbbTipoEtq.Items.Clear;
    if (cxrdgrpOpcoesImpressao.ItemIndex = 0) then
    begin
      cbbTipoEtq.Items.Add('SIMPLES');
      cbbTipoEtq.Items.Add('SIMPLES 76X30');
      cbbTipoEtq.Items.Add('SIMPLES 90X50');
      cbbTipoEtq.Items.Add('SIMPLES 105X29 PROMOÇÃO QTDE');
      cbbTipoEtq.Items.Add('3 COLUNAS');
      cbbTipoEtq.Items.Add('BALANÇA');
    end
    else
    if (cxrdgrpOpcoesImpressao.ItemIndex = 1) then
    begin
      cbbTipoEtq.Items.Add('NORMAL');
      cbbTipoEtq.Items.Add('27x15 - 7 COLUNAS');
      cbbTipoEtq.Items.Add('67x25 - 3 COLUNAS COM LOGO');
      cbbTipoEtq.Items.Add('80x12 - 2 COLUNAS ETIQUETA COM PREÇO');
      cbbTipoEtq.Items.Add('80x12 - 2 COLUNAS ETIQUETA COM REFERÊNCIA');
    end
    else
    if (cxrdgrpOpcoesImpressao.ItemIndex = 2) then
    begin
      cbbTipoEtq.Items.Add('SIMPLES 76X30');
      cbbTipoEtq.Items.Add('SIMPLES 90X50');
      cbbTipoEtq.Items.Add('3 COLUNAS');
      cbbTipoEtq.Items.Add('3 COL C/PREÇO');
    end;
  cbbTipoEtq.Update;
  cbbTipoEtq.ItemIndex := 0;
  cbbTipoEtq.Refresh;
end;

end.

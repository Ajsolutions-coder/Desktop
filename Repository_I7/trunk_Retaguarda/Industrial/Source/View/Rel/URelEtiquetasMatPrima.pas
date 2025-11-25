unit URelEtiquetasMatPrima;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, System.IniFiles,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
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
  JvExStdCtrls, JvCombobox, cxGroupBox, cxRadioGroup, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxGridCustomView, cxGrid, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TFrmRelEtiquetaMatPrima = class(TFrmRelPadrao)
    gpbGondolaImportacaoChipIIEstoque: TGroupBox;
    cxrdgrpOpcoesImpressao: TcxRadioGroup;
    gpbGondolaImportacaoChipII1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    edtAvanco: TEdit;
    cbbTipoEtq: TJvComboBox;
    edtEtiquetasBranco: TEdit;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    cbbModelo: TComboBox;
    cbbPorta: TComboBox;
    chkMemoria: TCheckBox;
    cbbDPI: TComboBox;
    edtTemperatura: TEdit;
    grpGondolaMarcar: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdbclmnCadastroDBTableView1RCOI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RCOI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RCOI_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RCOI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RCOI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RCOI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RCOI_UNIDADE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1RCOI_LOTE: TcxGridDBColumn;
    btnReimprimir: TBitBtn;
    btnEtqSimples: TBitBtn;
    cxgrdbclmnCadastroDBTableView1RCOI_SELECIONADO: TcxGridDBColumn;

    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnReimprimirClick(Sender: TObject);
    procedure btnEtqSimplesClick(Sender: TObject);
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
    podeFechar: Boolean;
  end;

var
  FrmRelEtiquetaMatPrima: TFrmRelEtiquetaMatPrima;

implementation

{$R *.dfm}

uses UDMRecepcaoCompra, UClassGlobal, UClassRecepcaoCompra,
  UClassRecepcaoCompraItens, UDMEtiquetaRecepcaoCompraItens, UManPadrao;

procedure TFrmRelEtiquetaMatPrima.AjustarControlesTela;
begin

end;

procedure TFrmRelEtiquetaMatPrima.LerConfGondola;
var
  vGondola: TGondolaConf;
begin
  vGondola                         := UClassRecepcaoCompra.RetornarConfGondola();
  cbbModelo.ItemIndex              := vGondola.Modelo;
  cbbPorta.Text                    := vGondola.Porta;
  chkMemoria.Checked               := vGondola.LimparMemoria;
  cbbDPI.ItemIndex                 := vGondola.DPI;
  edtTemperatura.Text              := IntToStr(vGondola.Temperatura);
  edtAvanco.Text                   := IntToStr(vGondola.Avanco);
  cxrdgrpOpcoesImpressao.ItemIndex := vGondola.TipoImpressao;
  PreencherTipoGondola;
  cbbTipoEtq.ItemIndex             := vGondola.TipoEtiqueta;

end;

procedure TFrmRelEtiquetaMatPrima.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmRelEtiquetaMatPrima.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Gravar informções de Gondola
    GravarConfGondola();
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA.Refresh;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelEtiquetaMatPrima.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    //UClassRecepcaoCompraItens.AlterarSelecaoEtiquetas('N');

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelEtiquetaMatPrima.btnEtqSimplesClick(Sender: TObject);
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
        0: UClassRecepcaoCompra.ImprimirGondolaSimples(UClassRecepcaoCompra.RetornarConfGondola(), vImpressora);
      end;

      UClassRecepcaoCompra.FecharQueryLista();
      UClassRecepcaoCompra.AbrirQueryLista();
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

function RetornarConfGondola(): TGondolaConf;
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
  vGondola: TGondolaConf;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    vGondola.Modelo        := ArquivoINI.ReadInteger('GONDOLA_MAT_PRIMA', 'Modelo', 0);
    vGondola.Porta         := ArquivoINI.ReadString('GONDOLA_MAT_PRIMA', 'Porta', '');
    vGondola.LimparMemoria := ArquivoINI.ReadBool('GONDOLA_MAT_PRIMA', 'Limpa Memoria', False);
    vGondola.DPI           := ArquivoINI.ReadInteger('GONDOLA_MAT_PRIMA', 'DPI', 0);
    vGondola.Temperatura   := ArquivoINI.ReadInteger('GONDOLA_MAT_PRIMA', 'Temperatura', 0);
    vGondola.Avanco        := ArquivoINI.ReadInteger('GONDOLA_MAT_PRIMA', 'Avanco', 0);
    vGondola.TipoImpressao := ArquivoINI.ReadInteger('GONDOLA_MAT_PRIMA', 'TipoImpressao', 0);
    vGondola.TipoEtiqueta  := ArquivoINI.ReadInteger('GONDOLA_MAT_PRIMA', 'TipoEtiqueta', 0);
    //vGondola.Copias      := ArquivoINI.ReadInteger('GONDOLA', 'Copias', 0);

    Result := vGondola;
  finally
    ArquivoINI.Free;
  end;
end;


procedure ConfigurarGondola(pGondola: TGondolaConf);
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    try
      ArquivoINI.WriteString('GONDOLA_MAT_PRIMA', 'Modelo', IntToStr(pGondola.Modelo));
      ArquivoINI.WriteString('GONDOLA_MAT_PRIMA', 'Porta', pGondola.Porta);
      ArquivoINI.WriteString('GONDOLA_MAT_PRIMA', 'Limpa Memoria', BoolToStr(pGondola.LimparMemoria));
      ArquivoINI.WriteString('GONDOLA_MAT_PRIMA', 'DPI', IntToStr(pGondola.DPI));
      ArquivoINI.WriteString('GONDOLA_MAT_PRIMA', 'Temperatura', IntToStr(pGondola.Temperatura));
      ArquivoINI.WriteString('GONDOLA_MAT_PRIMA', 'Avanco', IntToStr(pGondola.Avanco));
      ArquivoINI.WriteInteger('GONDOLA_MAT_PRIMA', 'TipoImpressao', pGondola.TipoImpressao);
      ArquivoINI.WriteInteger('GONDOLA_MAT_PRIMA', 'TipoEtiqueta', pGondola.TipoEtiqueta);
      //ArquivoINI.WriteString('GONDOLA', 'Copias', IntToStr(pGondola.Copias));

    finally
      ArquivoINI.Free;
    end;
  except
    on E:Exception do
    begin
   	  raise Exception.Create('Erro ao confgurar Gôndola: ' + e.Message);
    end;
  end;
end;

procedure TFrmRelEtiquetaMatPrima.GravarConfGondola;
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

  UClassRecepcaoCompra.ConfigurarGondola(vGondola);
end;

procedure TFrmRelEtiquetaMatPrima.PreencherTipoGondola;
begin

end;

procedure TFrmRelEtiquetaMatPrima.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    //UClassRecepcaoCompraItens.AlterarSelecaoEtiquetas('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelEtiquetaMatPrima.btnReimprimirClick(Sender: TObject);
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

  if (DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.State in [dsEdit]) then
    DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.Post;
  try
 //   registro := DMEtiquetaItens.fdqryLISTA_RECEPCAO_PEDIDO.GetBookmark;
    DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.DisableControls;
    try
      DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.First;
      while not(DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.Eof) do
      begin
        if (DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSRCOI_SELECIONADO.AsString <> 'S') then
        begin
          DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.Next;
          continue;
        end;

        //vHint := TGlobal.GetInstance.MensagemAviso('IMPRIMINDO ETIQUETA Nº ' + DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENSETQTI_ETIQUETA.AsString, 0);
        try
          UClassRecepcaoCompra.ReimprimirEitquetas(UClassRecepcaoCompra.RetornarConfGondola(), vImpressora);
        finally
          //FreeAndNil(vHint);
        end;
        DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.Next;
      end;

    finally
      DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.Refresh;
      DMEtiquetasRecepcaoCompraItens.fdqryLISTA_ETIQUETAS_RECEPCAO_COMPRA_ITENS.EnableControls;
    end;
      MessageDlg('Etiquetas impressas com Sucesso!',  mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelEtiquetaMatPrima.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_F7) and (btnEtqSimples.Enabled) then
    btnEtqSimples.Click;
end;

procedure TFrmRelEtiquetaMatPrima.FormShow(Sender: TObject);
begin
  inherited;
  pgcManutencao.Pages[0].Caption := '';
  pgcManutencao.Pages[0].Caption := 'Etiquetas';
  pgcManutencao.Pages[1].Caption := 'Configuração';

  pgcManutencao.ActivePage := tsFiltros;
  AjustarControlesTela;
  // Ler Configurações
  LerConfGondola;

  //if (ParametroAbertura.pString01 = 'S') then
  //  btnEtqSimples.Enabled := False;

  UClassRecepcaoCompraItens.AbrirItensImpressao;  // (ParametroAbertura.pInteger01);

end;

end.

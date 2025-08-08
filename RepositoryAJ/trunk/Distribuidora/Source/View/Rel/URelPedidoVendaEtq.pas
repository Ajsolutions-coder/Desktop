unit URelPedidoVendaEtq;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, JvToolEdit, JvBaseEdits,
  JvDBControls, Vcl.Mask, JvExMask, cxTextEdit, cxDBEdit, ACBrETQ, dxSkinsCore,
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
  dxSkinXmas2008Blue, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, frxClass, frxDBSet, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ExtDlgs, cxGroupBox, System.IniFiles, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TFrmRelPedidoVendaEtq = class(TFrmRelPadrao)
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    dbedtCLI_RSOCIAL_NOME: TcxDBTextEdit;
    dbedtPEV_CLIENTE: TcxDBTextEdit;
    dbedtCID_NOME: TcxDBTextEdit;
    dbedtEST_SIGLA: TcxDBTextEdit;
    dbedtPEV_VENDEDOR: TcxDBTextEdit;
    dbedtPEV_DT_EMISSAO: TJvDBDateEdit;
    dbedtVDR_FANTASIA_APELIDO: TcxDBTextEdit;
    dbedtCLI_ENDERECO: TcxDBTextEdit;
    dbedtCLI_NUMERO: TcxDBTextEdit;
    dbedtCLI_BAIRRO: TcxDBTextEdit;
    dbedtPEV_VALOR_TOTAL: TJvDBCalcEdit;
    edtCodigo: TJvComboEdit;
    edtQtdeEtq: TJvCalcEdit;
    Label1: TLabel;
    Label2: TLabel;
    dbedtPEV_CARGA: TcxDBTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    dbedtCARG_TRANSPORTADOR: TcxDBTextEdit;
    dbedtTRANSP_RSOCIAL_NOME: TcxDBTextEdit;
    Label6: TLabel;
    dbedtNOP_DESCRICAO: TcxDBTextEdit;
    Label7: TLabel;
    edtColaborador: TJvComboEdit;
    Label8: TLabel;
    edtNomeColaborador: TcxTextEdit;
    Label5: TLabel;
    Label9: TLabel;
    edtAjudante: TJvComboEdit;
    edtNomeAjudante: TcxTextEdit;
    btnEtqFragil: TBitBtn;
    btnEtqSeta: TBitBtn;
    frxEtiqueta: TfrxReport;
    dlgOpenPicPicture: TOpenPictureDialog;
    grpImpressao: TGroupBox;
    lbl1: TLabel;
    btnArquivo: TBitBtn;
    edtCaminho: TcxTextEdit;
    procedure edtCodigoExit(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoButtonClick(Sender: TObject);
    procedure edtColaboradorButtonClick(Sender: TObject);
    procedure edtColaboradorExit(Sender: TObject);
    procedure edtCodigoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtColaboradorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtAjudanteButtonClick(Sender: TObject);
    procedure edtAjudanteExit(Sender: TObject);
    procedure edtAjudanteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnEtqFragilClick(Sender: TObject);
    procedure btnEtqSetaClick(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
  private
    { Private declarations }
    procedure ImprimirEtq();
    procedure ImprimirEtqFast();
    procedure CarregarDadosColaborador();
    procedure CarregarDadosAjudante();

    procedure PreparaEtiqueta();

    procedure SalvarConfiguracao();
    procedure CarregarConfiguracao();


  public
    { Public declarations }
  end;

var
  FrmRelPedidoVendaEtq: TFrmRelPedidoVendaEtq;
  i : Integer;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UClassPedidoVenda, UClassGlobal, UntPesquisar,
  UClassColaborador, UDMColaborador;

procedure TFrmRelPedidoVendaEtq.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    edtCaminho.Text := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TFrmRelPedidoVendaEtq.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (edtCodigo.Text = EmptyStr) then
    begin
      edtCodigo.SetFocus;
      raise Exception.Create('Pedido não informado - VERIFIQUE');
    end;
    if not(edtQtdeEtq.AsInteger > 0) then
    begin
      edtQtdeEtq.SetFocus;
      raise Exception.Create('Quantidade não informada - VERIFIQUE');
    end;

    SalvarConfiguracao;

    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_MODELO_ETIQUETA.AsString = 'R' ) then
      ImprimirEtq()
    else
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_MODELO_ETIQUETA.AsString = 'F' ) then
    begin
      PreparaEtiqueta;
      ImprimirEtqFast;
    end;

    UClassPedidoVenda.FecharQueryEtqPedido;

    edtQtdeEtq.Value := 0;
    edtCodigo.Clear;
    edtCodigo.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVendaEtq.btnEtqFragilClick(Sender: TObject);
var
  QtdeEtq: Integer;
begin
  try
    if (edtQtdeEtq.Value = 0) then
    begin
      edtQtdeEtq.SetFocus;
      raise Exception.Create('QUANTIDADE ETQ não pode ser vazio.');
    end;

    QtdeEtq := 1;
    while (QtdeEtq <= edtQtdeEtq.AsInteger) do
    begin
      // Etiqueta Frágil
      DMPedidoVenda.frxrptFRAGIL.PrintOptions.ShowDialog := False;
      DMPedidoVenda.frxrptFRAGIL.PrepareReport;
      DMPedidoVenda.frxrptFRAGIL.Print;
      //DMPedidoVenda.frxrptFRAGIL.ShowReport();
      QtdeEtq := QtdeEtq + 1;
    end;
  finally
//    RDprint.Fechar;
  end;
end;

procedure TFrmRelPedidoVendaEtq.btnEtqSetaClick(Sender: TObject);
var
  QtdeEtq: Integer;
begin
  try
    if (edtQtdeEtq.Value = 0) then
    begin
      edtQtdeEtq.SetFocus;
      raise Exception.Create('QUANTIDADE ETQ não pode ser vazio.');
    end;

    QtdeEtq := 1;
    while (QtdeEtq <= edtQtdeEtq.AsInteger) do
    begin
      // Etiqueta Seta
      DMPedidoVenda.frxrptSETA.PrintOptions.ShowDialog := False;
      DMPedidoVenda.frxrptSETA.PrepareReport;
      DMPedidoVenda.frxrptSETA.Print;
//      DMPedidoVenda.frxrptSETA.ShowReport();
      QtdeEtq := QtdeEtq + 1;
    end;
  finally
//    RDprint.Fechar;
  end;
end;

procedure TFrmRelPedidoVendaEtq.CarregarConfiguracao;
var
  ini: TIniFile;
  vArquivo: String;
begin
  vArquivo := ExtractFilePath(Application.ExeName) + 'ConfEtiquetaPedido.ini';
  ini := TIniFile.Create(vArquivo);
  try
      edtCaminho.Text := Ini.ReadString('CONF', 'IMPRESSAO', edtCaminho.Text);
  finally
    ini.Free;
  end;
end;

procedure TFrmRelPedidoVendaEtq.CarregarDadosAjudante;
var
  vColaborador : TColaborador;
begin
  if (edtAjudante.Text = EmptyStr) then
    Exit;
  vColaborador := UClassColaborador.RetornarDadosColaborador(StrToInt(edtAjudante.Text));
  edtNomeAjudante.Text := vColaborador.ColNome;
  if (vColaborador.ColId = 0) then
  begin
    edtNomeAjudante.Clear;
    edtAjudante.SetFocus;
    raise Exception.Create('Colaborador informado não existe.');
  end;
end;

procedure TFrmRelPedidoVendaEtq.CarregarDadosColaborador;
var
  vColaborador : TColaborador;
begin
  if (edtColaborador.Text = EmptyStr) then
    Exit;
  vColaborador := UClassColaborador.RetornarDadosColaborador(StrToInt(edtColaborador.Text));
  edtNomeColaborador.Text := vColaborador.ColNome;
  if (vColaborador.ColId = 0) then
  begin
    edtNomeColaborador.Clear;
    edtColaborador.SetFocus;
    raise Exception.Create('Colaborador informado não existe.');
  end;
end;

procedure TFrmRelPedidoVendaEtq.edtAjudanteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassColaborador.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Colaborador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtAjudante.Text := DMColaborador.fdqryPESQUISA_COLABORADORCOL_ID.AsString;
        CarregarDadosAjudante;
      end;
      edtAjudante.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassColaborador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVendaEtq.edtAjudanteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosAjudante;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVendaEtq.edtAjudanteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtAjudante.text = EmptyStr) then
    edtAjudanteButtonClick(self);
end;

procedure TFrmRelPedidoVendaEtq.edtCodigoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassPedidoVenda.RetornarQueryPesquisaPedidoVenda, 1200, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Pedidos de Vendas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigo.Text := DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDAPEV_ID.AsString;
        //edtQtdeEtq.Text := DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDAPEV_VOLUME.AsString;
        edtCodigoExit(Sender);
      end
      else
        edtCodigo.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassPedidoVenda.FecharQueryPesquisaPedidoVenda
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVendaEtq.edtCodigoExit(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.FecharQueryEtqPedido;
    if (edtCodigo.Text = EmptyStr) then
      Exit;
    UClassPedidoVenda.AbrirQueryEtqPedido(StrToIntDef(edtCodigo.Text, 0));
    if not(DMPedidoVenda.fdqryETQ_PEDIDO_VENDA.RecordCount > 0) then
    begin
      edtCodigo.SetFocus;
      raise Exception.Create('Pedido não encontrado - VERIFIQUE');
    end;
    //edtQtdeEtq.Text := DMPedidoVenda.fdqryETQ_PEDIDO_VENDAPEV_VOLUME.AsString;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVendaEtq.edtCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodigo.text = EmptyStr) then
    edtCodigoButtonClick(self);
end;

procedure TFrmRelPedidoVendaEtq.edtColaboradorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassColaborador.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Colaborador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtColaborador.Text := DMColaborador.fdqryPESQUISA_COLABORADORCOL_ID.AsString;
        CarregarDadosColaborador;
      end;
      edtColaborador.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassColaborador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVendaEtq.edtColaboradorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosColaborador;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVendaEtq.edtColaboradorKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtColaborador.text = EmptyStr) then
    edtColaboradorButtonClick(self);
end;

procedure TFrmRelPedidoVendaEtq.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassPedidoVenda.FecharQueryConf;
end;

procedure TFrmRelPedidoVendaEtq.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_F5 then
    btnEtqFragilClick(Sender);

  if Key = VK_F6 then
    btnEtqSetaClick(Sender);
end;

procedure TFrmRelPedidoVendaEtq.FormShow(Sender: TObject);
begin
  inherited;
  edtQtdeEtq.Value := 0;
  edtCodigo.SetFocus;
  edtColaborador.Clear;
  edtNomeColaborador.Clear;
  edtAjudante.Clear;
  edtNomeAjudante.Clear;
  UClassPedidoVenda.AbrirQueryConf;
  CarregarConfiguracao;
  if (edtCaminho.Text = EmptyStr) then
  begin
    MessageDlg('Caminho da impressão não configurado', mtWarning, [mbOK], 0);
    pgcManutencao.ActivePage := tsConfRDPrint;
    edtCaminho.SetFocus;
  end;
end;

procedure TFrmRelPedidoVendaEtq.ImprimirEtq;
var
  QtdeEtq: Integer;
begin
//  RDprint.Abrir;
//  try
//    QtdeEtq := 1;
//    while (QtdeEtq < edtQtdeEtq.AsInteger) do
//    begin
//      RDprint.Novapagina;
//      QtdeEtq := QtdeEtq + 1;
//    end;
//  finally
//    RDprint.Fechar;
//  end;
end;

procedure TFrmRelPedidoVendaEtq.ImprimirEtqFast();
var
  QtdeEtq: Integer;
begin
  if FileExists(edtCaminho.Text) then
  begin
    with frxEtiqueta do
    begin
      // Abro o arquivo para impressão
      Clear;
      LoadFromFile(edtCaminho.Text);
      PrepareReport();
      ShowReport();
    end;
  end
  else
    MessageDlg('Caminho do arquivo não encontrado.', mtWarning, [mbOK], 0);
end;

procedure TFrmRelPedidoVendaEtq.PreparaEtiqueta;
var
  vQtdeEtiqueta, vContador, vPedidoVenda: Integer;
  vNomeCliente: string;
begin
  vQtdeEtiqueta := 0;
  vContador := 0;
  vNomeCliente := EmptyStr;

  DMPedidoVenda.fdmEtiquetas.Close;
  DMPedidoVenda.fdmEtiquetas.Open;
  DMPedidoVenda.fdmEtiquetas.EmptyDataSet;

  DMPedidoVenda.fdqryETQ_PEDIDO_VENDA.First;
  while not(DMPedidoVenda.fdqryETQ_PEDIDO_VENDA.Eof) do
  begin
    vQtdeEtiqueta := StrToInt(edtQtdeEtq.Text);   //  DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_QUANTIDADE_ETIQUETA_CX.AsInteger;
    for i := 1 to vQtdeEtiqueta do
    begin
      DMPedidoVenda.fdmEtiquetas.Insert;

          DMPedidoVenda.fdqryEtiquetasPedido.AsString   := TGlobal.GetInstance.PreencherEspacoEsquerda(DMPedidoVenda.fdqryETQ_PEDIDO_VENDAPEV_ID.AsString, '0', 6);
          DMPedidoVenda.fdqryEtiquetasVolume.AsString   := 'VOL: ' + TGlobal.GetInstance.PreencherEspacoEsquerda(IntToStr(i), '0', 2) + '/' + TGlobal.GetInstance.PreencherEspacoEsquerda(edtQtdeEtq.Text, '0', 2);
          DMPedidoVenda.fdqryEtiquetasNome.AsString     := DMPedidoVenda.fdqryETQ_PEDIDO_VENDACLI_RSOCIAL_NOME.AsString;  //  DMPedidoVenda.fdqryETQ_PEDIDO_VENDAVDR_RSOCIAL_NOME.AsString;
          DMPedidoVenda.fdqryEtiquetasEndereco.AsString := DMPedidoVenda.fdqryETQ_PEDIDO_VENDACLI_ENDERECO.AsString + ', ' + DMPedidoVenda.fdqryETQ_PEDIDO_VENDACLI_NUMERO.AsString ;
          DMPedidoVenda.fdqryEtiquetasCidade.AsString   := DMPedidoVenda.fdqryETQ_PEDIDO_VENDACID_NOME.AsString + ' - ' + DMPedidoVenda.fdqryETQ_PEDIDO_VENDAEST_SIGLA.AsString ;

          DMPedidoVenda.fdqryEtiquetasCep.AsString      := 'CEP: ' + DMPedidoVenda.fdqryETQ_PEDIDO_VENDACLI_CEP.AsString +
                                             '              EMISSÃO: ' + DMPedidoVenda.fdqryETQ_PEDIDO_VENDAPEV_DT_EMISSAO.AsString;

          DMPedidoVenda.fdqryEtiquetasBairro.AsString   := 'BAIRRO: ' + DMPedidoVenda.fdqryETQ_PEDIDO_VENDACLI_BAIRRO.AsString;
      DMPedidoVenda.fdmEtiquetas.Post;
    end;
    DMPedidoVenda.fdqryETQ_PEDIDO_VENDA.Next;
  end;
  DMPedidoVenda.fdmEtiquetas.Refresh;
end;

procedure TFrmRelPedidoVendaEtq.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
{
-------------------------------------------
 PEDIDO: 123456     carga: 12345 vl: 1/4
 3702 - NOME CLIENTE
 FANTASIA DO CLIENTE
 RUA ENDERECO DO CLIENTE
 COMPLEMENTO
 BAIRRO
 CIDADE                  - MG OP: VENDA DE
 NOME DO COLABORADOR  AJ: NOME DO AJUDANTE
-------------------------------------------
}
//  RDprint.ImpF(01, 02, 'PEDIDO: ', [negrito]);
//  RDprint.ImpF(01, 10, DMPedidoVenda.fdqryETQ_PEDIDO_VENDAPEV_ID.AsString, [negrito, expandido]);
//  RDprint.ImpF(01, 21, 'CARGA: ' + DMPedidoVenda.fdqryETQ_PEDIDO_VENDAPEV_CARGA.AsString, []);
//  RDprint.ImpF(01, 34, 'VOL:' + IntToStr(Pagina) + '/' + edtQtdeEtq.Text, [negrito]);
//  RDprint.ImpF(02, 02, Copy(DMPedidoVenda.fdqryETQ_PEDIDO_VENDAPEV_CLIENTE.AsString + ' - ' + DMPedidoVenda.fdqryETQ_PEDIDO_VENDACLI_RSOCIAL_NOME.AsString, 01, 40), []);
//  RDprint.ImpF(03, 02, Copy(DMPedidoVenda.fdqryETQ_PEDIDO_VENDACLI_FANTASIA_APELIDO.AsString, 01, 40), []);
//  RDprint.ImpF(04, 02, Copy(DMPedidoVenda.fdqryETQ_PEDIDO_VENDACLI_ENDERECO.AsString, 01, 30) + ',' + Copy(DMPedidoVenda.fdqryETQ_PEDIDO_VENDACLI_NUMERO.AsString, 01, 09), []);
//  RDprint.ImpF(05, 02, Copy(DMPedidoVenda.fdqryETQ_PEDIDO_VENDACLI_COMPLEMENTO.AsString, 01, 40), []);
//  RDprint.ImpF(06, 02, Copy(DMPedidoVenda.fdqryETQ_PEDIDO_VENDACLI_BAIRRO.AsString, 01, 40), []);
//  RDprint.ImpF(07, 02, Copy(DMPedidoVenda.fdqryETQ_PEDIDO_VENDACID_NOME.AsString, 01, 23) + ' - ' + DMPedidoVenda.fdqryETQ_PEDIDO_VENDAEST_SIGLA.AsString, [negrito]);
//  RDprint.ImpF(07, 31, 'OP: ' +Copy(DMPedidoVenda.fdqryETQ_PEDIDO_VENDANOP_DESCRICAO.AsString, 01, 8), []);
//  RDprint.ImpF(08, 02, Copy(edtNomeColaborador.Text, 01, 20), []);
//  RDprint.ImpF(08, 23, 'AJ: ' + Copy(edtNomeAjudante.Text, 01, 16), []);

end;

procedure TFrmRelPedidoVendaEtq.SalvarConfiguracao;
var
  vArquivo, vcaminhoPasta: string;
  ini : TIniFile;
begin
  vArquivo := ExtractFilePath(Application.ExeName) + 'ConfEtiquetaPedido.ini';
  try
    Ini := TIniFile.Create(vArquivo);
    Ini.WriteString('CONF', 'IMPRESSAO', edtCaminho.Text);
  finally
    Ini.Free;
  end;
end;

end.

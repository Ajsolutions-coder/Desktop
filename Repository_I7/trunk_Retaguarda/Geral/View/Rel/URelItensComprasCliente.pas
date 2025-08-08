unit URelItensComprasCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  JvToolEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.DateUtils,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TFrmRelItensComprasCliente = class(TFrmRelPadrao)
    pnl2: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCliente;
    procedure PreencherFiltros;
    procedure ImprimirRelatorio;
    procedure GerarRelatorio;
  public
    { Public declarations }
  end;

var
  FrmRelItensComprasCliente: TFrmRelItensComprasCliente;
  vTitulo, vCliente: string;
  vLinha: Integer;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassCliente, UClassGlobal, UDMCliente, UntPesquisar,
  UClassBorderoRecebimento;

procedure TFrmRelItensComprasCliente.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;
      //Abrir configuração
      UClassCliente.AbrirQueryConf;
      if DMCliente.fdqryCLIENTE_CONFIGCLIC_TIPO_IMPRESSAO.AsString = 'R' then
      begin
        UClassCliente.AbrirQueryRelItensComprasCliente(vDataInicial, vDataFinal, StrToInt(vCliente));
        if (DMCliente.fdqryImprimeItensComprasECF.RecordCount > 0) or (DMCliente.fdqryImprimeItensComprasORC.RecordCount > 0) then
          ImprimirRelatorio
        else
          MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
      end
      else
      begin
        UClassCliente.AbrirQueryRelItensComprasCliente(vDataInicial, vDataFinal, StrToInt(vCliente), 'F');
        if (DMCliente.fdqryREL_ITENS_COMPRADOS.RecordCount > 0) then
          GerarRelatorio
        else
          MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
      end;
    finally
      UClassCliente.FecharQueryRelItensComprasCliente;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelItensComprasCliente.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodigoCliente.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtCodigoCliente.Text := IntToStr(vCliente.CliId);
    edtNomeCliente.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmRelItensComprasCliente.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Cliente';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoCliente.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelItensComprasCliente.edtCodigoClienteExit(Sender: TObject);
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

procedure TFrmRelItensComprasCliente.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  edtDataFinal.Date := EndOfTheMonth(edtDataInicial.Date);
end;

procedure TFrmRelItensComprasCliente.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  edtDataInicial.SetFocus;
end;

procedure TFrmRelItensComprasCliente.GerarRelatorio;
begin
  try
    with DMCliente do
    begin
      if FileExists(fdqryCLIENTE_CONFIGCLIC_ARQUIVO_IMPRESSAO.AsString) then
      begin
        // Abro o arquivo para impressão
        with frxItensComprados do
        begin

        frxItensComprados.Clear;
        frxItensComprados.LoadFromFile(DMCliente.fdqryCLIENTE_CONFIGCLIC_ARQUIVO_IMPRESSAO.AsString);
        variables['vEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);
        variables['vDadosEmpresa']:= TGlobal.GetInstance.EmpEndereco + ', ' +
                                     TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                     TGlobal.GetInstance.CidNome     + ' - ' +
                                     TGlobal.GetInstance.EstSigla    + ' - ' +
                                     TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                     TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
        // Mostrar opção para escolher a impressora
        if (fdqryCLIENTE_CONFIGCLIC_MOSTRAR_IMP.AsString = 'N') then
          PrintOptions.ShowDialog := False
        else
          PrintOptions.ShowDialog := True;

        // Mostrar Preview
        if (fdqryCLIENTE_CONFIGCLIC_MOSTRAR_PREVIEW.AsString = 'N') then
        begin
          PrepareReport();
          Print;
        end
        else
          ShowReport();
        end;
      end
      else
      begin
        MessageDlg('Impressão não configurada. Faltando o arquivo (.fr3).',  mtError, [mbOK], 0);
      end;
    end;
  finally
    UClassCliente.FecharQueryRelItensComprasCliente;
  end;
end;

procedure TFrmRelItensComprasCliente.ImprimirRelatorio;
var
  vLinha : Integer;
  objCliente : TCliente;
begin
//  with DMCliente.print do
//  begin
//    DMCliente.print.OpcoesPreview.Preview := True;
//
//    if (not(DMCliente.fdqryImprimeItensComprasECF.RecordCount > 0)) and (not(DMCliente.fdqryImprimeItensComprasORC.RecordCount > 0)) then
//      Exit;
//
//    objCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
//    Abrir;
//    try
//      vLinha := 1;
//      ImpF(vLinha, Round(28 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, []);
//      Inc(vLinha);
//      Imp(vLinha, 02, FormatDateTime('dd/mm/yyyy', getDate));
//      Imp(vLinha, 48, FormatDateTime('hh:mm:ss', getNow));
//      Inc(vLinha);
//      Imp(vLinha, 02, 'Período: ' + FormatDateTime('dd/mm/yyyy', vDataInicial) + ' a ' + FormatDateTime('dd/mm/yyyy', vDataFinal));
//      Inc(vLinha);
//      Imp(vLinha, 1, '--------------------------------------------------------');
//      Inc(vLinha);
//      Imp(vLinha, 19, 'RELACAO DE ITENS COMPRADOS');
//      Inc(vLinha);
//      Imp(vLinha, 1, '--------------------------------------------------------');
//      Inc(vLinha);
//      Imp(vLinha, 2, copy('Cliente: ' + IntToStr(objCliente.CliId) + ' - ' + objCliente.CliRSocialNome, 1, 54));
//      Inc(vLinha);
//      Imp(vLinha, 2, copy(objCliente.CliEndereco, 1 ,45) + ', ' + copy(objCliente.CliNumero, 1, 8));
//      Inc(vLinha);
//      Imp(vLinha, 2, copy(objCliente.CliBairro, 1 ,20) + ' - ' + copy(objCliente.CliCidade.CidNome, 1, 30));
//      Inc(vLinha);
//      Imp(vLinha, 2, copy(TGlobal.GetInstance.FormatarCampo('CEP', objCliente.CliCep),1 ,9));
//      Imp(vLinha, 23, 'UF: ' + copy(objCliente.CliCidade.CidUF, 1, 2));
//      Imp(vLinha, 38, 'TEL: ' + copy(objCliente.CliTelefone, 1, 13));
//      Inc(vLinha);
//      Imp(vLinha, 1, '--------------------------------------------------------');
//      Inc(vLinha);
//
//      DMCliente.fdqryImprimeItensComprasECF.First;
//      while not (DMCliente.fdqryImprimeItensComprasECF.Eof) do
//      begin
//        Imp(vLinha, 2, DMCliente.fdqryImprimeItensComprasECFCFII_PRODUTO.AsString + ' ');
//        Imp(vLinha, 12, DMCliente.fdqryImprimeItensComprasECFPRD_DESCRICAO.AsString);
//        Inc(vLinha);
//        Imp(vLinha, 12, DMCliente.fdqryImprimeItensComprasECFQUANTIDADE.AsString);
//        Imp(vLinha, 17, 'X');
//        ImpVal(vLinha, 19, '#,##0.00', (DMCliente.fdqryImprimeItensComprasECFVALOR_TOTAL.AsCurrency / DMCliente.fdqryImprimeItensComprasECFQUANTIDADE.AsCurrency), []);
//        Imp(vLinha, 29, '=');
//        ImpVal(vLinha, 32, '#,##0.00', DMCliente.fdqryImprimeItensComprasECFVALOR_TOTAL.AsCurrency, []);
//        Inc(vLinha);
//        DMCliente.fdqryImprimeItensComprasECF.Next;
//      end;
//
//      DMCliente.fdqryImprimeItensComprasORC.First;
//      while not (DMCliente.fdqryImprimeItensComprasORC.Eof) do
//      begin
//        Imp(vLinha, 2, DMCliente.fdqryImprimeItensComprasORCORCI_PRODUTO.AsString);
//        Imp(vLinha, 12, DMCliente.fdqryImprimeItensComprasORCPRD_DESCRICAO.AsString);
//        Inc(vLinha);
//        Imp(vLinha, 12, DMCliente.fdqryImprimeItensComprasORCQUANTIDADE.AsString);
//        Imp(vLinha, 17, 'X');
//        ImpVal(vLinha, 19, '#,##0.00', (DMCliente.fdqryImprimeItensComprasORCVALOR_TOTAL.AsCurrency / DMCliente.fdqryImprimeItensComprasORCQUANTIDADE.AsCurrency), []);
//        Imp(vLinha, 29, '=');
//        ImpVal(vLinha, 32, '#,##0.00', DMCliente.fdqryImprimeItensComprasORCVALOR_TOTAL.AsCurrency, []);
//        Inc(vLinha);
//        DMCliente.fdqryImprimeItensComprasORC.Next;
//      end;
//
//      Inc(vLinha);
//      Imp(vLinha, 1, '--------------------------------------------------------');
//      vLinha := vLinha + 15;
//      TamanhoQteLinhas := vLinha;
//    finally
//      Fechar;
//    end;
//  end;
end;

procedure TFrmRelItensComprasCliente.PreencherFiltros;
begin
  vTitulo        := EmptyStr;
  vCliente       := EmptyStr;
  vDataInicial   := 0;
  vDataFinal     := 0;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vTitulo := ('PERIODO: ' + edtDataInicial.Text + ' ATE ' + edtDataFinal.Text);

  if (edtCodigoCliente.Text <> EmptyStr) then
  begin
    vCliente := edtCodigoCliente.Text;
    vTitulo := vTitulo + ' \ CLIENTE: ' + edtNomeCliente.Text;
  end;
end;

end.

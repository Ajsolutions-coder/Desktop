unit URelAberturaFechamentoRCPEP3;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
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
  dxSkinXmas2008Blue, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalc, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  system.IniFiles, System.StrUtils, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmURelAberturaFechamentoRCPEP3 = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpLivro: TGroupBox;
    edtLivro: TcxCalcEdit;
    grpQtdeFolha: TGroupBox;
    edtQtdeFolhas: TcxCalcEdit;
    pnl3: TPanel;
    grpDataRCPE: TGroupBox;
    edtDataAbertura: TJvDateEdit;
    grpFolha: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtFolhaInicial: TcxCalcEdit;
    edtFolhafinal: TcxCalcEdit;
    pnl2: TPanel;
    grp1: TGroupBox;
    grp2: TGroupBox;
    lbl3: TLabel;
    edtProprietario: TEdit;
    Label1: TLabel;
    edtProprietarioCPF: TcxMaskEdit;
    edtContador: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    edtContadorCPF: TcxMaskEdit;
    edtDataFechamento: TJvDateEdit;
    lbl4: TLabel;
    lbl5: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtQtdeFolhasExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure GerarRelatorio;
    procedure GravarDadosTabela;
    procedure SalvarConfigFiltro();
    procedure CarregarConfigFiltro();

  public
    { Public declarations }
  end;

var
  frmURelAberturaFechamentoRCPEP3: TfrmURelAberturaFechamentoRCPEP3;

implementation

uses
  UClassGlobal, UDMRCPE;

{$R *.dfm}

procedure TfrmURelAberturaFechamentoRCPEP3.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  GravarDadosTabela;
  GerarRelatorio;
  SalvarConfigFiltro;
  DMRCPE.fdmAberturaFechamento.Close;
end;

procedure TfrmURelAberturaFechamentoRCPEP3.CarregarConfigFiltro;
var
  ini: TIniFile;
  caminhoINI: String;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + '\ConfRel\RelAberturaFehcamentoRCPEP3.ini';
  ini := TIniFile.Create(caminhoINI);
  try
//    edtProprietario.Text    := ini.ReadString('CONF', 'PROPRIETARIO', edtProprietario.Text);
//    edtProprietarioCPF.Text := Ini.ReadString('CONF', 'CPF', edtProprietarioCPF.Text);
  finally
    ini.Free;
  end;
end;

procedure TfrmURelAberturaFechamentoRCPEP3.edtQtdeFolhasExit(Sender: TObject);
begin
  inherited;
  if (edtQtdeFolhas.Value > 0) then
  begin
    if (edtFolhaInicial.Value = 0) then
      edtFolhaInicial.Text := '1';
    if (edtFolhafinal.Value = 0) then
      edtFolhafinal.Text := edtQtdeFolhas.Text;
  end;
end;

procedure TfrmURelAberturaFechamentoRCPEP3.FormShow(Sender: TObject);
begin
  inherited;
  tsConfRDPrint.TabVisible := False;
  edtDataAbertura.SetFocus;
  edtContador.Text := TGlobal.GetInstance.EmpNomeContador;
  edtContadorCPF.Text := TGlobal.GetInstance.EmpCpfContador;

  edtProprietario.Text := TGlobal.GetInstance.EmpContato;
  edtProprietarioCPF.Text := TGlobal.GetInstance.EmpCpfResponsavel;

  CarregarConfigFiltro;
end;

procedure TfrmURelAberturaFechamentoRCPEP3.GerarRelatorio;
begin
  try
    DMRCPE.frxREL_A_F_RCPE.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmURelAberturaFechamentoRCPEP3.GravarDadosTabela;
begin
  with DMRCPE do
  begin
    with fdmAberturaFechamento do
    begin
      Close;
      Open;
      EmptyDataSet;

      Insert;
        fdqryAberturaFechamentoRCPE_EMPRESA.AsString          := TGlobal.GetInstance.EmpRazao_social;
        fdqryAberturaFechamentoRCPE_IE.AsString               := TGlobal.GetInstance.EmpIe;
        fdqryAberturaFechamentoRCPE_CNPJ.AsString             := TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj);
        fdqryAberturaFechamentoRCPE_FOLHA_INICIAL.AsString    := FormatFloat('0000', edtFolhaInicial.Value);
        fdqryAberturaFechamentoRCPE_FOLHA_FINAL.AsString      := FormatFloat('0000', edtFolhafinal.Value);
        fdqryAberturaFechamentoRCPE_LIVRO.AsString            := FormatFloat('0000', edtLivro.Value);
        fdqryAberturaFechamentoRCPE_FOLHA_EXTENSO.AsString    := TGlobal.GetInstance.PreencherEspacoDireita(TGlobal.GetInstance.valorPorExtenso(edtFolhafinal.Value, 'INTEIRO') + ' ', '*', 60);
        fdqryAberturaFechamentoRCPE_DATA_ABERTURA.AsString    := TGlobal.GetInstance.CidNome +  ', ' +
                                                                 formatdatetime('dd', edtDataAbertura.Date) + ' de ' +
                                                                 formatdatetime('mmmm', edtDataAbertura.Date) + ' de ' +
                                                                 formatdatetime('yyyy', edtDataAbertura.Date);
        fdqryAberturaFechamentoRCPE_DATA_FECHAMENTO.AsString  := TGlobal.GetInstance.CidNome +  ', ' +
                                                                 formatdatetime('dd', edtDataFechamento.Date) + ' de ' +
                                                                 formatdatetime('mmmm', edtDataFechamento.Date) + ' de ' +
                                                                 formatdatetime('yyyy', edtDataFechamento.Date);
        fdqryAberturaFechamentoRCPE_PROPRIETARIO.AsString     := edtProprietario.Text;
        fdqryAberturaFechamentoRCPE_CPF_PROPRIETARIO.AsString := edtProprietarioCPF.Text;
        fdqryAberturaFechamentoRCPE_CONTADOR.AsString         := edtContador.Text;
        fdqryAberturaFechamentoRCPE_CPF_CONTADOR.AsString     := edtContadorCPF.Text;
        fdqryAberturaFechamentoRCPE_ENDERECO.AsString         := TGlobal.GetInstance.EmpEndereco + ', ' + TGlobal.GetInstance.EmpNumero;
        fdqryAberturaFechamentoRCPE_BAIRRO.AsString           := TGlobal.GetInstance.EmpBairro;
        fdqryAberturaFechamentoRCPE_CIDADE.AsString           := TGlobal.GetInstance.CidNome;
        fdqryAberturaFechamentoRCPE_ESTADO.AsString           := TGlobal.GetInstance.EstSigla;
      Post;

      Refresh;
    end;
  end;
end;

procedure TfrmURelAberturaFechamentoRCPEP3.SalvarConfigFiltro;
var
  arquivo, caminhoPasta : string;
  ini : TIniFile;
begin
  arquivo := ExtractFilePath(Application.ExeName);

  caminhoPasta := ExtractFileDir(arquivo);

  //se o diretório não existe crio
  if not(DirectoryExists(arquivo + '\ConfRel')) then
    CreateDir(caminhoPasta+ '\ConfRel');

  arquivo := ExtractFilePath(Application.ExeName) + '\ConfRel\RelAberturaFehcamentoRCPEP3.ini';

  try
    Ini := TIniFile.Create(arquivo);
    Ini.WriteString('CONF', 'PROPRIETARIO', edtProprietario.Text);
    Ini.WriteString('CONF', 'CPF', edtProprietarioCPF.Text);
  finally
    Ini.Free;
  end;
end;

end.

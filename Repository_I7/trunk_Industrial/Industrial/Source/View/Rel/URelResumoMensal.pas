unit URelResumoMensal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, System.IniFiles;

type
  TFrmRelResumoMensal = class(TFrmRelPadrao)
    grpPeriodo: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    edtDataBase: TJvDateEdit;
    lbl1: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure ImprimirRelatorio();
    procedure SalvarConfigRelatorio();
    procedure CarregarConfigRelatorio();

  public
    { Public declarations }
  end;

var
  FrmRelResumoMensal: TFrmRelResumoMensal;
  vDataInicial, vDataFinal, vDataBase: TDate;
  vStatus, vSistema, vBoletos, vCartao, vTipoData, vSituacao, vTipoRel, vTipoNf, vEntradaSaida : string;

implementation

uses
  UClassGlobal, UClassGerenciamento, UDMGerenciamento;

{$R *.dfm}

procedure TFrmRelResumoMensal.btnConfirmarClick(Sender: TObject);
var
  valorAberto : Currency;
  objResumoNota : TResumoNF;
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
      if (vDataBase <= 0) then
      begin
        edtDataBase.SetFocus;
        raise Exception.Create('Data Base não informada - VERIFIQUE!!!');
      end;

      with DMGerenciamento do
      begin
        fdmmtREL_GERENCIAMENTO.Close;
        fdmmtREL_GERENCIAMENTO.Open;
        fdmmtREL_GERENCIAMENTO.EmptyDataSet;

        fdmmtREL_GERENCIAMENTO.Insert;

          //Recebimentos
          fdmmtREL_GERENCIAMENTOVALOR_ABERTO_SISTEMA_S.AsCurrency := UClassGerenciamento.RelBuscarValorReceberAberto(vStatus,
                                                                                                                     'S',
                                                                                                                     vTipoData,
                                                                                                                     vBoletos,
                                                                                                                     vCartao,
                                                                                                                     vDataBase,
                                                                                                                     vDataInicial,
                                                                                                                     vDataFinal);

          fdmmtREL_GERENCIAMENTOVALOR_ABERTO_SISTEMA_N.AsCurrency := UClassGerenciamento.RelBuscarValorReceberAberto(vStatus,
                                                                                                                     'N',
                                                                                                                     vTipoData,
                                                                                                                     vBoletos,
                                                                                                                     vCartao,
                                                                                                                     vDataBase,
                                                                                                                     vDataInicial,
                                                                                                                     vDataFinal);

          //Pagamentos
          fdmmtREL_GERENCIAMENTOPAGAR_ABERTO_SISTEMA_S.AsCurrency := UClassGerenciamento.RelBuscarValorPagarAberto('A',
                                                                                                                   'S',
                                                                                                                   'V',
                                                                                                                   vDataBase,
                                                                                                                   vDataInicial,
                                                                                                                   vDataFinal);

          fdmmtREL_GERENCIAMENTOPAGAR_ABERTO_SISTEMA_N.AsCurrency := UClassGerenciamento.RelBuscarValorPagarAberto('A',
                                                                                                                   'N',
                                                                                                                   'V',
                                                                                                                   vDataBase,
                                                                                                                   vDataInicial,
                                                                                                                   vDataFinal);

          //Cheque Recebido
          fdmmtREL_GERENCIAMENTOCHEQUE_RECEBIDO_SISTEMA_S.AsCurrency := UClassGerenciamento.RelBuscarValorCheque('AB',
                                                                                                                 'S',
                                                                                                                 'CR',
                                                                                                                 'V',
                                                                                                                 vDataBase,
                                                                                                                 vDataInicial,
                                                                                                                 vDataFinal);

          fdmmtREL_GERENCIAMENTOCHEQUE_RECEBIDO_SISTEMA_N.AsCurrency := UClassGerenciamento.RelBuscarValorCheque('AB',
                                                                                                                 'N',
                                                                                                                 'CR',
                                                                                                                 'V',
                                                                                                                 vDataBase,
                                                                                                                 vDataInicial,
                                                                                                                 vDataFinal);

          //Notas fiscais
          objResumoNota := TResumoNF.Create;
          objResumoNota := UClassGerenciamento.RelBuscarValorNF(vTipoRel, vTipoNf, vEntradaSaida, 'T', vTipoData, vDataBase, vDataInicial, vDataFinal);
          fdmmtREL_GERENCIAMENTOVALOR_PRODUTOS.AsCurrency := objResumoNota.ValorProdutos;
          fdmmtREL_GERENCIAMENTOVALOR_DESCONTO.AsCurrency := objResumoNota.ValorDescontos;
          fdmmtREL_GERENCIAMENTOVALOR_DESPESAS.AsCurrency := objResumoNota.ValorDespesas;
          fdmmtREL_GERENCIAMENTOVALOR_TOTAL.AsCurrency    := objResumoNota.ValorTotal;
          fdmmtREL_GERENCIAMENTOBC_ICMS.AsCurrency        := objResumoNota.BcIcms;
          fdmmtREL_GERENCIAMENTOVALOR_ICMS.AsCurrency     := objResumoNota.ValorICMS;
          fdmmtREL_GERENCIAMENTOVALOR_BC_ST.AsCurrency    := objResumoNota.ValorBCST;
          fdmmtREL_GERENCIAMENTOVALOR_ST.AsCurrency       := objResumoNota.ValorST;
          fdmmtREL_GERENCIAMENTOVALOR_IPI.AsCurrency      := objResumoNota.ValorIPI;

        fdmmtREL_GERENCIAMENTO.Post;

        if (fdmmtREL_GERENCIAMENTO.RecordCount > 0) then
          ImprimirRelatorio()
        else
          MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
      end;
    finally
      DMGerenciamento.fdmmtREL_GERENCIAMENTO.Close;
      //FreeAndNil(objResumoNota);
    end;
    SalvarConfigRelatorio();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelResumoMensal.ImprimirRelatorio;
begin
  with DMGerenciamento.frxREL_GERENCIAMENTO do
  begin
    variables['vTituloRelatorio'] := QuotedStr('Resumo geral por período');
    variables['vEmpresa']         := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text + ' Data base: ' + edtDataBase.Text);
    PrepareReport();
    ShowReport();
  end;
end;

procedure TFrmRelResumoMensal.PreencherFiltros;
begin
  vDataInicial   := 0;
  vDataFinal     := 0;
  vDataBase      := 0;

  vDataInicial  := edtDataInicial.Date;
  vDataFinal    := edtDataFinal.Date;
  vDataBase     := edtDataBase.Date;
  vStatus       := EmptyStr;
  vSistema      := 'S';
  vBoletos      := 'T';
  vCartao       := 'N';
  vTipoData     := 'V';
  vSituacao     := EmptyStr;
  vTipoRel      := 'S';
  vTipoNf       := 'E';
  vEntradaSaida := 'S';
end;

procedure TFrmRelResumoMensal.SalvarConfigRelatorio;
var
  arquivo, caminhoPasta : string;
  ini : TIniFile;
begin
  arquivo := ExtractFilePath(Application.ExeName);

  caminhoPasta := ExtractFileDir(arquivo);
  //se o diretório não existe crio
  if not(DirectoryExists(arquivo + '\ConfRel')) then
    CreateDir(caminhoPasta+ '\ConfRel');

  arquivo := ExtractFilePath(Application.ExeName) + 'ConfRel\RelResumoMensal.ini';

  try
    Ini := TIniFile.Create(arquivo);

    Ini.WriteDate('CONF', 'DATA_INICIAL', edtDataInicial.Date);
    Ini.WriteDate('CONF', 'DATA_FINAL', edtDataFinal.Date);
    Ini.WriteDate('CONF', 'DATA_BASE', edtDataBase.Date);
  finally
    Ini.Free;
  end;
end;

procedure TFrmRelResumoMensal.CarregarConfigRelatorio;
var
  ini: TIniFile;
  caminhoINI: String;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + '\ConfRel\RelResumoMensal.ini';
  ini := TIniFile.Create(caminhoINI);
  try
    edtDataInicial.Date        := Ini.ReadDate('CONF', 'DATA_INICIAL', edtDataInicial.Date);
    edtDataFinal.Date          := Ini.ReadDate('CONF', 'DATA_FINAL', edtDataFinal.Date);
    edtDataBase.Date           := Ini.ReadDate('CONF', 'DATA_BASE', edtDataBase.Date);
  finally
    ini.Free;
  end;
end;

procedure TFrmRelResumoMensal.FormShow(Sender: TObject);
begin
  inherited;
  CarregarConfigRelatorio();
  edtDataBase.Date := getNow;
end;

end.

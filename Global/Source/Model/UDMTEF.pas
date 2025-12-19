unit UDMTEF;

interface

uses
  System.SysUtils, System.Classes, ACBrBase, ACBrTEFD, ACBrTEFDClass,
  ACBrTEFDCliSiTef, ACBrTEFPayGoComum, ACBrTEFPayGoWebComum,
  ACBrTEFComum, ACBrTEFDPayGoWeb, ACBrUtil, ACBrDelphiZXingQRCode, vcl.Controls, Forms, TypInfo, Dialogs, DateUtils, Math,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, ACBrPosPrinter,
  Graphics, UClassEspecieMoeda, frxClass, ACBrAbecsPinPad;

type

  TTipoBotaoOperacao = (bopNaoExibir, bopCancelarVenda, bopLiberarCaixa, bopCancelarEsperaTEF, bopAguardarResposta);
  TDMTEF = class(TDataModule)
    ACBrTEFD1: TACBrTEFD;
    ACBrPosPrinter1: TACBrPosPrinter;
    fdmtbTEF: TFDMemTable;
    fdmtbTEFTEF_GERENCIADOR: TIntegerField;
    fdmtbTEFTEF_ARQ_LOG: TStringField;
    fdmtbTEFTEF_VIA_REDUZIDA: TStringField;
    fdmtbTEFTEF_SUPORTA_DESCONTO: TStringField;
    fdmtbTEFTEF_SUPORTA_SAQUE: TStringField;
    fdmtbTEFTEF_SUPORTA_REAJUSTE: TStringField;
    fdmtbTEFTEF_MULTIPLOS_CARTOES: TStringField;
    fdmtbTEFTEF_EXIBIR_QRCODE: TStringField;
    fdmtbTEFTEF_MAX_CARTOES: TIntegerField;
    fdmtbTEFTEF_TROCO_MAX: TCurrencyField;
    fdmtbTEFTEF_RSOCIAL: TStringField;
    fdmtbTEFTEF_APLICACAO: TStringField;
    fdmtbTEFTEF_REGISTRO: TStringField;
    fdmtbTEFTEF_VERSAO: TStringField;
    fdmtbTEFTEF_PORTA: TIntegerField;
    fdmtbTEFIMP_MODELO: TIntegerField;
    fdmtbTEFIMP_PORTA: TStringField;
    fdmtbTEFIMP_PAG_COD: TIntegerField;
    fdmtbTEFIMP_COLUNAS: TIntegerField;
    fdmtbTEFIMP_ESPACO_LINHAS: TIntegerField;
    fdmtbTEFIMP_LINHAS_PULAR: TIntegerField;
    dsTEF: TDataSource;
    fdmtbTEFTEF_CNPJ_SOFTWARE_HOUSE: TStringField;
    fdmtbTEFTEF_CNPJ_ESTABELECIMENTO: TStringField;
    fdmtbTEFTEF_CODIGO_LOJA: TStringField;
    fdmtbTEFTEF_IP: TStringField;
    fdmtbTEFTEF_NR_TERMINAL: TStringField;
    fdmtbTEFIMP_RELATORIO: TStringField;
    fdmtbTEFIMP_VISUALIZAR: TStringField;
    fdmtbTEFTEF_PASTA_DIAL: TStringField;
    fdmtbTEFTEF_DIAL_TERMINAL: TStringField;
    fdmtbTEFTEF_MAQUINA_CARTAO: TIntegerField;
    fdmtbTEFIMP_NAO_IMPRIMIR_VENDA: TStringField;
    ACBrAbecsPinPad1: TACBrAbecsPinPad;
    fdmtbTEFPP_PORTA: TStringField;
    fdmtbTEFPP_TIMEOUT: TIntegerField;
    fdmtbTEFPP_MSG: TWideMemoField;
    fdmtbTEFPP_TIPO_CAPTURA: TIntegerField;
    fdmtbTEFPP_ALINHAMENTO_MSG: TIntegerField;
    fdmtbTEFTEF_CHAVE_ACESSO: TStringField;
    fdmtbTEFPP_CPF_CNPJ_PINPAD: TStringField;
    fdmtbTEFTEF_PINPAD_ID: TStringField;
    procedure ACBrTEFD1AguardaResp(Arquivo: string; SegundosTimeOut: Integer;
      var Interromper: Boolean);
    procedure ACBrTEFD1AntesFinalizarRequisicao(Req: TACBrTEFDReq);
    procedure ACBrTEFD1BloqueiaMouseTeclado(Bloqueia: Boolean;
      var Tratado: Boolean);
    procedure ACBrTEFD1ComandaECF(Operacao: TACBrTEFDOperacaoECF;
      Resp: TACBrTEFDResp; var RetornoECF: Integer);
    procedure ACBrTEFD1ComandaECFAbreVinculado(COO, IndiceECF: string;
      Valor: Double; var RetornoECF: Integer);
    procedure ACBrTEFD1ComandaECFImprimeVia(
      TipoRelatorio: TACBrTEFDTipoRelatorio; Via: Integer;
      ImagemComprovante: TStringList; var RetornoECF: Integer);
    procedure ACBrTEFD1ComandaECFPagamento(IndiceECF: string; Valor: Double;
      var RetornoECF: Integer);
    procedure ACBrTEFD1ComandaECFSubtotaliza(DescAcre: Double;
      var RetornoECF: Integer);
    procedure ACBrTEFD1DepoisConfirmarTransacoes(
      RespostasPendentes: TACBrTEFDRespostasPendentes);
    procedure ACBrTEFD1ExibeMsg(Operacao: TACBrTEFDOperacaoMensagem;
      Mensagem: string; var AModalResult: TModalResult);
    procedure ACBrTEFD1ExibeQRCode(const Dados: string);
    procedure ACBrTEFD1GravarLog(const GP: TACBrTEFDTipo; ALogLine: string;
      var Tratado: Boolean);
    procedure ACBrTEFD1InfoECF(Operacao: TACBrTEFDInfoECF;
      var RetornoECF: string);
    procedure ACBrTEFD1PayGoWebAguardaPinPad(
      OperacaoPinPad: TACBrTEFPGWebAPIOperacaoPinPad; var Cancelar: Boolean);
    procedure ACBrTEFD1PayGoWebAvaliarTransacaoPendente(var Status: Cardinal;
      const Mensagem: string; Resp: TACBrTEFDResp);
    procedure ACBrTEFD1PayGoWebExibeMensagem(Mensagem: string;
      Terminal: TACBrTEFPGWebAPITerminalMensagem;
      MilissegundosExibicao: Integer);
    procedure ACBrTEFD1PayGoWebExibeMenu(Titulo: string; Opcoes: TStringList;
      var ItemSelecionado: Integer; var Cancelado: Boolean);
    procedure ACBrTEFD1PayGoWebObtemCampo(
      DefinicaoCampo: TACBrTEFPGWebAPIDefinicaoCampo; var Resposta: string;
      var Validado, Cancelado: Boolean);
    procedure ACBrTEFD1CliSiTefObtemCampo(Titulo: string; TamanhoMinimo,
      TamanhoMaximo, TipoCampo: Integer;
      Operacao: TACBrTEFDCliSiTefOperacaoCampo; var Resposta: AnsiString;
      var Digitado, VoltarMenu: Boolean);
    procedure ACBrTEFD1CliSiTefExibeMenu(Titulo: string; Opcoes: TStringList;
      var ItemSelecionado: Integer; var VoltarMenu: Boolean);
    procedure ACBrTEFD1DepoisCancelarTransacoes(
      RespostasPendentes: TACBrTEFDRespostasPendentes);
    procedure ACBrTEFD1AntesCancelarTransacao(RespostaPendente: TACBrTEFDResp);
    procedure ACBrTEFD1MudaEstadoReq(EstadoReq: TACBrTEFDReqEstado);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      Linha: Integer;
      FCanceladoPeloOperador: Boolean;
      FTempoDeEspera: TDateTime;
      FTestePayGo: Integer;
      FTipoBotaoOperacao: TTipoBotaoOperacao;
      FPedido, FNrNotaFiscal: String;
      FDadosQRCode: String;
      FTipoDocumento: TEspecieMoeda;

  end;

var
  DMTEF: TDMTEF;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UClassTEF, UManBalcao, frMsgTEF, frMenuTEF, frObtemCampo,
  UManPedidoVendaConfig;

{$R *.dfm}

procedure TDMTEF.ACBrTEFD1AguardaResp(Arquivo: string; SegundosTimeOut: Integer;
  var Interromper: Boolean);
var
  Msg : String ;
begin
  if FCanceladoPeloOperador then
  begin
    FCanceladoPeloOperador := False;
    Interromper := True ;
    Exit;
  end;

  Msg := '' ;
  if (ACBrTEFD1.GPAtual in [gpCliSiTef, gpVeSPague, gpPayGoWeb]) then   // É TEF dedicado ?
   begin
     if ((Arquivo = '23') or (Arquivo = '52')) and ACBrTEFD1.TecladoBloqueado then  // Está aguardando Pin-Pad ?
     begin
       // Desbloqueia o Teclado
       ACBrTEFD1.BloquearMouseTeclado(False);
       FTipoBotaoOperacao := bopCancelarEsperaTEF;
       Msg := 'Aguardando Resposta do Pinpad.  Pressione <ESC> para Cancelar';
       // Ajusta Interface para Espera do TEF, com opçao de cancelamento pelo Operador
       if Assigned(FrmMsgTEF) then
       begin
         FrmMsgTEF.btnFechar.Caption := Msg;
         FrmMsgTEF.btnFechar.Visible := True;
       end;
       FCanceladoPeloOperador := False;
     end;
   end
  else if FTempoDeEspera <> SegundosTimeOut then
  begin
     Msg := 'Aguardando: '+Arquivo+' '+IntToStr(SegundosTimeOut) ;
     FTempoDeEspera := SegundosTimeOut;
  end;

  if (FTipoBotaoOperacao = bopAguardarResposta) then
  begin
    exit;
  end;

  if Msg <> '' then
  begin
    UClassTEF.AdicionarLinhaLog(Msg);
  end;

  Application.ProcessMessages;
end;

procedure TDMTEF.ACBrTEFD1AntesCancelarTransacao(
  RespostaPendente: TACBrTEFDResp);
begin
  if Assigned(FrmMsgTEF) then
  begin
    FrmMsgTEF.btnFechar.Visible := False;
  end;
end;

procedure TDMTEF.ACBrTEFD1AntesFinalizarRequisicao(Req: TACBrTEFDReq);
begin
  UClassTEF.AdicionarLinhaLog('Enviando: '+Req.Header+' ID: '+IntToStr( Req.ID ) );

  FCanceladoPeloOperador := False;
  FTempoDeEspera := 0;
  // Use esse evento, para inserir campos personalizados, ou modificar o arquivo
  // de requisião, que será criado e envido para o Gerenciador Padrão
  UClassTEf.AlimentarParametrosTef(Req);
end;

procedure TDMTEF.ACBrTEFD1BloqueiaMouseTeclado(Bloqueia: Boolean;
  var Tratado: Boolean);
begin
  UClassTEF.BloqueiaTela(Bloqueia);
  Tratado := False ;  { Deixa executar o código de Bloqueio do ACBrTEFD }
end;

procedure TDMTEF.ACBrTEFD1CliSiTefExibeMenu(Titulo: string; Opcoes: TStringList;
  var ItemSelecionado: Integer; var VoltarMenu: Boolean);
var
  MR: TModalResult ;
  FormMenuTEF: TFormMenuTEF;
begin
  if (Assigned(FrmMsgTEF)) then
  begin
    FrmMsgTEF.Close;
    FreeAndNil(FrmMsgTEF);
  end;

  FormMenuTEF := TFormMenuTEF.Create(self);
  try
    FormMenuTEF.Titulo := Titulo;
    FormMenuTEF.Opcoes := Opcoes;

    MR := FormMenuTEF.ShowModal ;

    VoltarMenu := (MR = mrRetry) ;

    if (MR = mrOK) then
      ItemSelecionado := FormMenuTEF.ItemSelecionado;
  finally
    FormMenuTEF.Free;
  end;
end;

procedure TDMTEF.ACBrTEFD1CliSiTefObtemCampo(Titulo: string; TamanhoMinimo,
  TamanhoMaximo, TipoCampo: Integer; Operacao: TACBrTEFDCliSiTefOperacaoCampo;
  var Resposta: AnsiString; var Digitado, VoltarMenu: Boolean);
Var
  MR: TModalResult ;
  FormObtemCampo: TFormObtemCampo;
begin
  if (Assigned(FrmMsgTEF)) then
  begin
    FrmMsgTEF.Close;
    FreeAndNil(FrmMsgTEF);
  end;
  FormObtemCampo := TFormObtemCampo.Create(self);
  try
    FormObtemCampo.Titulo := Titulo;
    FormObtemCampo.TamanhoMaximo := TamanhoMaximo;
    FormObtemCampo.TamanhoMinimo := TamanhoMinimo;
    FormObtemCampo.Resposta := Resposta; { Para usar Valores Previamente informados }

    case Operacao of
      tcDouble:
        FormObtemCampo.TipoCampo := tcoCurrency;
      tcCMC7, tcBarCode:
        FormObtemCampo.TipoCampo := tcoNumeric;
    else
      FormObtemCampo.TipoCampo := tcoString;
    end;

    if (Operacao = tcStringMask) then
      FormObtemCampo.Ocultar := True;

    if (Titulo = 'Forneca o codigo do supervisor' ) then
      FormObtemCampo.Ocultar := True;

    MR := FormObtemCampo.ShowModal ;

    Digitado := (MR = mrOK) ;
    VoltarMenu := (MR = mrRetry) ;

    if Digitado then
       Resposta := FormObtemCampo.Resposta;
  finally
    FormObtemCampo.Free;
  end;
end;

procedure TDMTEF.ACBrTEFD1ComandaECF(Operacao: TACBrTEFDOperacaoECF;
  Resp: TACBrTEFDResp; var RetornoECF: Integer);
  procedure PularLinhasECortar;
  begin
    UClassTEF.AdicionarLinhaImpressao('</pular_linhas>');
    UClassTEF.AdicionarLinhaImpressao('</corte>');
  end;

begin
  UClassTEF.AdicionarLinhaLog('ACBrTEFD1ComandaECF: '+GetEnumName( TypeInfo(TACBrTEFDOperacaoECF), integer(Operacao) ));

  try
    case Operacao of
      opeAbreGerencial:
        UClassTEF.AdicionarLinhaImpressao('</zera>');

     opeSubTotalizaCupom:
     begin
       DMTEF.FTipoBotaoOperacao := bopCancelarVenda;
     end;

     opeCancelaCupom:
     begin
    //         CancelarVenda;
       DMTEF.FTipoBotaoOperacao := bopLiberarCaixa;
     end;


     opeFechaCupom:
     begin
    //          FinalizarVenda;
      DMTEF.FTipoBotaoOperacao := bopLiberarCaixa;
      FDadosQRCode := '';
     end;

     opePulaLinhas:
       PularLinhasECortar;

     opeFechaGerencial, opeFechaVinculado:
     begin
       PularLinhasECortar;
       DMTEF.FTipoBotaoOperacao := bopLiberarCaixa;
     end;
    end;

    RetornoECF := 1 ;
  except
    RetornoECF := 0 ;
  end;
end;

procedure TDMTEF.ACBrTEFD1ComandaECFAbreVinculado(COO, IndiceECF: string;
  Valor: Double; var RetornoECF: Integer);
begin
  UClassTEF.AdicionarLinhaLog( 'ACBrTEFD1ComandaECFAbreVinculado, COO:'+COO+
     ' IndiceECF: '+IndiceECF+' Valor: '+FormatFloatBr(Valor) ) ;

  UClassTEF.AdicionarLinhaImpressao('</zera>');
  UClassTEF.AdicionarLinhaImpressao('</zera>');
  UClassTEF.AdicionarLinhaImpressao('</linha_dupla>');
  RetornoECF := 1;
end;

procedure TDMTEF.ACBrTEFD1ComandaECFImprimeVia(
  TipoRelatorio: TACBrTEFDTipoRelatorio; Via: Integer;
  ImagemComprovante: TStringList; var RetornoECF: Integer);
begin
  UClassTEF.AdicionarLinhaLog( 'ACBrTEFD1ComandaECFImprimeVia: '+IntToStr(Via) );

  UClassTEF.AdicionarLinhaImpressao('</lf>');
  if (FPedido <> EmptyStr) and (FNrNotaFiscal <> EmptyStr) then
    UClassTEF.AdicionarLinhaImpressao('Pedido: ' + FPedido + '   Nota Fiscal: ' + FNrNotaFiscal)
  else
  if (FPedido <> EmptyStr) then
    UClassTEF.AdicionarLinhaImpressao('Pedido: ' + FPedido);
  UClassTEF.AdicionarLinhaImpressao('</lf>');

  UClassTEF.AdicionarLinhaImpressao( ImagemComprovante.Text );
  RetornoECF := 1 ;

  if (Assigned(FrmMsgTEF)) then
  begin
    FrmMsgTEF.Close;
    FreeAndNil(FrmMsgTEF);
  end;
end;

procedure TDMTEF.ACBrTEFD1ComandaECFPagamento(IndiceECF: string; Valor: Double;
  var RetornoECF: Integer);
begin
  UClassTEF.AdicionarLinhaLog('ACBrTEFD1ComandaECFPagamento, IndiceECF: '+IndiceECF+' Valor: '+FormatFloatBr(Valor));

  RetornoECF := 1;
end;

procedure TDMTEF.ACBrTEFD1ComandaECFSubtotaliza(DescAcre: Double;
  var RetornoECF: Integer);
begin
  UClassTEF.AdicionarLinhaLog('ACBrTEFD1ComandaECFSubtotaliza: DescAcre: ' + FormatFloatBr(DescAcre));
  DMTEF.FTipoBotaoOperacao := bopCancelarVenda;
end;

procedure TDMTEF.ACBrTEFD1DepoisCancelarTransacoes(
  RespostasPendentes: TACBrTEFDRespostasPendentes);
begin
  DMTEF.FTipoBotaoOperacao := bopLiberarCaixa;
  FDadosQRCode := '';
  if (Assigned(FrmMsgTEF)) then
  begin
    FrmMsgTEF.Close;
    FreeAndNil(FrmMsgTEF);
  end;
end;

procedure TDMTEF.ACBrTEFD1DepoisConfirmarTransacoes(
  RespostasPendentes: TACBrTEFDRespostasPendentes);
var
  i , j: Integer;
begin
  for i := 0 to RespostasPendentes.Count-1  do
  begin
     with RespostasPendentes[i] do
     begin
        if Assigned(FrmManPedidoVendaConfig) then
        begin
          UClassTEF.AdicionarLinhaLog('Confirmado: '+Header+' ID: '+IntToStr( ID ) );

          // Lendo os campos mapeados //
          UClassTEF.AdicionarLinhaLog('- Rede: '  + Rede + ', NSU: '  + NSU );
          //AdicionarLinhaLog('- Parcelas: '+ IntToStr(QtdParcelas) +
          //                  ', parcelado por: '+ GetEnumName(TypeInfo(TACBrTEFRespParceladoPor), integer(ParceladoPor) ));
          UClassTEF.AdicionarLinhaLog('- É Débito: '+BoolToStr(Debito)+
                            ', É Crédito: '+BoolToStr(Credito)+
                            ', Valor: '+ FormatFloat('###,###,##0.00',ValorTotal)) ;
          // Lendo um Campo Específico //
          UClassTEF.AdicionarLinhaLog('- Campo 11: ' + LeInformacao(11,0).AsString );

        end
        else
        begin
          UClassTEF.AdicionarLinhaLog('Confirmado: '+Header+' ID: '+IntToStr( ID ) );

          // Lendo os campos mapeados //
          UClassTEF.AdicionarLinhaLog('- Rede: '  + Rede + ', NSU: '  + NSU );
          UClassTEF.AdicionarLinhaLog('- Parcelas: '+ IntToStr(QtdParcelas) +
                            ', parcelado por: '+ GetEnumName(TypeInfo(TACBrTEFRespParceladoPor), integer(ParceladoPor) ));
          UClassTEF.AdicionarLinhaLog('- É Débito: '+BoolToStr(Debito)+
                            ', É Crédito: '+BoolToStr(Credito)+
                            ', Valor: '+ FormatFloat('###,###,##0.00',ValorTotal)) ;

          // Lendo um Campo Específico //
          UClassTEF.AdicionarLinhaLog('- Campo 11: ' + LeInformacao(11,0).AsString );

        end;
     end;
  end;
  DMTEF.FTipoBotaoOperacao := bopLiberarCaixa;
  FDadosQRCode := '';
  if (Assigned(FrmMsgTEF)) then
  begin
    FrmMsgTEF.Close;
    FreeAndNil(FrmMsgTEF);
  end;
end;

procedure TDMTEF.ACBrTEFD1ExibeMsg(Operacao: TACBrTEFDOperacaoMensagem;
  Mensagem: string; var AModalResult: TModalResult);
var
   Fim : TDateTime;
   OldMensagem : String;
begin
  case Operacao of
    opmOK:
      begin
        if ACBrTEFD1.GPAtual = gpPayGoWeb then
          ACBrTEFD1PayGoWebExibeMensagem( Mensagem, tmOperador, CMilissegundosMensagem)
        else
        begin
          AModalResult := MessageDlg( Mensagem, mtInformation, [mbOK], 0);
          if (Assigned(FrmMsgTEF)) then
          begin
            FrmMsgTEF.Close;
            FreeAndNil(FrmMsgTEF);
          end;
          MensagemTEF('', '') ;
        end;
      end;

    opmYesNo:
       AModalResult := MessageDlg( Mensagem, mtConfirmation, [mbYes, mbNo], 0);

    opmExibirMsgOperador: MensagemTEF(Mensagem,'') ;

    opmRemoverMsgOperador: MensagemTEF('','') ;

    opmExibirMsgCliente: MensagemTEF('', Mensagem) ;

    opmRemoverMsgCliente: MensagemTEF('', '') ;

    opmDestaqueVia:
      begin
        if Assigned(FrmManBalcao) then
        begin
          if (FrmManBalcao.pgcManutencao.ActivePage = FrmManBalcao.tsDadosPrincipais) then
            OldMensagem := FrmManBalcao.lblMsgOperadorTEF.Caption
          else
            OldMensagem := FrmManBalcao.lMensagemOperador.Caption;
        end;
        try
          { Aguardando 3 segundos }
          Fim := IncSecond(now, 2)  ;
          repeat
            MensagemTEF(Mensagem + ' ' + IntToStr(SecondsBetween(Fim,now)), '');
          until (now > Fim) ;
        finally
          MensagemTEF(OldMensagem, '');
        end;
      end;
  end;
end;

procedure TDMTEF.ACBrTEFD1ExibeQRCode(const Dados: string);
var
  QRCode: TDelphiZXingQRCode;
  QRCodeBitmap: TBitmap;
  Row, Column: Integer;
begin
  FTipoBotaoOperacao := bopCancelarEsperaTEF;
  if (Dados = '') then
  begin
    UClassTEf.OcultarQrCode;
    Exit;
  end;


  FDadosQRCode := Dados;
  UClassTEf.ExibirQrCode;

  QRCode := TDelphiZXingQRCode.Create;
  QRCodeBitmap := TBitmap.Create;
  try
    QRCode.Encoding  := qrUTF8BOM;
    QRCode.QuietZone := 2;
    QRCode.Data      := widestring(Dados);

    QRCodeBitmap.Width  := QRCode.Columns;
    QRCodeBitmap.Height := QRCode.Rows;

    for Row := 0 to QRCode.Rows - 1 do
    begin
      for Column := 0 to QRCode.Columns - 1 do
      begin
        if (QRCode.IsBlack[Row, Column]) then
          QRCodeBitmap.Canvas.Pixels[Column, Row] := clBlack
        else
          QRCodeBitmap.Canvas.Pixels[Column, Row] := clWhite;
      end;
      Application.ProcessMessages;
    end;
    FrmMsgTEF.lblGerandoQrCode.Visible := False;
    FrmMsgTEF.imgQRCode.Picture.Bitmap.Assign(QRCodeBitmap);
    FrmMsgTEF.imgQRCode.Visible := True;
  finally
    QRCode.Free;
    QRCodeBitmap.Free;
  end;
end;

procedure TDMTEF.ACBrTEFD1GravarLog(const GP: TACBrTEFDTipo; ALogLine: string;
  var Tratado: Boolean);
begin
  UClassTEF.AdicionarLinhaLog(ALogLine);
  Tratado := False;
end;

procedure TDMTEF.ACBrTEFD1InfoECF(Operacao: TACBrTEFDInfoECF;
  var RetornoECF: string);
begin
  case Operacao of
     ineSubTotal : RetornoECF := FloatToStr(UclassTef.RetornarSubTotal()) ;
     ineTotalAPagar :
     begin
       // ACBrTEFD1.RespostasPendentes.TotalPago  deve ser subtraido, pois ACBrTEFD já subtrai o total dos pagamentos em TEF internamente
       RetornoECF := FloatToStr(RoundTo(UclassTef.RetornarValorRestante() - ACBrTEFD1.RespostasPendentes.TotalPago, -2) );
     end;

     ineEstadoECF :
     begin
       //"L" - Livre
       //"V" - Venda de Itens
       //"P" - Pagamento (ou SubTotal efetuado)
       //"C" ou "R" - CDC ou Cupom Vinculado
       //"G" ou "R" - Relatório Gerencial
       //"N" - Recebimento Não Fiscal
       //"O" - Outro
       RetornoECF := UClassTEF.RetornarSituacaoECF();
     end;
   end;
end;

procedure TDMTEF.ACBrTEFD1MudaEstadoReq(EstadoReq: TACBrTEFDReqEstado);
var
  vEst: TACBrTEFDReqEstado;
begin
  vEst := EstadoReq;
end;

procedure TDMTEF.ACBrTEFD1PayGoWebAguardaPinPad(
  OperacaoPinPad: TACBrTEFPGWebAPIOperacaoPinPad; var Cancelar: Boolean);
begin
  UClassTEF.AdicionarLinhaLog( 'PayGoWebAguardaPinPad: '+ GetEnumName(TypeInfo(TACBrTEFPGWebAPIOperacaoPinPad), integer(OperacaoPinPad) ) );
  if FCanceladoPeloOperador then
  begin
    FCanceladoPeloOperador := False;
    Cancelar := True ;
  end
  else if (FTipoBotaoOperacao <> bopCancelarEsperaTEF) then
  begin
    FTipoBotaoOperacao := bopCancelarEsperaTEF;   // Liga Botão que permite cancelar
    FCanceladoPeloOperador := False;
  end;

   Application.ProcessMessages;
end;

procedure TDMTEF.ACBrTEFD1PayGoWebAvaliarTransacaoPendente(var Status: Cardinal;
  const Mensagem: string; Resp: TACBrTEFDResp);
var
  MR: TModalResult;
begin
  // Aqui você pode Confirmar ou Cancelar as transações pendentes de acordo com a sua lógica
  // Ou ainda, fazer uma pergunta ao usuário, como nesse exemplo...
  // Veja os valores possíveis, para "Status", em ACBrTEFPayGoWebComum.pas, procure por: "PWCNF_"
  if (Assigned(FrmMsgTEF)) then
  begin
    FrmMsgTEF.Close;
    FreeAndNil(FrmMsgTEF);
  end;
  MR := mrYes;
  ACBrTEFD1ExibeMsg( opmYesNo, Mensagem + sLineBreak + sLineBreak + 'Confirmar ?', MR);

  if (MR = mrNo) then
    Status := PWCNF_REV_MANU_AUT
  else
    Status := PWCNF_CNF_MANU_AUT;

end;

procedure TDMTEF.ACBrTEFD1PayGoWebExibeMensagem(Mensagem: string;
  Terminal: TACBrTEFPGWebAPITerminalMensagem; MilissegundosExibicao: Integer);
begin
  if (Mensagem = '') then
  begin
    if (Terminal in [tmCliente, tmTodas]) then
      MensagemTEF('',' ') ;
    if (Terminal in [tmOperador, tmTodas]) then
      MensagemTEF(' ','') ;
  end

  else if MilissegundosExibicao >= 0 then
  begin
    if (Assigned(FrmMsgTEF)) then
    begin
      FrmMsgTEF.Close;
      FreeAndNil(FrmMsgTEF);
    end;
    MensagemTEF(Mensagem,'', False);

    Sleep(2000);
  end

  else
  begin
    if (Terminal in [tmCliente, tmTodas]) then
      MensagemTEF('',Mensagem) ;
    if (Terminal in [tmOperador, tmTodas]) then
      MensagemTEF(Mensagem,'') ;
  end;
end;

procedure TDMTEF.ACBrTEFD1PayGoWebExibeMenu(Titulo: string; Opcoes: TStringList;
  var ItemSelecionado: Integer; var Cancelado: Boolean);
Var
  MR: TModalResult ;
  FormMenuTEF : TFormMenuTEF;
begin
  UClassTEF.AdicionarLinhaLog( 'PayGoWebExibeMenu: '+Titulo + sLineBreak + Opcoes.Text );

  if Opcoes.Count < 1 then
  begin
    Cancelado := True;
    Exit;
  end;

  if (Assigned(FrmMsgTEF)) then
  begin
    FrmMsgTEF.Close;
    FreeAndNil(FrmMsgTEF);
  end;

  FormMenuTEF := TFormMenuTEF.Create(self);
  try
    FormMenuTEF.Titulo := Titulo;
    FormMenuTEF.Opcoes := Opcoes;
    FormMenuTEF.btVoltar.Visible := False;  // PayGoWeb não suporta Voltar
    FormMenuTEF.UsaTeclasDeAtalho := (copy(Opcoes[0],1,4) = '1 - ');
    FormMenuTEF.ItemSelecionado := ItemSelecionado;

    MR := FormMenuTEF.ShowModal ;

    if (MR = mrOK) then
      ItemSelecionado := FormMenuTEF.ItemSelecionado
    else
      Cancelado := True;
  finally
    FormMenuTEF.Free;
  end;
end;

procedure TDMTEF.ACBrTEFD1PayGoWebObtemCampo(
  DefinicaoCampo: TACBrTEFPGWebAPIDefinicaoCampo; var Resposta: string;
  var Validado, Cancelado: Boolean);
Var
  MR: TModalResult ;
  FormObtemCampo: TFormObtemCampo;
begin
  UClassTEF.AdicionarLinhaLog( 'PayGoWebObtemCampo: '+DefinicaoCampo.Titulo );

  { NOTA: Se DefinicaoCampo.ValidacaoDado = "pgvSenhaLojista"
          Você deve chamar a Tela de Senha do seu sistema, e retornar o NOME do
          Operador, NUNCA a Senha digitada

  if (DefinicaoCampo.ValidacaoDado = pgvSenhaLojista) then
  begin
    Validado := True;
    Cancelado := False;
    Resposta := fOperador;
    Exit;
  end;
  }

  if (Assigned(FrmMsgTEF)) then
  begin
    FrmMsgTEF.Close;
    FreeAndNil(FrmMsgTEF);
  end;
  FormObtemCampo := TFormObtemCampo.Create(self);
  try
    FormObtemCampo.Titulo := DefinicaoCampo.Titulo;
    FormObtemCampo.TamanhoMaximo := DefinicaoCampo.TamanhoMaximo;
    FormObtemCampo.TamanhoMinimo := DefinicaoCampo.TamanhoMinimo;
    FormObtemCampo.Resposta := DefinicaoCampo.ValorInicial;
    FormObtemCampo.Ocultar := DefinicaoCampo.OcultarDadosDigitados;
    FormObtemCampo.Mascara := DefinicaoCampo.MascaraDeCaptura;
    FormObtemCampo.btVoltar.Visible := False;  // PayGoWeb não suporta Voltar;

    if (pos('R$', DefinicaoCampo.MascaraDeCaptura) > 0) or
       (pos('@,@@', DefinicaoCampo.MascaraDeCaptura) > 0) then
      FormObtemCampo.TipoCampo := tcoCurrency
    else
    begin
      case DefinicaoCampo.TiposEntradaPermitidos of
        pgApenasLeitura:
          FormObtemCampo.edtResposta.ReadOnly := True;
        pgtNumerico:
          FormObtemCampo.TipoCampo := tcoNumeric;
        pgtAlfabetico:
          FormObtemCampo.TipoCampo := tcoAlfa;
        pgtAlfaNum:
          FormObtemCampo.TipoCampo := tcoAlfaNum;
      else
        FormObtemCampo.TipoCampo := tcoString;
      end;
    end;

    MR := FormObtemCampo.ShowModal ;

    Cancelado := (MR <> mrOK) ;
    Resposta := FormObtemCampo.Resposta;

    if (FormObtemCampo.TipoCampo = tcoCurrency) then  // PayGoWeb não precisa de ponto decimal
      Resposta := OnlyNumber(Resposta);
  finally
    FormObtemCampo.Free;
  end;
end;

end.

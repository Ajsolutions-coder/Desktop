unit UFrmManInventarioTXT;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, FireDAC.Comp.Client,
  Vcl.ExtCtrls, UClassGlobal, UClassProduto, JvBaseDlg, JvSelectDirectory;

type
  TFrmManInventarioTXT = class(TFrmManPadrao)
    pnl1: TPanel;
    lbl1: TLabel;
    SpeedButton1: TSpeedButton;
    edtCaminhoTXT: TEdit;
    dlg1: TOpenDialog;
    Memo1: TMemo;
    pnl2: TPanel;
    lbl3: TLabel;
    lbl2: TLabel;
    SpeedButton2: TSpeedButton;
    edtDiretorioTXT: TEdit;
    JvSelectDirectory1: TJvSelectDirectory;
    btnQuebrando: TBitBtn;
    btn1: TBitBtn;
    procedure SpeedButton1Click(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnQuebrandoClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);
  private
    { Private declarations }
    procedure LerArquivoTXT(CaminhoArq : string; DiretorioArq : string);
    procedure GerarTXTQuebrandoItem(CaminhoArq : string; DiretorioArq : string);
    procedure IncluirInventarioItem();
    procedure LimparCampos();
    procedure GravarTXT_Tabela(CaminhoArq : string; DiretorioArq : string);

  public
    { Public declarations }
  end;

var
  FrmManInventarioTXT : TFrmManInventarioTXT;
  vobjProdCodBarras   : TProdutoCodBarras;
  vObjProduto         : TProduto;
  vCaminhoNome        : string;

implementation

{$R *.dfm}

uses UClassCliente, UClassInventario, UDMInventario, UManInventario, UDMBase;

procedure TFrmManInventarioTXT.btn1Click(Sender: TObject);
begin
  inherited;
  GerarTXTQuebrandoItem(edtCaminhoTXT.Text, edtDiretorioTXT.Text);
  MessageDlg('Novo Arquivo elaborado com sucesso! Itens agora sem repetição.', mtInformation, [mbOk], 0);
end;

procedure TFrmManInventarioTXT.btnCancelarClick(Sender: TObject);
begin
  inherited;
  podeFechar := True;
  Self.Close;
end;

procedure TFrmManInventarioTXT.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  LerArquivoTXT(edtCaminhoTXT.Text, edtDiretorioTXT.Text);
  MessageDlg('Arquivo importado com sucesso!', mtInformation, [mbOk], 0);
end;

procedure TFrmManInventarioTXT.btnQuebrandoClick(Sender: TObject);
begin
  inherited;
  GravarTXT_Tabela(edtCaminhoTXT.Text, edtDiretorioTXT.Text);
  MessageDlg('Tabela gravada com sucesso!', mtInformation, [mbOk], 0);
end;

procedure TFrmManInventarioTXT.FormShow(Sender: TObject);
begin
  inherited;
  LimparCampos;
end;

procedure TFrmManInventarioTXT.GravarTXT_Tabela(CaminhoArq, DiretorioArq: string);
var
  Query                             : TFDQuery;
  VarTXTQuebra, VarTXT              : TextFile;
  Linha, vCodigo, vTeste, vMensagem : string;
  vQtde, vContador                  : Integer;
begin

  Query := TFDQuery.Create(nil);
  Query.Connection  := DMBase.fdconBase;
  Query.Transaction := DMInventario.fdtrnsInventario;

  AssignFile(VarTXT, CaminhoArq);
  Reset(VarTXT);

    while (not eof(VarTXT)) do  // vamos ler até ser Fim de Arquivo.
    begin
      readln(VarTXT, Linha);

      vCodigo   := '';
      vQtde     := 0;
      vTeste    := '';
      vContador := 0;
      vMensagem := '';

      vTeste    :=  Copy(Linha, 1, 5);
      vContador := vContador + 1;

      if (vTeste <> 'teste') then
      begin
        vCodigo := Copy (Linha, 1, Pos ('-', Linha) - 1);              // vamos pegar tudo antes do '-'.
        vQtde   := StrToInt(Copy(Linha , Pos('-', Linha) + 1, Length(Linha)));   // vamos pegar tudo depois do '-'.

        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add(' insert into TB_INVENTARIO_TXT (INVT_EMPRESA, INVT_ID, INVT_PRODUTO, INVT_QTDE) ');
        Query.SQL.Add(' values (:INVT_EMPRESA, :INVT_ID, :INVT_PRODUTO, :INVT_QTDE)                    ');
        Query.ParamByName('INVT_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('INVT_ID').AsInteger     := TGlobal.GetInstance.proximoID('TB_INVENTARIO_TXT');;
        Query.ParamByName('INVT_PRODUTO').AsString := vCodigo;
        Query.ParamByName('INVT_QTDE').AsInteger   := vQtde;
        Query.ExecSQL;

        vMensagem := 'Produto: ' + vCodigo + ' Quantidade: ' + IntToStr(vQtde) + ' Registro: ' + IntToStr(vContador);
        Memo1.Lines.Add(vMensagem);         // vamos mostrar na tela.

      end;

    end;
    FreeAndNil(Query);

    Closefile(VarTXT);    //fecha o handle de arquivo

end;

procedure TFrmManInventarioTXT.IncluirInventarioItem();
var
  Query: TFDQuery;
  vPreco, vValor, vCalculado: Currency;
begin
  // Incluir Produtos no inventário
  Query := TFDQuery.Create(nil);
  Query.Connection := DmBase.fdconBase;
  Query.Transaction := DMInventario.fdtrnsInventario;

  Query.Close;
  Query.SQL.Clear;
  Query.SQL.Add('insert into tb_inventario_item (invi_empresa,             ');
  Query.SQL.Add('                                invi_inventario,          ');
  Query.SQL.Add('                                invi_sequencia,           ');
  Query.SQL.Add('                                invi_produto,             ');
  Query.SQL.Add('                                invi_unidade,             ');
  Query.SQL.Add('                                invi_unitario,            ');
  Query.SQL.Add('                                invi_valor_inventario,    ');
  Query.SQL.Add('                                invi_valor_calculado,     ');
  Query.SQL.Add('                                invi_qtde_inventario,     ');
  Query.SQL.Add('                                invi_qtde_calculado)      ');
  Query.SQL.Add('values (                        :invi_empresa,            ');
  Query.SQL.Add('                                :invi_inventario,         ');
  Query.SQL.Add('                                :invi_sequencia,          ');
  Query.SQL.Add('                                :invi_produto,            ');
  Query.SQL.Add('                                :invi_unidade,            ');
  Query.SQL.Add('                                :invi_unitario,           ');
  Query.SQL.Add('                                :invi_valor_inventario,   ');
  Query.SQL.Add('                                :invi_valor_calculado,    ');
  Query.SQL.Add('                                :invi_qtde_inventario,    ');
  Query.SQL.Add('                                :invi_qtde_calculado)     ');

  Query.ParamByName('invi_empresa').AsInteger           := TGlobal.GetInstance.EmpId;
  Query.ParamByName('invi_inventario').AsInteger        := DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger;
  Query.ParamByName('invi_sequencia').AsInteger         := UClassInventario.SequencialInventarioItem(DMInventario.fdqryTB_INVENTARIOINV_ID.AsInteger);
  Query.ParamByName('invi_produto').AsInteger           := vObjProduto.PrdID;
  Query.ParamByName('invi_unidade').AsString            := vObjProduto.PrdUNVenda; // DMInventario.fdqrySEL_PRODUTOPRD_UN_VENDA.AsString;

  Query.ParamByName('invi_qtde_inventario').AsFloat  := vObjProduto.PrdEstoque;    // DMInventario.fdqrySEL_PRODUTOPRD_ESTOQUE.AsFloat;

  vPreco := 0;
  vValor := 0;
  vCalculado := 0;

  //Se o custo estiver zerado pego 30% do preço de venda
  if not(vObjProduto.PrdPrecoCusto > 0) then
    vPreco := (vObjProduto.PrdPrecoVenda - vObjProduto.PrdPrecoVenda * 0.3)
  else
    vPreco := vObjProduto.PrdPrecoCusto;

  vValor := (vObjProduto.PrdEstoque * vPreco);
  vCalculado := (Query.ParamByName('invi_qtde_calculado').AsFloat * vPreco);

  Query.ParamByName('invi_unitario').AsCurrency         := vPreco;
  Query.ParamByName('invi_valor_inventario').AsCurrency := vValor;
  Query.ParamByName('invi_valor_calculado').AsCurrency  := vCalculado;

  Query.ExecSQL;

  if (DMInventario.fdtrnsInventario.Active) then
    DMInventario.fdtrnsInventario.CommitRetaining;

  Query.Close;
end;

procedure TFrmManInventarioTXT.LerArquivoTXT(CaminhoArq : string; DiretorioArq : string);
var
  Linha, vCodigo, vQtde : string;
  VarTXT, VarTXTErro    : TextFile;
  vInventario           : TParametro;
  vProdutoId            : Integer;

begin
  vInventario.pInteger01 := 0;
  try
    UClassInventario.IniciarCadastro('I', vInventario);
    frmManInventario := TfrmManInventario.Create(nil, 'I', vInventario);

    DMInventario.fdqryTB_INVENTARIOINV_QUAL_ESTOQUE.AsString := 'D';
    DMInventario.fdqryTB_INVENTARIOINV_GERAR_ACERTO.AsString := 'S';
    DMInventario.fdqryTB_INVENTARIOINV_IMPORTAR_ESTOQUE_ATUAL.AsString := 'N';

    AssignFile(VarTXT, CaminhoArq);
    Reset(VarTXT);

    vCaminhoNome := (DiretorioArq + '\ProdutosNaoEncontrados.txt');      //Coloque o endereço a ser salvo
    AssignFile(VarTXTErro, vCaminhoNome);
    Rewrite(VarTXTErro);

    while (not eof(VarTXT)) do  // vamos ler até ser Fim de Arquivo.
    begin
      readln(VarTXT, Linha);
      with FrmManInventarioTXT do
      begin
         Memo1.Lines.Add(Linha); // vamos mostrar na tela.

         vCodigo := Copy (Linha, 1, Pos ('-', Linha) - 1);              // vamos pegar tudo antes do '-'.
         vQtde   := Copy(Linha , Pos('-', Linha) + 1, Length(Linha));   // vamos pegar tudo depois do '-'.

         vobjProdCodBarras := UClassProduto.RetonarProdutoCodBarras(vCodigo);
         try
           if (vobjProdCodBarras.PrdcProduto > 0) then
           begin
             vObjProduto := UClassProduto.RetornarDadosProdutoFrenteFiscal(vobjProdCodBarras.PrdcProduto);
             try
               if (vObjProduto.PrdID > 0) then
               begin
                 vObjProduto.PrdEstoque := StrToCurrDef(vQtde, 0);
                 IncluirInventarioItem;
               end
               else
                 sleep(10);
             finally
               FreeAndNil(vObjProduto);
             end;
           end
           else
           begin
             vObjProduto := UClassProduto.RetornarDadosProdutoFrenteFiscal(StrToIntDef(vCodigo, 0));
             try
               if (vObjProduto.PrdID > 0) then
               begin
                 vObjProduto.PrdEstoque := StrToCurrDef(vQtde, 0);
                 IncluirInventarioItem;
               end
               else

                Writeln(VarTXTErro, 'Produto: ' + vCodigo + ' e quantidade igual a: ' + vQtde + 'não encontrado'); // escreve no arquivo e desce uma linha

             finally
               FreeAndNil(vObjProduto);
             end;
           end;
         finally
           FreeAndNil(vobjProdCodBarras);
         end;
      end;
    end;

    Closefile(VarTXT);        //fecha o handle de arquivo
    Closefile(VarTXTErro);    //fecha o handle de arquivo

    UClassInventario.FinalizarCadastro('CON', 'I');

  finally
    FreeAndNil(frmManInventario);
  end;
end;

procedure TFrmManInventarioTXT.LimparCampos;
begin
   edtDiretorioTXT.Clear;
   edtCaminhoTXT.Clear;
   Memo1.Clear;
end;

procedure TFrmManInventarioTXT.GerarTXTQuebrandoItem(CaminhoArq, DiretorioArq: string);
var
  Query          : TFDQuery;
  VarTXTQuebra   : TextFile;
  Linha, vCodigo : string;
  vQtde          : integer;

begin
  Query := TFDQuery.Create(nil);
  Query.Connection  := DMBase.fdconBase;
  Query.Transaction := DMInventario.fdtrnsInventario;

  AssignFile(VarTXTQuebra, CaminhoArq);
  Reset(VarTXTQuebra);

  vCaminhoNome := (DiretorioArq + '\ProdutosSemRepetir.txt');      //Coloque o endereço a ser salvo
  AssignFile(VarTXTQuebra, vCaminhoNome);
  Rewrite(VarTXTQuebra);

  //readln(VarTXTQuebra, Linha);

  Query.Close;
  Query.SQL.Clear;
  Query.SQL.Add(' select tb_inventario_txt.invt_produto,         ');
  Query.SQL.Add('  sum(tb_inventario_txt.invt_qtde) as invt_qtde ');
  Query.SQL.Add('  from tb_inventario_txt                        ');
  Query.SQL.Add('  group by tb_inventario_txt.invt_produto       ');
  Query.Open();

  while not Query.Eof do
  begin
    vCodigo := Query.FieldByName('invt_produto').AsString;
    vQtde   := Query.FieldByName('invt_qtde').AsInteger;

    Writeln(VarTXTQuebra, vCodigo + '-' + IntToStr(vQtde)); // escreve no arquivo e desce uma linha

    Query.Next;
  end;

  Query.Close;

  Closefile(VarTXTQuebra);    //fecha o handle de arquivo

end;

procedure TFrmManInventarioTXT.SpeedButton2Click(Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    edtDiretorioTXT.Text :=  JvSelectDirectory1.Directory;
end;

procedure TFrmManInventarioTXT.SpeedButton1Click(Sender: TObject);
begin
  inherited;
  if dlg1.Execute then
     begin
        if dlg1.FileName <> '' then
           begin
              edtCaminhoTXT.Text := dlg1.FileName;
           end;
     end;
end;

end.

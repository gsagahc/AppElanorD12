unit URepositoryPedidos;

interface
 Uses
   URepository, IBX.IBQuery,DB, System.Classes,System.SysUtils,DBClient ;

Type
{ Repository }
  TRepositoryPedidos = class(TRepository)
    private
    public
    procedure gravarItensPedido(CDSItens:TClientDataSet);
    function retornaIdPedido:Integer;
    function retornaNumeroNovoPedido:String;
    procedure gravarPedido;

  end;

implementation
  Uses uMensagens;

{ TRepositoryPedidos}

procedure TRepositoryPedidos.gravarItensPedido(CDSItens: TClientDataSet);
var IBQueryResult:TIBQuery;
begin
  try
    IBQueryResult:=TIBQuery.Create(nil);
    IBQueryResult.BufferChunks:=10000;
    IBQueryResult.FetchAll;
    IBQueryResult.Database:=Self.Database;
    IBQueryResult.SQL.Clear;
    IBQueryResult.SQL.Add('INSERT INTO tb_itenspedido  '+
                                                    '(id_produto,  '+
                                                    'tbitped_quant,  '+
                                                    'tbitped_valuni,  '+
                                                    'tbitped_valtot,  '+
                                                    'id_pedido,  '+
                                                    'tbitped_unidade)  '+

                                       ' VALUES      (:ID_PRODUTO,  '+
                                                     ':TBITPED_QUANT,  '+
                                                     ':TBITPED_VALUNI,  '+
                                                     ':TBITPED_VALTOT,  '+
                                                     ':ID_PEDIDO,  '+
                                                     ':TBITPED_UNIDADE) ');

    CDSItens.First;
    while not CDSItens.Eof do
    begin
      IBQueryResult.ParamByName('ID_PEDIDO').AsInteger:=CDSItens.FieldByName('ID_PEDIDO').AsInteger;
      IBQueryResult.ParamByName('ID_PRODUTO').AsInteger:=CDSItens.FieldByName('ID_PRODUTO').AsInteger;
      IBQueryResult.ParamByName('TBITPED_QUANT').AsFloat:=CDSItens.FieldByName('TBITPED_QUANT').AsFloat;
      IBQueryResult.ParamByName('TBITPED_VALUNI').AsCurrency:=CDSItens.FieldByName('TBITPED_VALUNI').AsCurrency;
      IBQueryResult.ParamByName('TBITPED_VALTOT').AsCurrency:=CDSItens.FieldByName('TBITPED_VALTOT').AsCurrency;
      IBQueryResult.ParamByName('TBITPED_UNIDADE').AsString:=CDSItens.FieldByName('TBITPED_UNIDADE').AsString;
      IBQueryResult.ExecSQL;
      CDSItens.Next;
    end;

  except
    on E: EDatabaseError do
    begin
      tFrmMensagens.Mensagem('Erro ao gravar itens do pedido.unit:URepositoryPedidos, Metodo:gravarItensPedido','E',[mbOK], E.Message);

    end;
  end;
end;

procedure TRepositoryPedidos.gravarPedido;
var IBQueryResult:TIBQuery;
begin
  try
    IBQueryResult:=TIBQuery.Create(nil);
    IBQueryResult.BufferChunks:=10000;
    IBQueryResult.FetchAll;
    IBQueryResult.Database:=Self.Database;
    IBQueryResult.SQL.Clear;
    IBQueryResult.SQL.Add('INSERT INTO TB_PEDIDOS  '+
                                               ' (ID_PEDIDO, '+
                                               ' TBPED_DATA, '+
                                               '  ID_CLIENTE, '+
                                               '  TBPED_NOME,  '+
                                               '  TBPED_ENDERECO, '+
                                               '  TBPED_CIDADE,  '+
                                               '  TBPED_TELEFONE, '+
                                               '  ID_PRAZO, '+
                                               '  TBPED_VALTOTAL, '+
                                               '  TBPED_VENC01, '+
                                               '  TBPED_VENC02, '+
                                               '  TBPED_VENC03, '+
                                               '  ID_USUARIO, '+
                                               '  TBPED_BAIRRO, '+
                                               '  TBPED_CNPJ,  '+
                                               '  TBPED_NUMPED,  '+
                                               '  TBPED_ESTADO, '+
                                               '  TBPED_CEP,  '+
                                               '  TBPED_CANCELADO, '+
                                               '  TBPED_MOTIVOCANCEL, '+
                                               '  OBS, '+
                                               '  TBPED_BOLETO, '+
                                               '  TBPED_VENC04) '+
                                   ' VALUES      (:ID_PEDIDO, '+
                                               '  :TBPED_DATA, '+
                                               '  :ID_CLIENTE,  '+
                                               '  :TBPED_NOME, '+
                                               '  :TBPED_ENDERECO, '+
                                               '  :TBPED_CIDADE, '+
                                               '  :TBPED_TELEFONE, '+
                                               '  :ID_PRAZO, '+
                                               '  :TBPED_VALTOTAL, '+
                                               '  :TBPED_VENC01, '+
                                               '  :TBPED_VENC02,  '+
                                               '  :TBPED_VENC03,  '+
                                               '  :ID_USUARIO,  '+
                                               '  :TBPED_BAIRRO, '+
                                               '  :TBPED_CNPJ, '+
                                               '  :TBPED_NUMPED, '+
                                               '  :TBPED_ESTADO,  '+
                                               '  :TBPED_CEP,  '+
                                               '  :TBPED_CANCELADO, '+
                                               '  :TBPED_MOTIVOCANCEL, '+
                                               '  :OBS, '+
                                               '  :TBPED_BOLETO, '+
                                               '  :TBPED_VENC04) ');


    

  except
    on E: EDatabaseError do
    begin
      tFrmMensagens.Mensagem('Erro ao gravar itens do pedido.unit:URepositoryPedidos, Metodo:gravarItensPedido','E',[mbOK], E.Message);

    end;
  end;

end;

function TRepositoryPedidos.retornaIdPedido: Integer;
var IBQueryResult:TIBQuery;
begin
  IBQueryResult:=TIBQuery.Create(nil);
  IBQueryResult.BufferChunks:=10000;
  IBQueryResult.FetchAll;
  IBQueryResult.Database:=Self.Database;
  IBQueryResult.SQL.Clear;
  IBQueryResult.SQL.Add('SELECT NEXT VALUE FOR GEN_TB_ITENSPEDIDO_ID AS ID FROM RDB$DATABASE  ');
  IBQueryResult.Open;
  if not IBQueryResult.IsEmpty then
    Result:=IBQueryResult.FieldByName('ID').AsInteger
  Else
    Result:=0;
end;

function TRepositoryPedidos.retornaNumeroNovoPedido: String;
var IBQueryResult:TIBQuery;
    NumPed:Integer;
    StrNumPed:String;
    Tamanho:Integer;
Const ZEROS ='00000';
begin
  IBQueryResult:=TIBQuery.Create(nil);
  IBQueryResult.BufferChunks:=10000;
  IBQueryResult.FetchAll;
  IBQueryResult.Database:=Self.Database;
  IBQueryResult.SQL.Clear;
  IBQueryResult.SQL.Add('SELECT NUMPED FROM TB_NUMPED');
  IBQueryResult.Open;
  NumPed:=  IBQueryResult.FieldByName('NUMPED').AsInteger;
  StrNumPed := IBQueryResult.FieldByName('NUMPED').AsString;
  Tamanho:= Length (StrNumPed);
  StrNumPed:= 'DO' +Copy (ZEROS, Tamanho, Length(ZEROS))+StrNumPed;
  IBQueryResult.Close;
  IBQueryResult.Sql.Clear;
  IBQueryResult.Sql.Add('UPDATE TB_NUMPED '+
                    ' SET NUMPED='+IntTosTr(NumPed+1) +
                    ' WHERE NUMPED=:pNumero');
  IBQueryResult.ParamByName('pNumero').AsString:=IntToStr(NumPed);
  IBQueryResult.ExecSQL;
  Result:=StrNumPed;
end;

end.

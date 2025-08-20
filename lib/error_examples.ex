defmodule ErrorExamples do
  @moduledoc """
  Módulo contendo exemplos de diferentes tipos de erros
  para demonstrar como o compilador Elixir os detecta e reporta.
  """

  # ERRO LÉXICO - Caractere inválido
  # def invalid_char@name, do: :ok

  # ERRO SINTÁTICO - Parênteses não balanceados
  # def unbalanced_parens(a, b do
  #   a + b
  # end

  # ERRO SINTÁTICO - Missing 'do'
  # def missing_do(x)
  #   x * 2
  # end

  # ERRO SEMÂNTICO - Variável não definida
  def undefined_variable do
    # IO.puts(nonexistent_var)
    :ok
  end

  # ERRO SEMÂNTICO - Variável fora de escopo
  def variable_out_of_scope do
    if true do
      x = 42
    end
    # IO.puts(x)
    :ok
  end

  # ERRO SEMÂNTICO - Pattern matching inválido
  def invalid_pattern_match do
    # {a, b} + c = {1, 2}  # Descomente para ver erro semântico
    :ok
  end

  # ERRO SEMÂNTICO - Função não permitida em guard
  def invalid_guard_function(x) when is_binary(x) do  # OK
    x
  end

  # def invalid_guard_io(x) when IO.puts(x) do
  #   x
  # end

  # ERRO SEMÂNTICO - Chamada de função privada
  defp private_function, do: :private

  def call_private_externally do
    # ErrorExamples.private_function()
    :ok
  end

  # ERRO SEMÂNTICO - Variável não utilizada (warning)
  def unused_variable do
    unused = 42  # Warning: variable is unused
    :ok
  end

  # ERRO SEMÂNTICO - Pattern matching inalcançável
  def unreachable_pattern(x) do
    case x do
      _ -> :catch_all
      1 -> :one  # Warning: unreachable pattern
    end
  end

  # ERRO DE TIPO - Guard com tipo incorreto
  def type_error_in_guard(x) when is_binary(x) and x > 10 do  # x não pode ser comparado se é binary
    x
  end
end

defmodule Calculations.RandomProbs.CountFullLines do
  # given a grid
  # count how many lines are full with 1s
  # count how many columns are full with 1s
  # grid = [[1,1,1], [1,0,1], [1,1,1]]
  # output = {2,2}, {qtde_rows, qtde_cols}

  # 1- preciso percorrer o grid
  # 2- preciso manter a contagem caso a linha ou a coluna seja apenas 1
  # tem cara de reduce, com acc
  # preciso saber do grid a posicao a linha e a coluna

  # se para percorrer o grid e contar eu preciso de Enum.reduce
  # como faco para saber que a linha e a coluna chegou ao fim?
  # sera que preciso disso? por ex.
  # primeira iteracao vai ser na linha zero. a iteracao ira ocorrer ate o final da linha/lista quando a linha chegar na posicao Rx eu considero ou nao que a linha eh full se for adiciono ao acc se nao for pulo para a proxima
  # vamos comecar pela linha que parece ser mais facil

  # se fosse apenas 1 lista eu compararia se cada h eh 1 ate tl for []
  # sera que consigo fazer isso x vezes ate o fim da linha? 
  def solution(grid) do
    f_rows = counting_fully(grid)
    f_cols = counting_fully(transpose(grid))

    {f_rows, f_cols}
  end
  

  def counting_fully(grid) do
    # acho que n preciso disso mas vamos manter por enquanto
    qt_rows = length(grid)

    # aqui vou fazer somente para linhas
    # acc guarda a quantidade de linhas que somente contem 1
    Enum.reduce(grid, 0, fn rows, acc ->
      r =
        Enum.reduce(rows, 0, fn
          1, acc2 -> acc2 + 1
          0, acc2 -> acc2
        end)

      if r == qt_rows do
        acc + 1
      else
        acc
      end
    end)
  end

  def transpose(grid) do
    n_cols = length(hd(grid))
    empty_cols = for _ <- 1..n_cols, do: []

    Enum.reduce(grid, empty_cols, fn row, acc_cols ->
      Enum.reduce(Enum.with_index(row), acc_cols, fn {val, idx}, acc ->
        List.update_at(acc, idx, fn col -> col ++ [val] end)
      end)
    end)
  end
end

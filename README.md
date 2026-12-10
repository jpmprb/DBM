# DBM: exemplos de redes de Petri para o Renew 5.0

Modelos para o Renew 5.0 e exemplos de redes que usam código Java externo. A pasta `renew5.0` contém a distribuição do Renew 5.0, que exige Java 17 ou superior.

## Pastas

- `renew`: redes de alto nível pc1 a pc6 (produtores e consumidores).
- `renew-slides2`: redes PC1 a PC9 (produtores e consumidores, das redes Lugar/Transição às redes coloridas).
- `renew-with-external-code-examples`: quatro exemplos de redes que usam código Java externo.
  - `01-cal-external-calculator`: uma transição chama um método estático de uma classe Java.
  - `02-weather-simple`: uma rede cria um objeto Java, que entrega dados a outra rede através de uma classe gerada a partir de um stub.
  - `03-weather-example`: como o 02, com dados meteorológicos reais de api.open-meteo.com.
  - `04-weather-example-cities`: como o 03, para várias cidades.
- `scripts`: scripts para gerar as classes dos stubs, compilar o código Java e abrir o Renew com o código externo.
- `renew5.0`: a distribuição do Renew 5.0 (licença em `renew5.0/doc/LICENSE`).

## Abrir as redes com um duplo clique

Cada pasta com redes (`renew`, `renew-slides2` e as quatro pastas de exemplos) tem dois ficheiros que abrem o Renew 5.0 com todas as redes `.rnw` dessa pasta:

- `abrir-no-renew-mac.command`, para macOS: duplo clique no Finder. Abre uma janela do Terminal, que fica aberta enquanto o Renew estiver em execução e mostra as mensagens de erro, se as houver.
- `abrir-no-renew-windows.bat`, para Windows: duplo clique no Explorador de Ficheiros. Abre uma janela da linha de comandos, com o mesmo comportamento.

Em Linux, o ficheiro para macOS executa-se no terminal, dentro da pasta, com `bash abrir-no-renew-mac.command`.

Os dois ficheiros procuram a raiz do repositório subindo a partir da pasta onde estão e chamam o script `renew-ext` (macOS e Linux) ou `renew-ext-powershell.ps1` (Windows) da pasta `scripts`. A pasta e os ficheiros `.jar` que ela contém ficam no classpath do simulador, tal como na execução a partir do terminal descrita abaixo.

Os exemplos já incluem as classes Java compiladas para Java 17. Se o código Java ou os ficheiros `.stub` forem alterados, é preciso compilar de novo com o script `all` (ver a secção seguinte) antes de abrir as redes com o duplo clique.

Na primeira utilização:

- macOS: se o ficheiro não tiver permissão de execução, corre-se uma vez no Terminal, dentro da pasta, `chmod +x abrir-no-renew-mac.command`. Se o macOS bloquear o ficheiro por ter sido descarregado da Internet, corre-se uma vez `xattr -dr com.apple.quarantine` seguido do caminho da pasta do repositório. Clonar o repositório com `git clone` evita as duas situações.
- Windows: o Windows pode mostrar um aviso de segurança para ficheiros descarregados da Internet. Nesse caso, escolhe-se "Mais informações" e depois "Executar mesmo assim".

## Executar a partir do terminal

Dentro da pasta do exemplo:

```
cd renew-with-external-code-examples/01-cal-external-calculator
../../scripts/renew-ext
```

O `renew-ext` abre o Renew com todas as redes `.rnw` da pasta e põe no classpath do simulador a pasta do exemplo e os ficheiros `.jar` que ela contém.

Para gerar as classes dos stubs, compilar o código Java e abrir o Renew de uma só vez:

```
../../scripts/all
```

O script `all` usa a shell zsh. Em Linux, se a zsh não estiver instalada, executa-se `bash ../../scripts/all`, ou os três passos em separado: `../../scripts/compilestub`, `../../scripts/jcompile` e `../../scripts/renew-ext`.

No Windows usam-se as versões PowerShell, por exemplo:

```
..\..\scripts\all-powershell.ps1
```

Se o PowerShell recusar executar o script:

```
powershell -ExecutionPolicy Bypass -File ..\..\scripts\all-powershell.ps1
```

## Scripts

- `compilestub`: gera as classes Java dos ficheiros `.stub` da pasta, com o compilador de stubs do Renew (`de.renew.call.StubCompiler`).
- `jcompile`: compila os ficheiros `.java` da pasta e das subpastas, com as bibliotecas do Renew e os `.jar` da pasta no classpath. Coloca as classes na pasta onde é chamado, respeitando os pacotes (por exemplo `pt/ipbeja/weather/WeatherDataReader.class`). É aí que o `renew-ext` as procura.
- `renew-ext`: abre o Renew, como descrito acima.
- `all`: executa `compilestub`, `jcompile` e `renew-ext`.

Todos os scripts assumem que a pasta `renew5.0` está ao lado da pasta `scripts`.

## Notas

- As classes geradas a partir dos ficheiros `.stub` dependem da versão do Renew. Depois de mudar de versão é preciso voltar a correr `../../scripts/compilestub` e `../../scripts/jcompile` (ou `../../scripts/all`).
- Nos exemplos 03 e 04, o ficheiro `WeatherNetClass.stub` declara o pacote `pt.ipbeja.weather` e a classe `WeatherNetClass.java` é gerada na pasta do exemplo. A pasta `weather-example/src` contém apenas o `WeatherDataReader.java`.
- No exemplo 03, o método `receiveData` do stub recebe um `java.util.Map`, que é o tipo enviado pelo `WeatherDataReader`.
- Os exemplos 03 e 04 precisam de acesso à Internet (api.open-meteo.com) para obter dados meteorológicos reais.

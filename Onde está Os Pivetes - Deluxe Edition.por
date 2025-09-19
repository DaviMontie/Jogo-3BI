programa
{
	inclua biblioteca Tipos --> p
	inclua biblioteca Sons --> s
	inclua biblioteca Util --> u
	inclua biblioteca Texto --> o
	inclua biblioteca Arquivos --> a
	inclua biblioteca Teclado --> t
	inclua biblioteca Graficos --> g


	inteiro Fala = 0
	
	cadeia Palavras[] = {"Foz do Iguaçu","Curitiba","São Paulo","Campo Grande","Rio de Janeiro","Goiânia","Porto Alegre","Porto Velho","Fortaleza","Salvador"}
	inteiro mapas[10][5] = {
          {2, 4, 7, 0, 0},   // Foz do Iguaçu
          {1, 3, 4, 7, 0},   // Curitiba
          {2, 5, 6, 0, 0},   // São Paulo
          {1, 3, 2, 6, 8},   // Campo Grande
          {3, 6, 10, 0, 0},  // Rio de Janeiro
          {4, 5, 8, 9, 10},  // Goiânia
          {1, 2, 3, 0, 0},   // Porto Alegre
          {4, 6, 10, 9, 0},  // Porto Velho
          {6, 10, 8, 0, 0},  // Fortaleza
          {5, 6, 8, 9, 0}    // Salvador
     }

	inteiro cidadeAtual = 1
	inteiro cidadeAnterior = 1
	inteiro progresso = 0
	logico erro = falso

	inteiro controlador = 0
	
	inteiro locais[3] = {0,0,0}
	inteiro perguntas[3] = {0,0,0}
	inteiro pergtDeSuspeito = 1
	logico Questionado = falso

	
	inteiro mapaAtual = 0


	inteiro Horario[3] = {8,0,1}
	
	inteiro textoControle = 0, somControle = 1

	inteiro Imagem1 = 0,Imagem2 = 0, som = 0

	inteiro objetivo[6] = {0,0,0,0,0,0}

	inteiro pont = 0, obv = 0, roda = 0
	logico Cadeado = falso

	cadeia nomeO = ""
	inteiro savelinha = 0
	logico sair = falso

	cadeia suspeito = ""

	
	cadeia pasta = "/media/ifpr/DD65-1C2C/TrabDavi/"


	inteiro Caso = 0

	logico SemLogin = falso
	
	funcao inicio()
	{
		Fala = a.abrir_arquivo("Controle.txt", 1)
		a.escrever_linha("Som"+somControle, Fala)
		NvMusica()
		Objetivo()
		//Fala = a.abrir_arquivo("Falas.txt", 0)
		Imagem2 = g.carregar_imagem(pasta+"/Assets/Monitor2.png")
		Imagem2 = g.redimensionar_imagem(Imagem2, 1700, 1100, verdadeiro)
		g.iniciar_modo_grafico(verdadeiro)
		g.definir_dimensoes_janela(1000, 700)
		
		//Imagem1 = g.carregar_imagem(pasta+"/Assets/AppFt.png")
	//	g.definir_icone_janela(Imagem1)
		//g.ocultar_borda_janela()
	//	g.liberar_imagem(Imagem1)
		
		Imagem1 = g.carregar_imagem(pasta+"/Assets/logo.png")
		Imagem1 = g.redimensionar_imagem(Imagem1, 300, 300, verdadeiro)

		
		g.definir_titulo_janela("Onde está os pivetes - Deluxe Edition")
		g.renderizar()
		logico menu = verdadeiro, jogo = verdadeiro
		
		enquanto(menu){
			fundo()
			se(t.tecla_pressionada(t.TECLA_ENTER)){
				menu = falso
				se(t.tecla_pressionada(t.TECLA_D)){
						SemLogin = verdadeiro
					}
				}
			senao{
				g.definir_estilo_texto(verdadeiro, verdadeiro, falso)
				g.desenhar_texto(350, 130, "Bem-Vindo ao FBI")
				g.desenhar_imagem(330, 200, Imagem1)
				g.definir_tamanho_texto(30.0)
				g.desenhar_texto(340,600,"[Enter]- Para Logar")
				g.definir_estilo_texto(falso, falso, falso)
				se(t.tecla_pressionada(t.TECLA_D)){
					Objetivo()
				}
			}
			g.renderizar()
			Musica()
		}
		g.liberar_imagem(Imagem1)
		limpa()
		se(nao SemLogin){
			g.definir_estilo_texto(verdadeiro, falso, falso)
			escritaTela("Se indentifique-se Agente",300,350,30.0,1)
			g.definir_estilo_texto(falso, falso, falso)
			escreva("=====================\n\nDigite seu nome:")
			leia(nomeO)

			Fala = a.abrir_arquivo("Save.txt", 0)
			enquanto(nao sair){
				vereficar()
			}

			g.definir_tamanho_texto(30.0)
			g.definir_fonte_texto("Times New Roman")
			fundo()
			g.desenhar_texto(350,350,"registro encontrado")
			g.renderizar()
			u.aguarde(2000)
			fundo()
			desenho("Inicio1")
        		g.desenhar_texto(280,200,LinhaArquivo("Save.txt",savelinha)) 
       	 	g.desenhar_texto( 280,300,o.extrair_subtexto(LinhaArquivo("Save.txt",savelinha + 1),o.numero_caracteres(nomeO),o.numero_caracteres(LinhaArquivo("Save.txt",savelinha + 1))))
       		g.desenhar_texto(280,400,o.extrair_subtexto(LinhaArquivo("Save.txt",savelinha + 2),o.numero_caracteres(nomeO),o.numero_caracteres(LinhaArquivo("Save.txt",savelinha + 2)) - 1))
       		g.renderizar()
			u.aguarde(4000)
		}
		senao{
			Fala = a.abrir_arquivo("Falas.txt", 0)
		}

		fundo()
		
		Caso = u.sorteia(0,3)
		suspeito = PesquisarArquivo("Falas.txt","Pessoas",u.sorteia(1,10))
		
		g.desenhar_texto(100,100,"Passando Informações")
		g.definir_tamanho_texto(50.0)
		g.desenhar_texto(240,330,"Caso: "+u.sorteia(0,99999)+"-FOZ-"+Caso)
		g.definir_tamanho_texto(30.0)
		g.definir_estilo_texto(verdadeiro, verdadeiro, falso)
		g.desenhar_texto(350,550,"[Enter]/Aceitar")
		g.definir_estilo_texto(falso, falso, falso)
		g.renderizar()
		
		limpa()
		
		
		inteiro repeticao = 1
		cadeia LinhaCaso = PesquisarArquivo("Casos.txt","Intro"+Caso,repeticao)
		enquanto(LinhaCaso != "fim"){
			repeticao++
			escrita(LinhaCaso)
			Delay(t.TECLA_ESPACO,1)
			LinhaCaso = PesquisarArquivo("Casos.txt","Intro"+Caso,repeticao)
		}
		Delay(t.TECLA_ENTER,2)
		Locais()
		enquanto(jogo){
			     se(t.tecla_pressionada(t.TECLA_ESC)){
				    jogo = falso
			     }
			     escolha(mapaAtual){
				caso 0:
					controle()
					Musica()
					fundo()
					g.definir_tamanho_texto(30.0)
					g.desenhar_texto(390,200," Aba Principal")
					g.desenhar_texto(90,90,"Horas: "+Horario[0]+":"+Horario[1]+" || Dia: "+Horario[2])
					g.definir_tamanho_texto(20.0)
					g.desenhar_texto(200,350," 1 - viajar || 2 - investigar || 3 - Pensar || 4 - Banco De Dados")
					g.desenhar_texto(450,500," 5 - Help ")
					g.renderizar()
				
				pare
				caso 1:
					Viagem()
				pare
				caso 2:
					Questionar()
				pare
				caso 3:
					Pensar()
				pare
				caso 4:
					BancoDeDados()
				pare
				caso 5:
					cadeado()
				pare
				caso 6:
					fim()
					jogo = falso
				pare
				caso 7:
					Derrota()
					jogo = falso
				pare
				caso 8:
					help()
				pare
			}
		}
	}
	funcao Objetivo(){
		limpa()
		inteiro passado = 1
		para(inteiro i = 0; i < 6; i++){
			logico repete = verdadeiro
			faca{
				inteiro teste = 0
			     teste = u.sorteia(1, 10)
			     para(inteiro n = 0; n < 5;n++){
			     	se(teste == mapas[passado-1][n] e teste != passado){
			     		objetivo[i] = mapas[passado-1][n]
			     		passado = objetivo[i]
			     		escreva(objetivo[i])
			     		repete = falso
				     }
			     }
			}enquanto(repete)
		}
	}
	funcao vereficar(){
        a.fechar_arquivo(Fala)
        Fala = a.abrir_arquivo("Save.txt", 0)
        cadeia linha = ""
        logico repita = verdadeiro
        savelinha = 0
        escritaTela("analisando...",380,350,30.0,1)
        u.aguarde(1500)
        limpa()
        enquanto (repita){
            savelinha++
            linha = LinhaArquivo("Save.txt",savelinha)
            se (linha == "Nome:" + nomeO){
                repita = falso
                sair = verdadeiro
                saveAlterar(1)
            }
            se (a.fim_arquivo(Fala)){
                criar()
                pare
            }
        }
    }
	funcao criar(){
        a.fechar_arquivo(Fala)
        Fala = a.abrir_arquivo("Save.txt", 2)
        
        escritaTela("Vemos q n temos seu registro aq",280,350,30.0,1)
        u.aguarde(1500)
        g.definir_tamanho_texto(30.0)
        g.definir_fonte_texto("Times New Roman")
        fundo()
        g.desenhar_texto(280,350,"Mas q n seja por isso")
        a.escrever_linha("Nome:" + nomeO, Fala)
        a.escrever_linha(nomeO + "|| vezesLogado = 0", Fala)
        a.escrever_linha(nomeO + "|| Nivel = 0", Fala)
        g.renderizar()
        u.aguarde(2000)
        fundo()
        g.desenhar_texto(350,350,"Registro criado!\n")
        g.desenhar_texto(350,500,"Agora tentaremos dnv \n")
        g.renderizar()
        u.aguarde(2000)
        limpa()
        saveAlterar(2)
    }
	funcao saveAlterar(inteiro tipo){
        se (tipo == 1){
            cadeia linha2 = LinhaArquivo("Save.txt",savelinha + 1)
            inteiro logado = p.cadeia_para_inteiro(o.extrair_subtexto(linha2, o.numero_caracteres(nomeO)+17, o.numero_caracteres(linha2)), 10)
            inteiro novo = logado + 1

            cadeia nova1 = "Nome:" + nomeO
            cadeia nova2 = nomeO + "|| vezesLogado = " + p.inteiro_para_cadeia(novo, 10)
            cadeia nova3 = LinhaArquivo("Save.txt",savelinha + 2)

           
            a.fechar_arquivo(Fala)
            regravar_tres_linhas("Save.txt", savelinha, nova1, nova2, nova3)
            
            Fala = a.abrir_arquivo("Save.txt", 0)
        }

        se (tipo == 2){
            cadeia linha3 = LinhaArquivo("Save.txt",savelinha + 2)
            caracter c = o.obter_caracter(linha3, o.numero_caracteres(linha3) - 1)
            inteiro nivel = p.caracter_para_inteiro(c)

            cadeia rotulo = ""
            escolha (nivel) {
                caso 0: 
                	rotulo = "Novato1"        
                	pare
                caso 1: 
                	rotulo = "Aprendiz2"      
                	pare
                caso 2: 
                	rotulo = "Intermediario3" 
                	pare
                caso 3: 
                	rotulo = "Avançado4"      
                	pare
                caso 4: 
                	rotulo = "Mestre5"        
                	pare
                caso 5: 
                	rotulo = "Lenda5"         
      			pare
            }

            cadeia nova1 = "Nome:" + nomeO
            cadeia nova2 = LinhaArquivo("Save.txt",savelinha + 1)
            cadeia nova3 = nomeO + "|| Nivel = " + rotulo

            a.fechar_arquivo(Fala)
            regravar_tres_linhas("Save.txt", savelinha, nova1, nova2, nova3)
            Fala = a.abrir_arquivo("Save.txt", 0)
        }
    }
	funcao regravar_tres_linhas(cadeia caminho, inteiro saveLinha, cadeia linha1, cadeia linha2, cadeia linha3)
    {
        inteiro Original  = a.abrir_arquivo(caminho, a.MODO_LEITURA)
        inteiro Copia = a.abrir_arquivo("Save.tmp", a.MODO_ESCRITA)

        inteiro i = 1
        cadeia Linha = ""

        enquanto (nao a.fim_arquivo(Original))
        {
            Linha = a.ler_linha(Original)
            se (a.fim_arquivo(Original) e o.numero_caracteres(Linha) == 0) { pare }

            se (i == saveLinha)
            {

                a.escrever_linha(linha1, Copia)


                Linha = a.ler_linha(Original)
                Linha = a.ler_linha(Original)

                a.escrever_linha(linha2, Copia)
                a.escrever_linha(linha3, Copia)

                i = i + 3
            }
            senao
            {
                a.escrever_linha(Linha, Copia)
                i = i + 1
            }
        }

        a.fechar_arquivo(Original)
        a.fechar_arquivo(Copia)

        inteiro fr = a.abrir_arquivo("Save.tmp", a.MODO_LEITURA)
        inteiro fw = a.abrir_arquivo(caminho, a.MODO_ESCRITA)

        enquanto (nao a.fim_arquivo(fr))
        {
            cadeia L = a.ler_linha(fr)
            se (a.fim_arquivo(fr) e o.numero_caracteres(L) == 0) { pare }
            a.escrever_linha(L, fw)
        }

        a.fechar_arquivo(fr)
        a.fechar_arquivo(fw)
    }
	funcao controle(){
		se(t.tecla_pressionada(t.TECLA_1)){
			se(Questionado){
				Delay(t.TECLA_1,1)
			     mapaAtual = 1
			}
			senao{
				fundo()
				g.desenhar_texto(150, 350, "Vc precisa questionar pelo menos 1 pessoa")
				g.renderizar()
				u.aguarde(2000)
			}
		}
		se(t.tecla_pressionada(t.TECLA_2)){
			Delay(t.TECLA_2,1)
			mapaAtual = 2
		}
		se(t.tecla_pressionada(t.TECLA_3)){
			Delay(t.TECLA_3,1)
			mapaAtual = 3
			Imagem1 = g.carregar_imagem(pasta+"pensando.png")
			Imagem1 = g.redimensionar_imagem(Imagem1, 800, 500, falso)
		}
		se(t.tecla_pressionada(t.TECLA_4)){
			Delay(t.TECLA_4,1)
			mapaAtual = 4
			controlador = 1
			g.liberar_imagem(Imagem1)
			Imagem1 = g.carregar_imagem(pasta+"/Assets/BancoDeDados.png")
		}
		se(t.tecla_pressionada(t.TECLA_5)){
			Delay(t.TECLA_5,1)
			mapaAtual = 8
		}
		se(t.tecla_pressionada(t.TECLA_R)){
			Delay(t.TECLA_R,1)
			horario(1)
			
		}
		se(t.tecla_pressionada(t.TECLA_T)){
			Delay(t.TECLA_T,1)
			horario(2)
		}
		se(t.tecla_pressionada(t.TECLA_Y)){
			Delay(t.TECLA_Y,1)
			horario(10)
		}
		se(t.tecla_pressionada(t.TECLA_G)){
			cidadeAtual = objetivo[progresso]
			escreva("\n"+progresso + " "+ objetivo[progresso] + " " + cidadeAtual)
			progresso++
			cidadeAnterior = cidadeAtual
			erro = falso
			
			Delay(t.TECLA_G,1)
			se(progresso != 6){
			mapaAtual = 0
			}
			senao{
				mapaAtual = 5
				escritaTela("Meus Parabens, vc achou a mansão do suspeito",200,350,30.0,1)
				escritaTela("Porém agr vc deve abrir o cadeado dele",250,350,30.0,1)
				
				Cadeado = verdadeiro
			}
		}
		se(t.tecla_pressionada(t.TECLA_H)){
			Delay(t.TECLA_H,1)
			mapaAtual = 6
		}
		se(t.tecla_pressionada(t.TECLA_J)){
			Delay(t.TECLA_J,1)
			mapaAtual = 7
		}
		se(t.tecla_pressionada(t.TECLA_K)){
			Delay(t.TECLA_K,1)
			creditos()
		}
		Musica()
	}
	funcao Delay(inteiro tecla, inteiro tipo){
		se(tipo == 1){
			logico delay = falso
		     enquanto(t.tecla_pressionada(tecla)){
				delay = verdadeiro
			}
		}
		senao se(tipo == 2){
			logico delay = falso
		     enquanto(nao t.tecla_pressionada(tecla)){
				delay = verdadeiro
			}
		}
	}
	funcao fundo(){
		limpa()
		g.definir_cor(g.COR_BRANCO)
		g.limpar()
		g.definir_cor(g.COR_BRANCO)
		g.desenhar_imagem(-350, -120, Imagem2)
	}
	funcao Viagem(){
		fundo()
		Imagem1 = g.carregar_imagem(pasta+"/Mapas/Mapas/"+cidadeAtual+".png")
		//Imagem1 = g.transformar_porcao_imagem(Imagem1, 300, 0, 500, 500, falso, falso, 0, 0)
		g.desenhar_imagem(150, 200, Imagem1)
		escreva("Voce esta em "+Palavras[cidadeAtual-1],"\n\n")
		se(nao erro){
			escreva("Voce pode ir para","\n\n")
			para(inteiro i = 0; i < 5; i++){
		     	se(mapas[cidadeAtual-1][i] != 0){
		     		escreva((i+1)+"-"+Palavras[mapas[cidadeAtual-1][i]-1],"\n")
		     	}
		     }
		}
		senao{
			escreva("Voce DEVE voltar para","\n")
			escreva(1+"-"+Palavras[cidadeAnterior-1])
		}
		
		logico Selecionando = verdadeiro
		g.renderizar()
		faca{
			inteiro tecla = 0
			tecla = t.ler_tecla()
			se(tecla >= 49 e tecla <= 53){
				Locais()
				tecla -= 49
				se(mapas[cidadeAtual-1][tecla] != 0 e (nao erro)){
					cidadeAtual = mapas[cidadeAtual-1][tecla]
					Selecionando = falso
					se(objetivo[progresso] == cidadeAtual){
						escreva("\nboa cachorao")
						progresso++
						cidadeAnterior = cidadeAtual
						erro = falso
					}
					senao{
						erro = verdadeiro
					}
					Questionado = falso
				}
				senao se(tecla == 0){
					cidadeAtual = cidadeAnterior
					Selecionando = falso
					erro = falso
				}
			}
			Musica()
		}enquanto(Selecionando)
		horario(4)
		se(progresso != 6){
			mapaAtual = 0
		}
		senao{
			mapaAtual = 5
			escrita("Meus Parabens, vc achou a mansão do neyma")
			escrita("Porém agr vc deve abrir o cadeado dele")
			
			Cadeado = verdadeiro
		}
	}
	funcao Locais(){
		locais[0] = u.sorteia(1,20)
		para(inteiro i = 1; i < 3; i++){
			faca{
				locais[i] = u.sorteia(1,20)
			}enquanto(locais[i] == locais[i-1])
			
			
		}
		para(inteiro i = 0; i < 3; i++){
			perguntas[i] = 0
		}
		pergtDeSuspeito = u.sorteia(0, 2)
	}
	funcao Questionar(){
	//	Imagem1 = g.carregar_imagem("edilson.png")
		
		fundo()
		g.definir_tamanho_texto(20.0)
		para(inteiro i = 0;i < 3; i++){
			g.desenhar_texto(200, 200+(100*i),(i+1)+"-"+ PesquisarArquivo("Falas.txt","Locais",locais[i]))
			
		}
		g.renderizar()
		g.definir_tamanho_texto(12.0)
		inteiro tecla = 0
		faca{
			tecla = t.ler_tecla()
			Musica()
		}enquanto(nao (tecla>=t.TECLA_1 e tecla<=t.TECLA_3) e nao (tecla == 8))
		se(tecla == 8){
			mapaAtual = 0
		}
		senao{
			tecla -= 49
			se(perguntas[tecla] == 0){
				perguntas[tecla] = u.sorteia(1,10)
			}
			controlador = tecla
			falaNpc()
		}
		
		
	}
	funcao falaNpc(){
		escritaTela("Investigando...",350,350,30.0,2)
		u.aguarde(2000)
		desenho("Pergunta"+u.sorteia(1,4))
		escrita(PesquisarArquivo("Falas.txt","Edilson",u.sorteia(1,5)))
	//	g.desenhar_imagem(250,400,Imagem1)
		se(nao erro e controlador != pergtDeSuspeito){
			escrita("Eu vi sim")
		     escrita(PesquisarArquivo("Falas.txt",Palavras[objetivo[progresso]-1], perguntas[controlador]))
		}
		senao se(nao erro){
			escrita("Eu vi sim")
		     escrita(PesquisarArquivo("Falas.txt",suspeito+"P", perguntas[controlador]))
		}
		senao{
			escrita(PesquisarArquivo("Falas.txt","Erro",u.sorteia(1,6)))
		}
		escreva("\n[ENTER] - para sair")
		Delay(t.TECLA_ENTER,2)
		mapaAtual = 0
		horario(1)
		Questionado = verdadeiro
	}
	funcao horario(inteiro Tipo){
		limpa()
		para(inteiro i = 0; i < 30*Tipo;i++){
			horaRodar(i)
		}
		se(Horario[0] >= 20){
			desenho("Dormir1")
			enquanto(Horario[0] != 24){
		 		horaRodar(130)
			}
			Horario[2] += 1
			Horario[0] = 0
			enquanto(Horario[0] != 8){
				horaRodar(130)
			}
			se(Horario[2] >= 7){
				mapaAtual = 7
			}
		}
		g.definir_tamanho_texto(12.0)
	}
	funcao horaRodar(inteiro velo){
		se(velo > 135 ou t.tecla_pressionada(t.TECLA_D)){
			velo = 139
		}
		Horario[1]++
		se(Horario[1] == 60){
			Horario[0] += 1
			Horario[1] = 0
		}
		g.definir_tamanho_texto(50.0)
		g.limpar()
		g.definir_cor(g.COR_BRANCO)
		g.desenhar_imagem(-350, -120, Imagem2)
		g.desenhar_texto(250,350,"Horas: "+Horario[0]+":"+Horario[1]+" || Dia: "+Horario[2])
		g.renderizar()
		u.aguarde(140-velo)
	}
	funcao Pensar(){
	//	liberar()
	//	Imagem1 = Item("Pensando.png")
	//	som = s.carregar_som("/Assets/PensandoSom.mp3")
		//s.reproduzir_som(som, verdadeiro)
		pensarLayout()
		inteiro delay = 0
		enquanto(nao t.tecla_pressionada(t.TECLA_BACKSPACE)){
			delay++
			se(delay > 1000){
				delay = 0
				horario(2)
				pensarLayout()
			}
			u.aguarde(010)
		}
		mapaAtual = 0
	//	s.pausar_som(som)
	}
	funcao pensarLayout(){
		fundo()
		g.desenhar_imagem(100, 100,Imagem1)
		g.definir_tamanho_texto(30.0)
		g.definir_fonte_texto("Times New Roman")
		g.desenhar_texto(90,90,"Horas: "+Horario[0]+":"+Horario[1]+" || Dia: "+Horario[2])
		
		se(erro e Questionado){
			escrita("Voce DEVE ir para\n"+1+"-"+Palavras[cidadeAnterior-1]+"\n\nVoce sabe / investigado\n~ Ele não deve estar por aqui ~")
		}
		senao{
			escreva("Voce pode ir para\n")
			para(inteiro i = 0; i < 5; i++){
     			se(mapas[cidadeAtual-1][i] != 0){
					escreva((i+1)+"-"+Palavras[mapas[cidadeAtual-1][i]-1],"\n")
				}
	   		  }
	   	 	 escreva("\n\nVoce sabe / investigado\n")
	   		  para(inteiro i = 0; i < 3; i++){
     			se(perguntas[i] != 0 e i != pergtDeSuspeito){
					escreva((i+1)+"-"+PesquisarArquivo("Falas.txt",Palavras[objetivo[progresso]-1], perguntas[i]),"\n")
     			}
     			senao se(perguntas[i] != 0 e i == pergtDeSuspeito){
     				escreva((i+1)+"-"+PesquisarArquivo("Falas.txt",suspeito+"P", perguntas[i]),"\n")
     			}
     			senao{
     				escreva((i+1)+"- ???","\n")
     			}
	   		  }
		}
		
	     g.renderizar()
	}
	funcao BancoDeDados(){
		//escreva(mapaAtual+" "+controlador)
		se(t.tecla_pressionada(t.TECLA_D) e controlador != 9){
			Delay(t.TECLA_D,1)
			controlador++
		}
		se(t.tecla_pressionada(t.TECLA_A) e controlador != 0){
			Delay(t.TECLA_A,1)
			controlador--
		}
		se(t.tecla_pressionada(t.TECLA_BACKSPACE)){
			se(Cadeado == falso){
				mapaAtual = 0
			}
			senao{
				mapaAtual = 5
			}
			g.liberar_imagem(Imagem1)
			retorne
		}
		LayoutBDD()
	}
	funcao LayoutBDD(){
		fundo()
		//escreva(mapaAtual+" "+controlador)
		cadeia pessoa = PesquisarArquivo("Falas.txt","Pessoas",controlador+1)
		g.definir_tamanho_texto(20.0)
		//escreva("a")
		g.definir_fonte_texto("Times New Roman")
		g.desenhar_texto(150, 150, pessoa)
		g.desenhar_imagem(650, 100, Imagem1)
		para(inteiro i = 1; i < 9; i++){
			g.desenhar_texto(150, 150+(50*i), PesquisarArquivo("Falas.txt",pessoa+"F",i))
			
		}
		g.renderizar()
		g.definir_tamanho_texto(12.0)
		g.definir_fonte_texto("Arial")
	}
	funcao cadeado(){
		cadeadoLayout()
		Delay(t.TECLA_D,1)
		inteiro senha = 0
		inteiro CHAVE = p.cadeia_para_inteiro(o.extrair_subtexto(PesquisarArquivo("Falas.txt",suspeito+"F",8),16,20), 10)
		faca{
			se(senha != 0){
				escreva("\nTente novamente\n")
			}
			leia(senha)
			se(senha == 4){
				mapaAtual = 4
				g.liberar_imagem(Imagem1)
				Imagem1 = g.carregar_imagem(pasta+"/Assets/BancoDeDados.png")
				enquanto(mapaAtual == 4){
					BancoDeDados()	
				}
				cadeadoLayout()
				senha = 0
			}
		}enquanto(senha != CHAVE)
		mapaAtual = 6
	}
	funcao cadeadoLayout(){
		fundo()
		g.definir_tamanho_texto(30.0)
		g.desenhar_texto(350, 350, "Escreva a senha")
		g.definir_tamanho_texto(12.0)
		g.renderizar()
		escreva("Digite abaixo a senha || \"4\" para abrir Banco de Dados\n")
	}
	funcao fim(){
		g.definir_tamanho_texto(20.0)
		g.definir_rotacao(0)
		escritaTela("Meus Parabéns!!!",300,350,30.0,1)
		inteiro repeticao = 1
		cadeia LinhaCaso = PesquisarArquivo("Casos.txt","Fim"+Caso,repeticao)
		enquanto(LinhaCaso != "fim"){
			repeticao++
			escrita(LinhaCaso)
			Delay(t.TECLA_ESPACO,1)
			LinhaCaso = PesquisarArquivo("Casos.txt","Fim"+Caso,repeticao)
		}
		escrita("Muito bom mesmo Agente!")
		u.aguarde(3000)

		escritaTela("Vc foi promovido de Nivel por isso Agente", 250,350,30.0,1)
		se(nao SemLogin){
			saveAlterar(2)
		}
		
		
		u.aguarde(3000)

		creditos()
		
	}
	funcao Derrota(){
		g.definir_tamanho_texto(20.0)
		g.definir_rotacao(0)
		escritaTela("Seu Ruim",300,350,30.0,1)
		para(inteiro i = 0; i < 7; i++){
			escrita(PesquisarArquivo("Falas.txt","Derrota"+Caso,i+1))
		}
		escrita("Muito Horrivel Agente!")
		u.aguarde(3000)

		escritaTela("Vc N foi promovido de Nivel por isso Agente", 200,350,30.0,1)
		u.aguarde(3000)
		
	}
	funcao creditos(){
		g.definir_tamanho_texto(50.0)
		g.definir_cor(g.COR_PRETO)
		g.limpar()
		g.definir_cor(g.COR_BRANCO)
		g.desenhar_texto(450, 350, "FIM?")
		g.renderizar()
		
		g.liberar_imagem(Imagem1)
		g.liberar_imagem(Imagem2)
		s.interromper_som(som)
		s.liberar_som(som)
		Imagem1 = g.carregar_imagem(pasta+"/Assets/End.gif")
		se(nao t.tecla_pressionada(t.TECLA_H)){
			som = s.carregar_som(pasta+"/Assets/AnimEnd3.mp3")
			s.reproduzir_som(som, verdadeiro)
		}
		para(inteiro i = 0; i < 10; i++){
			Palavras[i] = ""
		}

		
		u.aguarde(6000)
		g.definir_dimensoes_janela(1980, 1080)
		g.definir_titulo_janela("Quem leu isso é feio")
		textoControle = 1090
		
		enquanto(nao t.tecla_pressionada(t.TECLA_ESC)){
			creditosGif()
			g.renderizar()
			para(inteiro i = 1; i < 11; i++){
				cadeia linha = PesquisarArquivo("Falas.txt","créditos",i)
				escreva(linha)
				para(inteiro n = 0; n <= 255; n += 15){
					creditosGif()
					g.definir_opacidade(n)
					g.desenhar_texto(400,400,linha)
					g.renderizar()
					se(t.tecla_pressionada(t.TECLA_ESC)) { pare }
				}
				para(inteiro n = 255; n >= 1; n -= 15){
					creditosGif()
					g.definir_opacidade(n)
					g.desenhar_texto(400,400,linha)

					g.renderizar()
					se(t.tecla_pressionada(t.TECLA_ESC)) { pare }
				}
				se(t.tecla_pressionada(t.TECLA_ESC)) { pare }
			}
		}
	}
	funcao creditosGif(){
		g.definir_opacidade(255)
		g.limpar()
		fundo()
		g.desenhar_imagem(0, 0, Imagem1)
		g.proximo_frame_gif(Imagem1)
		g.definir_cor(g.COR_BRANCO)
	}
	funcao help(){
		fundo()
		g.desenhar_texto(450,350,"HELP")
		g.renderizar()
		desenho("Help1")
		Delay(t.TECLA_BACKSPACE,2)
		mapaAtual = 0
		
	}
	funcao desenho(cadeia qual){
		inteiro i = 1
		faca{
			escreva(PesquisarArquivo("Desenhos.txt",qual,i), "\n")
			i++	
		}enquanto(PesquisarArquivo("Desenhos.txt",qual,i) != "fim")
	}
	funcao escrita(cadeia original){
		caracter texto = ' '
		para(inteiro i = 0; i < o.numero_caracteres(original); i++){
			texto = o.obter_caracter(original, i)
			escreva(texto)
			//Musica()
			se((nao t.tecla_pressionada(t.TECLA_ESPACO)) e (nao t.tecla_pressionada(t.TECLA_D))){
				u.aguarde(150)
			}
		} 
		escreva("\n\n")
	}
	funcao escritaTela(cadeia original,inteiro x,inteiro y,real tamanho, inteiro tipo){
		
		g.definir_tamanho_texto(tamanho)
		g.definir_fonte_texto("Times New Roman")
		se(tipo == 1){
			caracter Caract = ' '
			cadeia sla = ""
			para(inteiro i = 0; i < o.numero_caracteres(original); i++){
				fundo()
				Caract = o.obter_caracter(original, i)
				sla = sla+Caract
				g.desenhar_texto(x, y, sla)
				g.renderizar()
				se((nao t.tecla_pressionada(t.TECLA_ESPACO)) e (nao t.tecla_pressionada(t.TECLA_D))){
					u.aguarde(150)
				}
			} 
		}
		senao se (tipo == 2){
			fundo()
			g.desenhar_texto(x, y, original)
			g.renderizar()
		}
		
		g.definir_tamanho_texto(12.0)
		g.definir_fonte_texto("Arial")
	}
	funcao cadeia LinhaArquivo(cadeia caminho,inteiro LinhasPuladas){
		a.fechar_arquivo(Fala)
		Fala = a.abrir_arquivo(caminho, 0)
		cadeia Linhas = ""
		para(inteiro i = 0; i< LinhasPuladas-1; i++){
			Linhas = a.ler_linha(Fala)
		}
		retorne a.ler_linha(Fala)
	}
	funcao cadeia PesquisarArquivo(cadeia caminho,cadeia Frase, inteiro LinhasAposIsso){
		a.fechar_arquivo(Fala)
		Fala = a.abrir_arquivo(caminho, 0)
		cadeia linha = ""
		enquanto(linha != Frase){
			linha = a.ler_linha(Fala)
			se(a.fim_arquivo(Fala)){
				pare
			}
		}
		para(inteiro i = 0; i <LinhasAposIsso; i++){
			linha = a.ler_linha(Fala)
		}
		retorne linha
	}
	funcao liberar(){
		g.liberar_imagem(Imagem1)
		g.liberar_imagem(Imagem2)
	//	s.liberar_som(som)
	}
	funcao inteiro Item(cadeia nome){
		retorne g.carregar_imagem(pasta+"/Assets/"+nome)
	}
	funcao Musica(){
		se(t.tecla_pressionada(t.TECLA_L)){
			Fala = a.abrir_arquivo("Controle.txt", 0)
			NvMusica()
			enquanto(t.tecla_pressionada(t.TECLA_L)){}
		}
		se(t.tecla_pressionada(t.TECLA_P)){
			Fala = a.abrir_arquivo("Controle.txt", 0)
			cadeia Linha = LinhaArquivo("Controle.txt", 1)
			
			escreva("\n"+somControle+" "+Linha)
			se(Linha != "pausa"){
				somControle = p.cadeia_para_inteiro(o.extrair_subtexto(LinhaArquivo("Controle.txt", 1), 3, 4),10)
				enquanto(t.tecla_pressionada(t.TECLA_P)){}
				a.fechar_arquivo(Fala)
				Fala = a.abrir_arquivo("Controle.txt", 1)
				a.escrever_linha("pausa", Fala)
				escreva("\n"+somControle+" "+Linha)
			}
			senao{
				enquanto(t.tecla_pressionada(t.TECLA_P)){}
				a.fechar_arquivo(Fala)
				Fala = a.abrir_arquivo("Controle.txt", 1)
				a.escrever_linha("Som"+somControle, Fala)
				escreva("\n"+somControle+" "+Linha)
			}
			a.fechar_arquivo(Fala)
		}
	}
	funcao NvMusica(){
		
		somControle = p.cadeia_para_inteiro(o.extrair_subtexto(LinhaArquivo("Controle.txt", 1), 3, 4),10)
		
		inteiro teste = u.sorteia(1, 8)
		se(teste != somControle){
			somControle = teste
		}
		senao se(teste != 8){
			somControle = teste+1
		}
		senao{
			somControle = 3
		}
		cadeia nomeDaMusica = PesquisarArquivo("Falas.txt","musicas",somControle)
		a.fechar_arquivo(Fala)
		escreva(nomeDaMusica)

		Fala = a.abrir_arquivo("Controle.txt", 1)
		a.escrever_linha("Som"+somControle, Fala)
		a.fechar_arquivo(Fala)
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 2308; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */
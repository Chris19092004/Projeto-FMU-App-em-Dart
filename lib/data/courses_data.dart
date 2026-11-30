import 'package:flutter/material.dart';
import 'package:projeto/models/course.dart';

/// Lesson content lives here for now. Later it can move to a database or JSON.
const List<Course> courses = [
  Course(
    id: 'html',
    name: 'HTML',
    tagline: 'A estrutura de qualquer página web.',
    codeLanguage: 'html',
    icon: Icons.html,
    color: Color(0xFFE44D26),
    lessons: [
      Lesson(
        title: 'Introdução ao HTML',
        body: 'HTML é a linguagem de marcação usada para estruturar páginas web. '
            'Ela descreve o conteúdo usando elementos chamados tags.',
        code: '''
<!DOCTYPE html>
<html>
  <body>
    <h1>Olá, mundo!</h1>
    <p>Minha primeira página.</p>
  </body>
</html>''',
      ),
      Lesson(
        title: 'Títulos e parágrafos',
        body: 'Os títulos vão de h1 (o mais importante) até h6. '
            'Textos comuns ficam dentro da tag p.',
        code: '''
<h1>Título principal</h1>
<h2>Subtítulo</h2>
<p>Um parágrafo de texto.</p>''',
      ),
      Lesson(
        title: 'Links',
        body: 'A tag a cria links. O atributo href indica para onde o link leva.',
        code: '''
<a href="https://exemplo.com">Visite o site</a>''',
      ),
    ],
  ),
  Course(
    id: 'css',
    name: 'CSS',
    tagline: 'Cores, fontes e layout para suas páginas.',
    codeLanguage: 'css',
    icon: Icons.css,
    color: Color(0xFF264DE4),
    lessons: [
      Lesson(
        title: 'Introdução ao CSS',
        body: 'CSS controla a aparência do HTML: cores, tamanhos, espaçamentos e posição.',
        code: '''
h1 {
  color: blue;
  text-align: center;
}''',
      ),
      Lesson(
        title: 'Seletores',
        body: 'Um seletor escolhe quais elementos recebem o estilo: '
            'por tag, por classe (.) ou por id (#).',
        code: '''
p { color: gray; }
.destaque { background: yellow; }
#topo { font-size: 24px; }''',
      ),
      Lesson(
        title: 'Cores e fundos',
        body: 'Cores podem ser nomes, valores hexadecimais ou rgb.',
        code: '''
body { background-color: #f1f1f1; }
h1 { color: rgb(4, 170, 109); }''',
      ),
    ],
  ),
  Course(
    id: 'js',
    name: 'JavaScript',
    tagline: 'Deixe suas páginas interativas.',
    codeLanguage: 'javascript',
    icon: Icons.javascript,
    color: Color(0xFFF0B400),
    lessons: [
      Lesson(
        title: 'Introdução ao JavaScript',
        body: 'JavaScript é a linguagem que dá comportamento às páginas web. '
            'O comando console.log mostra mensagens no console.',
        code: '''
console.log("Olá, mundo!");''',
      ),
      Lesson(
        title: 'Variáveis',
        body: 'Use let para valores que mudam e const para valores fixos.',
        code: '''
let nome = "Ana";
const idade = 25;
console.log(nome + " tem " + idade + " anos");''',
      ),
      Lesson(
        title: 'Funções',
        body: 'Funções agrupam um trecho de código que pode ser reutilizado.',
        code: '''
function somar(a, b) {
  return a + b;
}
console.log(somar(2, 3)); // 5''',
      ),
    ],
  ),
  Course(
    id: 'python',
    name: 'Python',
    tagline: 'Uma linguagem simples para começar a programar.',
    codeLanguage: 'python',
    icon: Icons.terminal,
    color: Color(0xFF3776AB),
    lessons: [
      Lesson(
        title: 'Introdução ao Python',
        body: 'Python tem uma sintaxe curta e fácil de ler. '
            'A função print mostra um texto na tela.',
        code: '''
print("Olá, mundo!")''',
      ),
      Lesson(
        title: 'Variáveis',
        body: 'Em Python você cria uma variável apenas atribuindo um valor a ela.',
        code: '''
nome = "Ana"
idade = 25
print(nome, "tem", idade, "anos")''',
      ),
      Lesson(
        title: 'Condições',
        body: 'Use if e else para executar código só quando uma condição for verdadeira. '
            'A indentação define o bloco.',
        code: '''
idade = 18
if idade >= 18:
    print("Maior de idade")
else:
    print("Menor de idade")''',
      ),
    ],
  ),
];

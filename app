<!DOCTYPE html>
<html lang="es">
 <head>
  <meta charset="utf-8"/>
  <meta content="width=device-width, initial-scale=1" name="viewport"/>
  <title>
   TALKBRIDGE - Aprende Idiomas Jugando
  </title>
  <script src="https://cdn.tailwindcss.com">
  </script>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css" rel="stylesheet"/>
  <style>
   @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap');
        
        * {
            font-family: 'Poppins', sans-serif;
        }
        
        .gradient-bg {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        
        .card-hover {
            transition: all 0.3s ease;
            transform: translateY(0);
        }
        
        .card-hover:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }
        
        .language-flag {
            width: 40px;
            height: 30px;
            border-radius: 4px;
            background-size: cover;
            background-position: center;
        }
        
        .progress-bar {
            background: linear-gradient(90deg, #4ade80 0%, #22c55e 100%);
            transition: width 0.5s ease;
        }
        
        .game-btn {
            background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
            transition: all 0.3s ease;
        }
        
        .game-btn:hover {
            background: linear-gradient(135deg, #1d4ed8 0%, #1e40af 100%);
            transform: scale(1.05);
        }
        
        .option-btn {
            transition: all 0.3s ease;
            border: 2px solid transparent;
        }
        
        .option-btn:hover {
            border-color: #3b82f6;
            background-color: #eff6ff;
        }
        
        .option-btn.correct {
            background-color: #dcfce7;
            border-color: #16a34a;
            color: #15803d;
        }
        
        .option-btn.incorrect {
            background-color: #fef2f2;
            border-color: #dc2626;
            color: #dc2626;
        }
        
        .floating-icon {
            animation: float 3s ease-in-out infinite;
        }
        
        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
        }
        
        .pulse-animation {
            animation: pulse 2s infinite;
        }
        
        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.7; }
        }
        
        .streak-flame {
            background: linear-gradient(45deg, #f59e0b, #dc2626);
            color: white;
            border-radius: 50%;
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }
  </style>
 </head>
 <body class="min-h-screen bg-gray-50">
  <!-- Header -->
  <header class="gradient-bg text-white py-4 px-6 shadow-lg">
   <div class="max-w-6xl mx-auto flex justify-between items-center">
    <div class="flex items-center space-x-3">
     <div class="w-10 h-10 bg-white rounded-full flex items-center justify-center">
      <img alt="LinguaPlay logo with colorful speech bubble and globe icon representing multilingual learning" class="w-8 h-8 rounded-full" height="40" src="https://storage.googleapis.com/a1aa/image/de991a6c-3e53-4dc8-7fb0-069c93b13b8a.jpg" width="40"/>
     </div>
     <h1 class="text-2xl font-bold">
      <font dir="auto" style="vertical-align: inherit;">
       TALKBRIDGE
      </font>
     </h1>
    </div>
    <div class="flex items-center space-x-4">
     <div class="streak-flame" id="streakCounter">
      5
     </div>
     <div class="bg-white bg-opacity-20 px-4 py-2 rounded-full">
      <span class="font-semibold" id="totalPoints">
       1,250 pts
      </span>
     </div>
     <div class="w-8 h-8 bg-white rounded-full flex items-center justify-center">
      <img alt="User avatar showing a friendly cartoon character with graduation cap representing language learning achievement" class="w-6 h-6 rounded-full" height="32" src="https://storage.googleapis.com/a1aa/image/5bf441d9-c16f-4787-de1e-e02050852427.jpg" width="32"/>
     </div>
    </div>
   </div>
  </header>
  <!-- Main Content -->
  <main class="max-w-6xl mx-auto px-6 py-8">
   <!-- Welcome Section -->
   <div class="text-center mb-12" id="welcomeSection">
    <div class="floating-icon mb-6">
     <img alt="Welcome illustration showing diverse group of students around a globe with speech bubbles in different languages" class="mx-auto w-30 h-30 rounded-2xl" height="120" src="https://storage.googleapis.com/a1aa/image/618a408a-1b48-4d60-59de-4888c3bd8162.jpg" width="120"/>
    </div>
    <h2 class="text-4xl font-bold text-gray-800 mb-4">
     ¡Bienvenido a tu aventura lingüística!
    </h2>
    <p class="text-xl text-gray-600 mb-8">
     Aprende idiomas de forma divertida con juegos interactivos y ejercicios personalizados
    </p>
    <!-- Language Selection -->
    <div class="grid grid-cols-2 md:grid-cols-4 gap-4 max-w-4xl mx-auto mb-8">
     <div class="language-card card-hover bg-white p-6 rounded-xl shadow-md cursor-pointer" onclick="selectLanguage('english')">
      <img alt="British flag with red, white and blue colors representing English language learning" class="mx-auto mb-3 rounded" height="45" src="https://storage.googleapis.com/a1aa/image/55162fe5-714f-4d16-e3ba-0e8747b8a788.jpg" width="60"/>
      <h3 class="font-semibold text-gray-800">
       Inglés
      </h3>
      <p class="text-sm text-gray-600">
       Nivel Intermedio
      </p>
     </div>
     <div class="language-card card-hover bg-white p-6 rounded-xl shadow-md cursor-pointer" onclick="selectLanguage('french')">
      <img alt="French flag with blue, white and red vertical stripes representing French language learning" class="mx-auto mb-3 rounded" height="45" src="https://storage.googleapis.com/a1aa/image/03b3a609-8425-49b8-5cb3-0ebae9794b53.jpg" width="60"/>
      <h3 class="font-semibold text-gray-800">
       Francés
      </h3>
      <p class="text-sm text-gray-600">
       Nivel Principiante
      </p>
     </div>
     <div class="language-card card-hover bg-white p-6 rounded-xl shadow-md cursor-pointer" onclick="selectLanguage('german')">
      <img alt="German flag with black, red and yellow horizontal stripes representing German language learning" class="mx-auto mb-3 rounded" height="45" src="https://storage.googleapis.com/a1aa/image/eaf204da-aaef-41dc-0a1d-0a964d4e978d.jpg" width="60"/>
      <h3 class="font-semibold text-gray-800">
       Italiano
      </h3>
      <p class="text-sm text-gray-600">
       Nivel Básico
      </p>
     </div>
     <div class="language-card card-hover bg-white p-6 rounded-xl shadow-md cursor-pointer" onclick="selectLanguage('portuguese')">
      <img alt="Portuguese flag with green and red colors and coat of arms representing Portuguese language learning" class="mx-auto mb-3 rounded" height="45" src="https://storage.googleapis.com/a1aa/image/57477703-1418-497d-2284-4563d11b1e92.jpg" width="60"/>
      <h3 class="font-semibold text-gray-800">
       Portugués
      </h3>
      <p class="text-sm text-gray-600">
       Nivel Básico
      </p>
     </div>
    </div>
   </div>
   <!-- Game Selection -->
   <div class="hidden" id="gameSelection">
    <div class="text-center mb-8">
     <h2 class="text-3xl font-bold text-gray-800 mb-4">
      Elige tu actividad
     </h2>
     <p class="text-lg text-gray-600">
      Selecciona el tipo de ejercicio que quieres practicar
     </p>
    </div>
    <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
     <!-- Vocabulary Game -->
     <div class="card-hover bg-white rounded-xl shadow-lg overflow-hidden">
      <div class="h-48 bg-gradient-to-br from-blue-400 to-blue-600 flex items-center justify-center">
       <img alt="Vocabulary learning illustration with colorful word cards, books and brain icon representing memory and word association" class="w-40 h-32 rounded-lg" height="150" src="https://storage.googleapis.com/a1aa/image/67d9a9ea-a33f-49c1-6351-7bb983533c14.jpg" width="200"/>
      </div>
      <div class="p-6">
       <h3 class="text-xl font-semibold mb-2">
        Vocabulario
       </h3>
       <p class="text-gray-600 mb-4">
        Aprende nuevas palabras con tarjetas interactivas
       </p>
       <button class="game-btn w-full py-3 text-white rounded-lg font-semibold" onclick="startGame('vocabulary')">
        Comenzar
       </button>
      </div>
     </div>
     <!-- Grammar Game -->
     <div class="card-hover bg-white rounded-xl shadow-lg overflow-hidden">
      <div class="h-48 bg-gradient-to-br from-green-400 to-green-600 flex items-center justify-center">
       <img alt="Grammar learning illustration with sentence structure diagrams, puzzle pieces and grammar symbols representing language rules" class="w-40 h-32 rounded-lg" height="150" src="https://storage.googleapis.com/a1aa/image/6338bd3a-739e-4e1c-a3d9-5b1ab6298117.jpg" width="200"/>
      </div>
      <div class="p-6">
       <h3 class="text-xl font-semibold mb-2">
        Gramática
       </h3>
       <p class="text-gray-600 mb-4">
        Practica estructuras gramaticales
       </p>
       <button class="game-btn w-full py-3 text-white rounded-lg font-semibold" onclick="startGame('grammar')">
        Comenzar
       </button>
      </div>
     </div>
     <!-- Listening Game -->
     <div class="card-hover bg-white rounded-xl shadow-lg overflow-hidden">
      <div class="h-48 bg-gradient-to-br from-purple-400 to-purple-600 flex items-center justify-center">
       <img alt="Listening comprehension illustration with headphones, sound waves and ear icon representing audio learning and pronunciation" class="w-40 h-32 rounded-lg" height="150" src="https://storage.googleapis.com/a1aa/image/3fea6c1a-6bde-4396-bd38-e1ecd16e122e.jpg" width="200"/>
      </div>
      <div class="p-6">
       <h3 class="text-xl font-semibold mb-2">
        Comprensión
       </h3>
       <p class="text-gray-600 mb-4">
        Mejora tu comprensión auditiva
       </p>
       <button class="game-btn w-full py-3 text-white rounded-lg font-semibold" onclick="startGame('listening')">
        Comenzar
       </button>
      </div>
     </div>
    </div>
    <!-- Progress Overview -->
    <div class="bg-white rounded-xl shadow-lg p-6">
     <h3 class="text-xl font-semibold mb-4">
      Tu Progreso
     </h3>
     <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
      <div class="text-center">
       <div class="text-3xl font-bold text-blue-600 mb-2">
        75%
       </div>
       <div class="text-gray-600">
        Vocabulario
       </div>
       <div class="w-full bg-gray-200 rounded-full h-2 mt-2">
        <div class="progress-bar h-2 rounded-full" style="width: 75%">
        </div>
       </div>
      </div>
      <div class="text-center">
       <div class="text-3xl font-bold text-green-600 mb-2">
        60%
       </div>
       <div class="text-gray-600">
        Gramática
       </div>
       <div class="w-full bg-gray-200 rounded-full h-2 mt-2">
        <div class="progress-bar h-2 rounded-full" style="width: 60%">
        </div>
       </div>
      </div>
      <div class="text-center">
       <div class="text-3xl font-bold text-purple-600 mb-2">
        45%
       </div>
       <div class="text-gray-600">
        Comprensión
       </div>
       <div class="w-full bg-gray-200 rounded-full h-2 mt-2">
        <div class="progress-bar h-2 rounded-full" style="width: 45%">
        </div>
       </div>
      </div>
     </div>
    </div>
   </div>
   <!-- Game Interface -->
   <div class="hidden" id="gameInterface">
    <div class="bg-white rounded-xl shadow-lg p-8">
     <!-- Game Header -->
     <div class="flex justify-between items-center mb-6">
      <button class="flex items-center text-gray-600 hover:text-gray-800" onclick="backToSelection()">
       <span class="mr-2">
        ←
       </span>
       Volver
      </button>
      <div class="text-center">
       <h3 class="text-xl font-semibold" id="gameTitle">
        Vocabulario - Inglés
       </h3>
       <p class="text-gray-600">
        Pregunta
        <span id="questionNumber">
         1
        </span>
        de
        <span id="totalQuestions">
         10
        </span>
       </p>
      </div>
      <div class="text-right">
       <div class="text-lg font-semibold text-blue-600" id="gameScore">
        0 pts
       </div>
       <div class="text-sm text-gray-600">
        Tiempo:
        <span id="timer">
         30s
        </span>
       </div>
      </div>
     </div>
     <!-- Question Area -->
     <div class="text-center mb-8">
      <div class="mb-6">
       <img alt="Language learning exercise illustration showing the current word or concept being taught with visual context" class="mx-auto rounded-lg mb-4" height="200" id="questionImage" src="https://storage.googleapis.com/a1aa/image/b308938f-eb63-4b10-71a8-af401583bd0b.jpg" width="300"/>
      </div>
      <h2 class="text-2xl font-bold text-gray-800 mb-4" id="questionText">
       ¿Cuál es la traducción de "Hello"?
      </h2>
      <p class="text-gray-600" id="questionHint">
       Selecciona la respuesta correcta
      </p>
     </div>
     <!-- Options -->
     <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-6" id="optionsContainer">
      <button class="option-btn p-4 rounded-lg text-left bg-gray-50 hover:bg-blue-50" onclick="selectOption(0, this)">
       Hola
      </button>
      <button class="option-btn p-4 rounded-lg text-left bg-gray-50 hover:bg-blue-50" onclick="selectOption(1, this)">
       Adiós
      </button>
      <button class="option-btn p-4 rounded-lg text-left bg-gray-50 hover:bg-blue-50" onclick="selectOption(2, this)">
       Gracias
      </button>
      <button class="option-btn p-4 rounded-lg text-left bg-gray-50 hover:bg-blue-50" onclick="selectOption(3, this)">
       Por favor
      </button>
     </div>
     <!-- Progress Bar -->
     <div class="w-full bg-gray-200 rounded-full h-3 mb-4">
      <div class="progress-bar h-3 rounded-full" id="gameProgress" style="width: 10%">
      </div>
     </div>
     <!-- Next Button -->
     <div class="text-center">
      <button class="game-btn px-8 py-3 text-white rounded-lg font-semibold hidden" id="nextButton" onclick="nextQuestion()">
       Siguiente Pregunta
      </button>
     </div>
    </div>
   </div>
   <!-- Results Screen -->
   <div class="hidden" id="resultsScreen">
    <div class="bg-white rounded-xl shadow-lg p-8 text-center">
     <div class="mb-6">
      <img alt="Celebration illustration with trophy, stars and confetti representing achievement and success in language learning" class="mx-auto rounded-full mb-4" height="150" src="https://storage.googleapis.com/a1aa/image/3c5d248c-3545-488d-8096-89fa963c3b40.jpg" width="150"/>
     </div>
     <h2 class="text-3xl font-bold text-gray-800 mb-4">
      ¡Excelente trabajo!
     </h2>
     <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
      <div class="text-center">
       <div class="text-4xl font-bold text-blue-600 mb-2" id="finalScore">
        850
       </div>
       <div class="text-gray-600">
        Puntos Ganados
       </div>
      </div>
      <div class="text-center">
       <div class="text-4xl font-bold text-green-600 mb-2" id="correctAnswers">
        8
       </div>
       <div class="text-gray-600">
        Respuestas Correctas
       </div>
      </div>
      <div class="text-center">
       <div class="text-4xl font-bold text-purple-600 mb-2" id="accuracy">
        80%
       </div>
       <div class="text-gray-600">
        Precisión
       </div>
      </div>
     </div>
     <div class="space-y-4">
      <button class="game-btn w-full md:w-auto px-8 py-3 text-white rounded-lg font-semibold mr-4" onclick="playAgain()">
       Jugar de Nuevo
      </button>
      <button class="bg-gray-500 hover:bg-gray-600 w-full md:w-auto px-8 py-3 text-white rounded-lg font-semibold" onclick="backToSelection()">
       Cambiar Actividad
      </button>
     </div>
    </div>
   </div>
  </main>
  <!-- Footer -->
  <footer class="bg-gray-800 text-white py-8 px-6 mt-12">
   <div class="max-w-6xl mx-auto text-center">
    <p>
     © 2024 LinguaPlay. Todos los derechos reservados.
    </p>
    <p class="text-gray-400 mt-2">
     Aprende idiomas de forma divertida y efectiva
    </p>
   </div>
  </footer>
  <script>
   // Game State
        let currentLanguage = '';
        let currentGameType = '';
        let currentQuestionIndex = 0;
        let score = 0;
        let correctAnswers = 0;
        let totalQuestions = 10;
        let timeLeft = 30;
        let timerInterval;
        let selectedAnswer = null;

        // Game Data
        const gameData = {
            english: {
                vocabulary: [
                    {
                        question: "¿Cuál es la traducción de 'Hello'?",
                        options: ["Hola", "Adiós", "Gracias", "Por favor"],
                        correct: 0,
                        hint: "Es un saludo común"
                    },
                    {
                        question: "¿Cómo se dice 'Goodbye' en español?",
                        options: ["Buenos días", "Buenas noches", "Adiós", "Hasta luego"],
                        correct: 2,
                        hint: "Se usa al despedirse"
                    },
                    {
                        question: "¿Qué significa 'Thank you'?",
                        options: ["De nada", "Gracias", "Perdón", "Disculpe"],
                        correct: 1,
                        hint: "Expresión de agradecimiento"
                    },
                    {
                        question: "¿Cómo se dice 'Water' en español?",
                        options: ["Agua", "Fuego", "Tierra", "Aire"],
                        correct: 0,
                        hint: "Elemento líquido esencial"
                    },
                    {
                        question: "¿Qué significa 'Book'?",
                        options: ["Mesa", "Silla", "Libro", "Ventana"],
                        correct: 2,
                        hint: "Se usa para leer"
                    }
                ],
                grammar: [
                    {
                        question: "Completa: 'I ___ a student'",
                        options: ["am", "is", "are", "be"],
                        correct: 0,
                        hint: "Primera persona singular"
                    },
                    {
                        question: "Elige el plural correcto de 'child':",
                        options: ["childs", "children", "childes", "child"],
                        correct: 1,
                        hint: "Plural irregular"
                    },
                    {
                        question: "¿Cuál es correcto? 'She ___ to school'",
                        options: ["go", "goes", "going", "gone"],
                        correct: 1,
                        hint: "Tercera persona singular presente"
                    }
                ],
                listening: [
                    {
                        question: "Escucha la pronunciación: 'Beautiful'",
                        options: ["/ˈbjuːtɪfəl/", "/ˈbɛtɪfəl/", "/ˈbuːtaɪfəl/", "/ˈbjuːtɪkəl/"],
                        correct: 0,
                        hint: "Presta atención a las vocales"
                    }
                ]
            },
            french: {
                vocabulary: [
                    {
                        question: "¿Cómo se dice 'Hola' en francés?",
                        options: ["Bonjour", "Bonsoir", "Salut", "Au revoir"],
                        correct: 0,
                        hint: "Saludo formal durante el día"
                    },
                    {
                        question: "¿Qué significa 'Merci'?",
                        options: ["De nada", "Por favor", "Gracias", "Perdón"],
                        correct: 2,
                        hint: "Expresión de agradecimiento"
                    }
                ]
            },
            italiano: {
                vocabulary: [
                    {
                        question: "¿Cómo se dice 'Hola' en italiano?",
                        options: ["Ciao", "Benvenuto", "Grazie", "Per favore"],
                        correct: 0,
                        hint: "Saludo informal común"
                    },
                    {
                        question: "¿Qué significa 'Per favore'?",
                        options: ["De nada", "Por favor", "Gracias", "Perdón"],
                        correct: 2,
                        hint: "Expresión de agradecimiento"
                    }
                ]
            },
            portuguese: {
                vocabulary: [
                    {
                        question: "¿Cómo se dice 'Hello' en portugués?",
                        options: ["Olá", "Tchau", "Obrigado", "Por favor"],
                        correct: 0,
                        hint: "Saludo común en Brasil y Portugal"
                    }
                ]
            }
        };

        // Initialize
        function selectLanguage(language) {
            currentLanguage = language;
            document.getElementById('welcomeSection').classList.add('hidden');
            document.getElementById('gameSelection').classList.remove('hidden');
            
            // Update language flags and progress for selected language
            updateLanguageDisplay();
        }

        function updateLanguageDisplay() {
            // This would update the UI based on the selected language
            console.log(`Selected language: ${currentLanguage}`);
        }

        function startGame(gameType) {
            currentGameType = gameType;
            currentQuestionIndex = 0;
            score = 0;
            correctAnswers = 0;
            
            document.getElementById('gameSelection').classList.add('hidden');
            document.getElementById('gameInterface').classList.remove('hidden');
            document.getElementById('resultsScreen').classList.add('hidden');
            
            // Update game title
            const gameTitle = document.getElementById('gameTitle');
            const languageNames = {
                english: 'Inglés',
                french: 'Francés', 
                german: 'Alemán',
                portuguese: 'Portugués'
            };
            const gameTypeNames = {
                vocabulary: 'Vocabulario',
                grammar: 'Gramática',
                listening: 'Comprensión Auditiva'
            };
            
            gameTitle.textContent = `${gameTypeNames[gameType]} - ${languageNames[currentLanguage]}`;
            
            loadQuestion();
        }

        function loadQuestion() {
            const questions = gameData[currentLanguage][currentGameType] || gameData.english.vocabulary;
            
            if (currentQuestionIndex >= questions.length) {
                showResults();
                return;
            }
            
            const question = questions[currentQuestionIndex];
            
            // Update UI
            document.getElementById('questionNumber').textContent = currentQuestionIndex + 1;
            document.getElementById('totalQuestions').textContent = questions.length;
            document.getElementById('questionText').textContent = question.question;
            document.getElementById('questionHint').textContent = question.hint;
            document.getElementById('gameScore').textContent = `${score} pts`;
            
            // Update progress
            const progress = ((currentQuestionIndex) / questions.length) * 100;
            document.getElementById('gameProgress').style.width = `${progress}%`;
            
            // Load options
            const optionsContainer = document.getElementById('optionsContainer');
            optionsContainer.innerHTML = '';
            
            question.options.forEach((option, index) => {
                const button = document.createElement('button');
                button.className = 'option-btn p-4 rounded-lg text-left bg-gray-50 hover:bg-blue-50';
                button.textContent = option;
                button.onclick = () => selectOption(index, button);
                optionsContainer.appendChild(button);
            });
            
            // Reset timer
            timeLeft = 30;
            document.getElementById('timer').textContent = `${timeLeft}s`;
            startTimer();
            
            // Hide next button
            document.getElementById('nextButton').classList.add('hidden');
            selectedAnswer = null;
        }

        function selectOption(index, button) {
            if (selectedAnswer !== null) return; // Already answered
            
            selectedAnswer = index;
            const questions = gameData[currentLanguage][currentGameType] || gameData.english.vocabulary;
            const question = questions[currentQuestionIndex];
            
            // Stop timer
            clearInterval(timerInterval);
            
            // Disable all buttons and show correct/incorrect
            const options = document.querySelectorAll('.option-btn');
            options.forEach((opt, i) => {
                opt.style.pointerEvents = 'none';
                if (i === question.correct) {
                    opt.classList.add('correct');
                } else if (i === index && i !== question.correct) {
                    opt.classList.add('incorrect');
                }
            });
            
            // Update score
            if (index === question.correct) {
                correctAnswers++;
                const timeBonus = Math.max(0, timeLeft * 2);
                score += 100 + timeBonus;
                document.getElementById('gameScore').textContent = `${score} pts`;
            }
            
            // Show next button
            document.getElementById('nextButton').classList.remove('hidden');
        }

        function nextQuestion() {
            currentQuestionIndex++;
            
            // Reset option buttons
            const options = document.querySelectorAll('.option-btn');
            options.forEach(opt => {
                opt.style.pointerEvents = 'auto';
                opt.classList.remove('correct', 'incorrect');
            });
            
            loadQuestion();
        }

        function startTimer() {
            clearInterval(timerInterval);
            timerInterval = setInterval(() => {
                timeLeft--;
                document.getElementById('timer').textContent = `${timeLeft}s`;
                
                if (timeLeft <= 0) {
                    clearInterval(timerInterval);
                    // Auto-select wrong answer if time runs out
                    if (selectedAnswer === null) {
                        const questions = gameData[currentLanguage][currentGameType] || gameData.english.vocabulary;
                        const question = questions[currentQuestionIndex];
                        const wrongAnswer = question.correct === 0 ? 1 : 0;
                        const wrongButton = document.querySelectorAll('.option-btn')[wrongAnswer];
                        selectOption(wrongAnswer, wrongButton);
                    }
                }
            }, 1000);
        }

        function showResults() {
            clearInterval(timerInterval);
            document.getElementById('gameInterface').classList.add('hidden');
            document.getElementById('resultsScreen').classList.remove('hidden');
            
            // Update results
            document.getElementById('finalScore').textContent = score;
            document.getElementById('correctAnswers').textContent = correctAnswers;
            
            const questions = gameData[currentLanguage][currentGameType] || gameData.english.vocabulary;
            const accuracy = Math.round((correctAnswers / questions.length) * 100);
            document.getElementById('accuracy').textContent = `${accuracy}%`;
            
            // Update total points in header
            const currentTotal = parseInt(document.getElementById('totalPoints').textContent.replace(/[^\d]/g, '')) || 0;
            document.getElementById('totalPoints').textContent = `${currentTotal + score} pts`;
            
            // Update streak
            if (accuracy >= 70) {
                const currentStreak = parseInt(document.getElementById('streakCounter').textContent) || 0;
                document.getElementById('streakCounter').textContent = currentStreak + 1;
            }
        }

        function playAgain() {
            startGame(currentGameType);
        }

        function backToSelection() {
            clearInterval(timerInterval);
            document.getElementById('gameInterface').classList.add('hidden');
            document.getElementById('resultsScreen').classList.add('hidden');
            document.getElementById('gameSelection').classList.remove('hidden');
        }

        // Add some interactive animations
        document.addEventListener('DOMContentLoaded', function() {
            // Add pulse animation to streak counter
            document.getElementById('streakCounter').classList.add('pulse-animation');
            
            // Add hover effects to language cards
            const languageCards = document.querySelectorAll('.language-card');
            languageCards.forEach(card => {
                card.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-5px) scale(1.02)';
                });
                
                card.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0) scale(1)';
                });
            });
        });
  </script>
 </body>
</html>

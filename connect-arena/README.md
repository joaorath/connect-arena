# Connect Arena

Flutter Android/Web, Firebase Auth anônima, Firestore e Crashlytics Android.

1. Copie google-services.json do aplicativo Android registrado como br.com.connectarena.connect_arena para a raiz do repositório.
2. No Firebase, habilite Authentication > Anonymous e crie Firestore. Cole firestore.rules na aba Rules e publique.
3. Envie todos os arquivos deste pacote ao GitHub (incluindo .github). Actions gera o projeto Flutter, executa testes e disponibiliza APK debug.
4. Para web, registre app Web no mesmo Firebase. No GitHub Settings > Pages selecione GitHub Actions. Em Settings > Secrets and variables > Actions > Variables configure WEB_API_KEY, WEB_APP_ID, WEB_SENDER_ID, WEB_PROJECT_ID, WEB_AUTH_DOMAIN a partir do objeto firebaseConfig. Por último ENABLE_WEB=true. Em Firebase Authentication > Settings > Authorized domains adicione seu domínio github.io.
5. Execute o workflow manualmente ou faça commit. Instale APK extraído no Android. A URL web aparece em Settings > Pages.

Ranking: vitórias online; CPU não altera ranking. Identidade anônima permanece enquanto os dados locais forem preservados. Foto e região opcionais e públicas mediante consentimento. Regras limitam alterações por turno, mas não validam toda a lógica do tabuleiro no servidor: não é um sistema competitivo à prova de fraude. Não use dados pessoais reais para demonstração pública. Desative publicação ao concluir se não precisar.

Teste acadêmico: crie uma sala no Android, abra a web em navegador independente, entre com código, jogue até vitória. No APK debug use Registrar erro de teste e confira Crashlytics no console (relatórios podem demorar). Reinicie o aplicativo e confira ranking.

Arquivos preparados sem execução do SDK Flutter neste ambiente; compilação/testes devem ser confirmados em Actions.

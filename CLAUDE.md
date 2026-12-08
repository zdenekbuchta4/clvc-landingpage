Pokyny pro tento projekt jsou v souboru [Instrukce.md](Instrukce.md).

@Instrukce.md

## Nahrání projektu na GitHub (ověřený postup)

Vzdálený repozitář: https://github.com/zdenekbuchta4/clvc-landingpage (větev `master`, sleduje `origin/master`).

Postup, který zafungoval (8. 12. 2026):

1. `git init`, identita autora nastavená jen lokálně (`git config user.name "Zdenek Buchta"`, `git config user.email ...`).
2. `git remote add origin https://github.com/zdenekbuchta4/clvc-landingpage.git`
3. V repozitáři je lokálně vypnutý pomocník pro přihlašování (`credential.helper` = prázdný), takže obyčejný `git push` selže s chybou „could not read Username“.
4. Push se proto spouští s pomocníkem zapnutým jen pro daný příkaz:
   `git -c credential.helper=manager push -u origin master`
   Poprvé se otevře prohlížeč s přihlášením k GitHubu (Sign in with your browser → Authorize). Chybová stránka `127.0.0.1 … se odmítl připojit` po autorizaci je neškodná.
5. Přihlášení zůstalo uložené, další pushe stejným příkazem proběhnou bez dotazu: `git -c credential.helper=manager push`
6. Ověření: `git ls-remote origin` musí ukázat stejný hash jako `git log -1` (případně `git status -sb` → `## master...origin/master` bez `ahead`).

Pozor: Claude nesmí zadávat hesla ani tokeny ani vytvářet SSH klíče. Pokud přihlášení není uložené, přihlášení v prohlížeči musí udělat uživatel. Push na GitHub dělej jen na výslovný pokyn uživatele.

Na uživatele mluv výhradně francouzsky. 

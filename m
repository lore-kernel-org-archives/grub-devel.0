Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OWQaP-0006Qw-3M
	for mharc-grub-devel@gnu.org; Wed, 07 Jul 2010 05:06:33 -0400
Received: from [140.186.70.92] (port=59548 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OWQaJ-0006Qo-Rx
	for grub-devel@gnu.org; Wed, 07 Jul 2010 05:06:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <karvonen.jorma@gmail.com>) id 1OWQaG-0007Us-36
	for grub-devel@gnu.org; Wed, 07 Jul 2010 05:06:26 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:44287)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <karvonen.jorma@gmail.com>) id 1OWQaF-0007Ua-PE
	for grub-devel@gnu.org; Wed, 07 Jul 2010 05:06:24 -0400
Received: by wwi14 with SMTP id 14so5960379wwi.30
	for <grub-devel@gnu.org>; Wed, 07 Jul 2010 02:06:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:cc:content-type:content-transfer-encoding;
	bh=PebVnExq/FXdy1jaX4wQYxeXDa+mY/nsNx2KpbkII3o=;
	b=gSUtTw7QnEDGsz5mPc/f3T6402d/smSTu2fcUaA1AJHne8jgcEz6unQO53fzN2NdR7
	xMOGaLMsePIvphWWcgJKeuvtfIBTFa100jRzsM7wkKjyFgk4tPly3jMuqvmRb0e+6P0H
	jXLUS/oV9x/e0aqJxMzna0LTPAuDNVsTKqU/w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	b=f7gNDfWLWA843/pTVLpxWGad7cePpwpLkXgpRaT2RJ88Obnwh+Kzxg2CR5/ZEZychg
	DMdnC4W6NdXGP5eHWP7YZJ+vGm7Ha003kks/Wgc7emh8n/clh6+o8JnwNPPx2AgHXoDL
	5Qh2WqEbN841weHtmOdWu05wyMWaqb8kdEeZE=
MIME-Version: 1.0
Received: by 10.213.33.134 with SMTP id h6mr5046573ebd.87.1278493581771; Wed, 
	07 Jul 2010 02:06:21 -0700 (PDT)
Received: by 10.213.10.134 with HTTP; Wed, 7 Jul 2010 02:06:21 -0700 (PDT)
Date: Wed, 7 Jul 2010 12:06:21 +0300
Message-ID: <AANLkTikpVu-qb52ujUzA5sTDW2-ueU2Byhr8p7lsN93L@mail.gmail.com>
From: Jorma Karvonen <karvonen.jorma@gmail.com>
To: Gnome Laatulista <gnome-fi-laatu@lists.sourceforge.net>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Arvioitavaksi dico-2.0.91.fi.po 3/4
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 07 Jul 2010 09:06:30 -0000

#: dicod/config-lex.l:141
#, c-format
msgid "stray character %c"
msgstr "satunnaismerkki %c"

#: dicod/config-lex.l:143
#, c-format
msgid "stray character \\%03o"
msgstr "satunnaismerkki \\%03o"

#: dicod/config-lex.l:229
#, c-format
msgid "unknown escape sequence '\\%c'"
msgstr "tuntematon koodinvaihtosekvenssi =92\\%c=92"

#: dicod/config-lex.l:391
#: dicod/config-lex.l:422
msgid "cannot parse #line line"
msgstr "ei voi j=E4sent=E4=E4 #line-rivi=E4"

#: dicod/config-lex.l:407
#: dicod/config-lex.l:424
msgid "invalid #line statement"
msgstr "virheellinen #line-lause"

#: dicod/config-lex.l:410
#: dicod/config-lex.l:427
msgid "malformed #line statement"
msgstr "v=E4=E4r=E4nmuotoinen #line-lause"

#: dicod/auth.c:46
#: dicod/gsasl.c:190
msgid "failed to open user database"
msgstr "k=E4ytt=E4j=E4tietokannan avaaminen ep=E4onnistui"

#  argumentti on username
#: dicod/auth.c:51
#: dicod/gsasl.c:238
#: dicod/gsasl.c:273
#, c-format
msgid "failed to get password for `%s' from the database"
msgstr "salasanan hakeminen k=E4ytt=E4j=E4nimelle =94%s=94 tietokannasta ep=
=E4onnistui"

#: dicod/auth.c:55
#, c-format
msgid "no such user `%s'"
msgstr "tuntematon k=E4ytt=E4j=E4 =94%s=94"

#  argumentti on username
#: dicod/auth.c:61
#, c-format
msgid "authentication failed for `%s'"
msgstr "todennus ep=E4onnistui k=E4ytt=E4j=E4nimelle =94%s=94"

#: dicod/main.c:123
#: dicod/main.c:139
#: dicod/main.c:206
#: dicod/main.c:232
#: dicod/main.c:275
#: dicod/main.c:310
#: dicod/main.c:353
#: dicod/main.c:506
#: dicod/main.c:559
#: dicod/main.c:577
#: dicod/main.c:602
#: dicod/main.c:725
#: dicod/main.c:857
#: dicod/main.c:893
#: dicod/main.c:915
msgid "Unexpected block statement"
msgstr "Odottamaton lohkolause"

#: dicod/main.c:159
msgid "ACL name must be a string"
msgstr "ACL-nimen on oltava merkkijono"

#: dicod/main.c:161
msgid "missing ACL name"
msgstr "puuttuva ACL-nimi"

#: dicod/main.c:167
#, c-format
msgid "redefinition of ACL %s"
msgstr "ACL %s -uudelleenm=E4=E4rittely"

#: dicod/main.c:170
msgid "location of the previous definition"
msgstr "edellisen m=E4=E4rittelyn sijainti"

#  N=E4it=E4 ei mielest=E4ni pid=E4 suomentaa ollenkaan
#: dicod/main.c:185
#: dicod/main.c:189
msgid "[all|authenticated|group <grp: list>] [from <addr: list>]"
msgstr "[all|authenticated|group <grp: list>] [from <addr: list>]"

#: dicod/main.c:186
msgid "Allow access"
msgstr "Salli p=E4=E4sy"

#: dicod/main.c:190
msgid "Deny access"
msgstr "Kiell=E4 p=E4=E4sy"

#: dicod/main.c:210
#: dicod/main.c:607
msgid "expected scalar value"
msgstr "odottamaton skalaariarvo"

#: dicod/main.c:214
#, c-format
msgid "no such ACL: `%s'"
msgstr "tuntematon ACL: =94%s=94"

#: dicod/main.c:237
#: dicod/main.c:315
#: dicod/main.c:357
#: dicod/main.c:511
#: dicod/main.c:581
msgid "expected scalar value but found list"
msgstr "odotettiin skalaariarvoa, mutta l=F6ytyi luettelo"

#: dicod/main.c:243
#, c-format
msgid "%s: no such user"
msgstr "%s: tuntematon k=E4ytt=E4j=E4"

#: dicod/main.c:289
#, c-format
msgid "%s: unknown group"
msgstr "%s: tuntematon ryhm=E4"

#: dicod/main.c:319
msgid "unknown mode"
msgstr "tuntematon tila"

#: dicod/main.c:364
msgid "unknown syslog facility"
msgstr "tuntematon syslog-apuneuvo"

#: dicod/main.c:393
#: dicod/main.c:470
msgid "tag must be a string"
msgstr "tunnisteen on oltava merkkijono"

#: dicod/main.c:395
msgid "missing tag"
msgstr "puuttuva tunniste"

#: dicod/main.c:412
#: dicod/main.c:489
msgid "invalid use of block statement"
msgstr "lohkolauseen virheellinen k=E4ytt=F6"

#: dicod/main.c:518
#: dicod/loader.c:105
#, c-format
msgid "cannot parse command line `%s'"
msgstr "ei voida j=E4sent=E4=E4 komentorivi=E4 =94%s=94"

#: dicod/main.c:526
#, c-format
msgid "%s: handler not declared"
msgstr "%s: k=E4sittelij=E4=E4 ei oltu esitelty"

#: dicod/main.c:565
#, c-format
msgid "unknown capability: %s"
msgstr "tuntematon kapasiteetti: %s"

#: dicod/main.c:585
msgid "unknown strategy"
msgstr "tuntematon strategia"

#: dicod/main.c:612
#, c-format
msgid "cannot parse headers: %s"
msgstr "ei voi j=E4sent=E4=E4 otsakkeita: %s"

#: dicod/main.c:619
#, c-format
msgid "unknown encoding type: %s"
msgstr "tuntematon koodaustyyppi: %s"

#: dicod/main.c:626
msgid "Command line."
msgstr "Komentorivi."

#: dicod/main.c:632
msgid "word"
msgstr "sana"

#: dicod/main.c:632
msgid "Dictionary name (a single word)."
msgstr "Sanakirjanimi (yksitt=E4inen sana)."

#: dicod/main.c:635
msgid "Short description, to be shown in reply to SHOW DB command."
msgstr "Lyhyt kuvaus, joka n=E4ytet=E4=E4n vastauksena SHOW DB -komentoon."

#: dicod/main.c:638
msgid "Full description of the database, to be shown in reply to SHOW
INFO command."
msgstr "Tietokannan t=E4ydellinen kuvaus, joka n=E4ytet=E4=E4n vastauksena
SHOW INFO -komentoon."

#: dicod/main.c:642
msgid "List of languages this database translates from."
msgstr "Luettelo kielist=E4, joista t=E4ss=E4 tietokannassa k=E4=E4nnet=E4=
=E4n."

#: dicod/main.c:645
msgid "List of languages this database translates to."
msgstr "Luettelo kielist=E4, joihin t=E4ss=E4 tietokannassa k=E4=E4nnet=E4=
=E4n."

#: dicod/main.c:647
#: dicod/main.c:770
#: dicod/main.c:773
#: dicod/main.c:1037
#: dicod/main.c:1039
#: dicod/main.c:1056
#: dicod/main.c:1075
#: dicod/main.c:1080
#: dicod/main.c:1098
#: dicod/main.c:1109
msgid "name"
msgstr "nimi"

#: dicod/main.c:647
msgid "Name of the handler for this database."
msgstr "T=E4m=E4n tietokannan k=E4sittelij=E4n nimi."

#: dicod/main.c:649
#: dicod/main.c:1047
#: dicod/main.c:1116
#: dicod/main.c:1119
msgid "arg: acl"
msgstr "argumentti: acl"

#: dicod/main.c:650
msgid "ACL controlling visibility of this database"
msgstr "ACL ohjaa t=E4m=E4n tietokannan n=E4kyvyytt=E4"

#: dicod/main.c:652
#: dicod/main.c:1044
#: dicod/main.c:1091
#: dicod/main.c:1094
msgid "text"
msgstr "teksti"

#: dicod/main.c:653
msgid "Additional MIME headers"
msgstr "Ylim=E4=E4r=E4isi=E4 MIME-otsakkeita"

#: dicod/main.c:669
msgid "Password file or query."
msgstr "Salasanatiedosto tai kysely."

#: dicod/main.c:672
msgid "File containing user group information or a query to retrieve it."
msgstr "Tiedosto sis=E4lt=E4=E4 k=E4ytt=E4j=E4ryhm=E4tietoja tai kyselyj=E4=
 niiden
noutamiseksi."

#: dicod/main.c:690
#: dicod/main.c:704
msgid "URL must be a string"
msgstr "Verkko-osoitteen on oltava merkkijono"

#: dicod/main.c:692
#: dicod/main.c:706
msgid "empty URL"
msgstr "tyhj=E4 verkko-osoite"

#: dicod/main.c:729
msgid "Not enough arguments for alias"
msgstr "Aliakselle ei ole riitt=E4v=E4sti argumentteja"

#: dicod/main.c:736
#, c-format
msgid "argument %d has wrong type"
msgstr "argumentti %d on v=E4=E4r=E4=E4 tyyppi=E4"

#: dicod/main.c:756
msgid "expected boolean value but found list"
msgstr "odotettiin boolean-arvoa, mutta l=F6ytyi luettelo"

#: dicod/main.c:764
#: dicod/main.c:767
msgid "mech: list"
msgstr "mekanismi: luettelo"

#: dicod/main.c:765
msgid "Disable SASL mechanisms listed in <mech>."
msgstr "Ota pois k=E4yt=F6st=E4 SASL-mekanismit, jotka on lueteltu
luettelossa <mekanismi>."

#: dicod/main.c:768
msgid "Enable SASL mechanisms listed in <mech>."
msgstr "Ota k=E4ytt=F6=F6n SASL-mekanismit, jotka on luetteloitu luetteloss=
a
<mekanismi>."

#: dicod/main.c:771
msgid "Set service name for GSSAPI and Kerberos."
msgstr "Aseta palvelunimi GSSAPI:lle ja Kerberos-palvelimelle."

#: dicod/main.c:774
msgid "Set realm name for GSSAPI and Kerberos."
msgstr "Aseta realm-nimi GSSAPI:lle ja Kerberos-palvelimelle."

#: dicod/main.c:777
msgid "Define groups for anonymous users."
msgstr "M=E4=E4rit=E4 ryhmi=E4 anonyymeille k=E4ytt=E4jille."

#: dicod/main.c:816
msgid "Section name must be a string"
msgstr "Lohkonimen on oltava merkkijono"

#: dicod/main.c:818
msgid "missing section name"
msgstr "puuttuva lohkonimi"

#: dicod/main.c:842
msgid "Unexpected statement"
msgstr "Odottamaton lause"

#: dicod/main.c:903
msgid "expected list or string"
msgstr "odotettiin luetteloa tai merkkijonoa"

#: dicod/main.c:925
msgid "Expected number"
msgstr "Odotettiin numeroa"

#: dicod/main.c:996
msgid "arg: bool"
msgstr "argumentti: bool"

#: dicod/main.c:996
msgid "Deny all * and ! look ups"
msgstr "Kiell=E4 kaikki * ja ! -haut"

#: dicod/main.c:999
msgid "cond"
msgstr "ehto"

#: dicod/main.c:999
msgid "Deny * and ! look-ups on these words."
msgstr "Kiell=E4 * ja ! -haut n=E4ille sanoille."

#: dicod/main.c:1003
#: dicod/main.c:1008
#: dicod/main.c:1013
#: dicod/main.c:1018
#: dicod/main.c:1023
#: dicod/main.c:1028
msgid "len: number"
msgstr "pituus: numero"

#: dicod/main.c:1004
msgid "Deny * and ! look-ups on words with length < <len>."
msgstr "Kiell=E4 * ja ! -haut sanoille, joiden pituus < <pituus>."

#: dicod/main.c:1009
msgid "Deny * and ! look-ups on words with length <=3D <len>."
msgstr "Kiell=E4 *  ja ! -haut sanoille, joiden pituus <=3D <pituus>."

#: dicod/main.c:1014
msgid "Deny * and ! look-ups on words with length > <len>."
msgstr "Kiell=E4 * ja ! -haut sanoille, joiden pituus > <pituus>."

#: dicod/main.c:1019
msgid "Deny * and ! look-ups on words with length >=3D <len>."
msgstr "Kiell=E4 * ja ! -haut sanoille, joiden pituus >=3D <pituus>."

#: dicod/main.c:1024
msgid "Deny * and ! look-ups on words with length =3D=3D <len>."
msgstr "Kiell=E4 * ja ! -haut sanolle, joiden pituus =3D=3D <pituus>."

#: dicod/main.c:1029
msgid "Deny * and ! look-ups on words with length !=3D <len>."
msgstr "Kiell=E4 * ja ! -haut sanoille, joiden pituus !=3D <pituus>."

#: dicod/main.c:1037
msgid "Run with these user privileges."
msgstr "Suorita n=E4ill=E4 k=E4ytt=E4j=E4oikeuksilla."

#: dicod/main.c:1040
msgid "Supplementary group to retain with the user privileges."
msgstr "Lis=E4ryhm=E4 k=E4ytt=E4j=E4oikeuksien s=E4ilytt=E4miseksi."

#: dicod/main.c:1042
msgid "arg: [daemon|inetd]"
msgstr "argumentti: [daemon|inetd]"

#: dicod/main.c:1042
msgid "Operation mode."
msgstr "Toimintatila."

#: dicod/main.c:1045
msgid "Server description to be shown in reply to SHOW SERVER command."
msgstr "Palvelinkuvaus, joka n=E4ytet=E4=E4n vastauksena SHOW SERVER-komenn=
olle."

#: dicod/main.c:1048
msgid "Show system information if arg matches."
msgstr "N=E4yt=E4 j=E4rjestelm=E4tiedot, jos argumentti t=E4sm=E4=E4."

#: dicod/main.c:1051
msgid "Enable identification check using AUTH protocol (RFC 1413)"
msgstr "Ota k=E4ytt=F6=F6n tunnistustarkistus k=E4ytt=E4en
TODENNUS-yhteysk=E4yt=E4nt=F6=E4 (RFC 1413)"

#: dicod/main.c:1053
msgid "val"
msgstr "arvo"

#: dicod/main.c:1054
msgid "Set timeout for AUTH I/O operations."
msgstr "Aseta aikavalvonta TODENNUS-siirr=E4nt=E4toimille."

#: dicod/main.c:1057
msgid "Name of the file containing the keys for decrypting AUTH replies."
msgstr "Sen tiedoston nimi, joka sis=E4lt=E4=E4 avaimet TODENNUS-vastausten
purkamiseen."

#: dicod/main.c:1060
msgid "Maximum number of children running simultaneously."
msgstr "Samanaikaisesti suoritettavien lapsiprosessien enimm=E4ism=E4=E4r=
=E4."

#: dicod/main.c:1062
msgid "Tag syslog diagnostics with this tag."
msgstr "Tunniste-syslog-dianostiikka t=E4lle tunnisteelle."

#: dicod/main.c:1065
msgid "Set syslog facility. Arg is one of the following: user, daemon,
auth, authpriv, mail, cron, local0 through local7 (case-insensitive),
or a facility number."
msgstr "Aseta syslog-apuneuvot. Argumentti on yksi seuraavista: user,
daemon, auth, authpriv, mail, cron, local0 ... local7 (kirjainkoosta
riippuvia) tai apuneuvonumero."

#: dicod/main.c:1070
msgid "Prefix diagnostics messages with their severity."
msgstr "Liit=E4 diagnostiikkaviestien eteen niiden vakavuus."

#: dicod/main.c:1072
msgid "fmt"
msgstr "fmt"

#: dicod/main.c:1073
msgid "Set format string for access log file."
msgstr "Aseta muotomerkkijono k=E4ytt=F6lokitiedostolle."

#: dicod/main.c:1076
msgid "Set access log file name."
msgstr "Aseta k=E4ytt=F6lokitiedostonimi."

#: dicod/main.c:1078
msgid "Log session transcript."
msgstr "Tee loki istuntokopiosta."

#: dicod/main.c:1081
msgid "Store PID of the master process in this file."
msgstr "Tallenna is=E4nt=E4prosessin PID t=E4ss=E4 tiedostossa."

#: dicod/main.c:1083
#: dicod/main.c:1086
msgid "seconds"
msgstr "sekuntia"

#: dicod/main.c:1084
msgid "Wait this number of seconds for all children to terminate."
msgstr "Odota t=E4m=E4 sekuntim=E4=E4r=E4 kaikkien lapsiprosessien p=E4=E4t=
tymist=E4."

#: dicod/main.c:1087
msgid "Set inactivity timeout."
msgstr "Aseta joutilaisuusaikavalvonta."

#: dicod/main.c:1089
msgid "addr"
msgstr "osoite"

#: dicod/main.c:1089
msgid "Listen on these addresses."
msgstr "Kuuntele n=E4it=E4 osoitteita."

#: dicod/main.c:1092
msgid "Display this text in the initial 220 banner"
msgstr "N=E4yt=E4 t=E4m=E4 teksti alustavassa 220-banner-ilmoituksessa."

#: dicod/main.c:1095
msgid "Display this text in reply to the HELP command. If text begins
with a +, usual command summary is displayed before it."
msgstr "N=E4yt=E4 t=E4m=E4 teksti vastauksessa HELP-komentoon. Jos teksti
alkaa +-merkkill=E4, tavallinen komentoyhteenveto n=E4ytet=E4=E4n ennen sit=
=E4."

#: dicod/main.c:1098
msgid "Override the host name."
msgstr "Korvaa tietokonenimi."

#: dicod/main.c:1100
msgid "Request additional capabilities."
msgstr "Pyynt=F6 lis=E4kapasiteetista."

#: dicod/main.c:1102
#: dicod/main.c:1105
msgid "path"
msgstr "polku"

#: dicod/main.c:1103
msgid "List of directories searched for database modules."
msgstr "Tietokantamoduulien hakuhakemistojen luettelo."

#: dicod/main.c:1106
msgid "List of directories searched for database modules prior to the
default module directory"
msgstr "Luettelo hakemistoista, joista etsit=E4=E4n tietokantamoduuleja
ennen oletusmoduulihakemistoa"

#: dicod/main.c:1110
msgid "Set the name of the default matching strategy."
msgstr "Aseta oletust=E4sm=E4ysstrategian nimi."

#: dicod/main.c:1113
msgid "Provide timing information after successful completion of an operati=
on."
msgstr "Tarjoaa ajastustietoja toiminnan onnistuneen toteutuksen j=E4lkeen.=
"

#: dicod/main.c:1117
msgid "Set ACL to control visibility of all databases."
msgstr "Aseta ACL ohjaamaan kaikkien tietokantojen n=E4kyvyytt=E4."

#: dicod/main.c:1120
msgid "Apply this ACL to incoming connections."
msgstr "Sovella t=E4m=E4 ACL tuleville yhteyksille."

#: dicod/main.c:1122
msgid "Define a dictionary database."
msgstr "M=E4=E4rit=E4 sanakirjatietokanta."

#: dicod/main.c:1125
#: dicod/main.c:1128
#: dicod/main.c:1134
#: dicod/main.c:1141
msgid "name: string"
msgstr "nimi: merkkijono"

#: dicod/main.c:1125
msgid "Load a module instance."
msgstr "Lataa moduuli-ilmentym=E4."

#: dicod/main.c:1128
msgid "Define an ACL."
msgstr "M=E4=E4rit=E4 ACL."

#: dicod/main.c:1130
msgid "url: string"
msgstr "verkko-osoite: merkkijono"

#: dicod/main.c:1131
msgid "Define user database for authentication."
msgstr "M=E4=E4rit=E4 k=E4ytt=E4j=E4tietokanta todentamista varten."

#: dicod/main.c:1134
msgid "Define a command alias."
msgstr "M=E4=E4rit=E4 komentoalias."

#: dicod/main.c:1138
msgid "Control SASL authentication."
msgstr "Ohjaa SASL-todennusta."

#: dicod/main.c:1142
msgid "Additional configuration for strategy <name>"
msgstr "Lis=E4asetukset strategialle <nimi>"

#: dicod/main.c:1151
msgid ""
"Configuration file structure for dicod.\n"
"For more information, use `info dico configuration'."
msgstr ""
"Asetustiedostorakenne ohjelmalle dicod.\n"
"Lis=E4tietoja: k=E4yt=E4 =94info dico configuration=94."

#: cmdline.opt:32
msgid "FILE"
msgstr "TIEDOSTO"

#: cmdline.opt:32
msgid "Read this configuration file."
msgstr "Lue t=E4m=E4 asetustiedosto."

#: cmdline.opt:38
msgid "Operate in foreground."
msgstr "Toimi edustalla."

#: cmdline.opt:44
msgid "Output diagnostic to stderr."
msgstr "Tulosta diagnostiikkaviestit vakiovirheeseen."

#: cmdline.opt:50
msgid "Output diagnostic to syslog (default)."
msgstr "Tulosta diagnostiikkaviestit syslog-tiedostoon (oletus)."

#: cmdline.opt:56
msgid "Preprocess configuration file and exit"
msgstr "Esik=E4sittele asetustiedosto ja poistu"

#: cmdline.opt:62
msgid "PROG"
msgstr "OHJELMA"

#: cmdline.opt:62
msgid "Use PROG as a preprocessor for config file."
msgstr "K=E4yt=E4 OHJELMAa config-tiedoston esik=E4sittelij=E4n=E4."

#: cmdline.opt:68
msgid "Do not use external preprocessor."
msgstr "=C4l=E4 k=E4yt=E4 ulkoista esik=E4=E4nt=E4j=E4=E4."


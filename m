Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0NYF-0005vg-4R
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2012 20:32:55 -0500
Received: from eggs.gnu.org ([140.186.70.92]:36752)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S0NYC-0005vZ-JK
	for grub-devel@gnu.org; Wed, 22 Feb 2012 20:32:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S0NYB-0005wc-9w
	for grub-devel@gnu.org; Wed, 22 Feb 2012 20:32:52 -0500
Received: from nm21.bullet.mail.sp2.yahoo.com ([98.139.91.91]:44596)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S0NYA-0005wV-Sa
	for grub-devel@gnu.org; Wed, 22 Feb 2012 20:32:51 -0500
Received: from [98.139.91.70] by nm21.bullet.mail.sp2.yahoo.com with NNFMP;
	23 Feb 2012 01:32:49 -0000
Received: from [98.139.91.13] by tm10.bullet.mail.sp2.yahoo.com with NNFMP;
	23 Feb 2012 01:32:49 -0000
Received: from [127.0.0.1] by omp1013.mail.sp2.yahoo.com with NNFMP;
	23 Feb 2012 01:32:49 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 539769.77214.bm@omp1013.mail.sp2.yahoo.com
Received: (qmail 51798 invoked by uid 60001); 23 Feb 2012 01:32:49 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1329960769; bh=eRLFh0u0rqpE99u8Ga0elX/xl/Lm0WFWLWG9UIEY2t0=;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=LcKS1ST/h67dsk6RcQHs5lw1FfzmExWqZxMWoOJPRY1dBRWu0isXUDseV4vjkEadaWyt3olopYz7AOk2zKlCKdy9fFKq3fdIWdnd90ZYARJaBto2s0wp1kwiJ58DzYEr+svjtg6ZE67kVyhSpWvcoDdlBYIQIj4c0x8fAgqMnyI=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=XOExQecSbPSGnem554aDRpHjuZle9agr6Ii1eJ03dGHrqGflgpyf36SWnIv6wVFL3R7blCK/xfE0TgzJDYLcG1CG8yt42BjYr57AnakPh6FWanycdphl0Fa50Zd9NKEeys9XPmPgBApCfwrXTuBpewX96WaKvVnA9NQ3t+vNh4U=;
X-YMail-OSG: EJSVZm4VM1kVXvxDQU5aeSz8bpPjyZuMhSL7ymFNG5W7e9Q
	hDyYjPzLreJluv98csfzIoz0QdGNLHf9RuEH_NLVJ3HZ6K2tXc6leIM8Scmx
	f8hNtHFOrAg4yzjKBhmG45Cl.u0yG.2CY1JpOwBIAxdyoVL2DeuI6tPGFyAB
	pCL0V_ljFzMY6u.TowRJ26Y05kBq.Lc.3QT3kulCekKVr1MkTZOpdotmmQWa
	6q1YM26oUCMWhWxKmzxcKqeVU_N4J3kfVUiPUvi4jG6y.uJ84S16xb69d9be
	332nTglpl6ZGiUa9nlm4UBsDRcIxxiJrKnniJtCnpzwHkwa6B.YHeLm1fcWa
	.AYDjKWX5HPLZf2BRq5tV2df.OXTPlQovvT84l7WfiR6uN3KNnrZRYJyymOm
	uElPjFylsFa3kUHSsYt1elO8.WM93TVlerwDl178OUXJlwQ97mp8KaLu7cYz i1pDy
Received: from [190.213.201.176] by web113507.mail.gq1.yahoo.com via HTTP;
	Wed, 22 Feb 2012 17:32:49 PST
X-Mailer: YahooMailWebService/0.8.116.338427
References: <1329877070.93805.YahooMailNeo@web113507.mail.gq1.yahoo.com>
	<4F445FBD.3020109@gmail.com>
	<1329881776.85441.YahooMailNeo@web113509.mail.gq1.yahoo.com>
	<4F4465F3.3080502@gmail.com>
Message-ID: <1329960769.48061.YahooMailNeo@web113507.mail.gq1.yahoo.com>
Date: Wed, 22 Feb 2012 17:32:49 -0800 (PST)
From: Towheed Mohammed <towheedm@yahoo.com>
Subject: Re: grub-mkfont generate errors when converting truetype fonts
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4F4465F3.3080502@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.139.91.91
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 23 Feb 2012 01:32:54 -0000

Eliminating the codepoints produces 95 glyphs as expected.  Just that earli=
er versions produced 128 glyphs for 0x0-0x7f.=0A=0AAfter some extensive tes=
ting today, the problem may be with some distros ttf fonts.=0A=0A----- Orig=
inal Message -----=0AFrom: Vladimir '=CF=86-coder/phcoder' Serbinenko <phco=
der@gmail.com>=0ATo: The development of GNU GRUB <grub-devel@gnu.org>=0ACc:=
 Towheed Mohammed <towheedm@yahoo.com>=0ASent: Tuesday, February 21, 2012 1=
1:50 PM=0ASubject: Re: grub-mkfont generate errors when converting truetype=
 fonts=0A=0AOn 22.02.2012 04:36, Towheed Mohammed wrote:=0A> But as you can=
 see from the verbose output, because of these warnings, it produces only 9=
5 glyphs as opposed to the expected 128.=0AThe codepoint ranges 0-0x1f and =
0x7f are controls and have no glyph. Do =0Ayou have the comparison of glyph=
s in questions? What glitches do you see?=0A>=C2=A0 =C2=A0 As for the quali=
ty, it is much lower than the fonts produced by earlier versions.=0A>=0A> -=
---- Original Message -----=0A> From: Vladimir '=CF=86-coder/phcoder' Serbi=
nenko<phcoder@gmail.com>=0A> To: grub-devel@gnu.org=0A> Cc:=0A> Sent: Tuesd=
ay, February 21, 2012 11:23 PM=0A> Subject: Re: grub-mkfont generate errors=
 when converting truetype fonts=0A>=0A> On 22.02.2012 03:17, Towheed Mohamm=
ed wrote:=0A>> Whenever you grub-mkfont is used to convert truetype fonts t=
o PFF2 fonts, it generates several errors.=C2=A0 For example:=0A>> grub-mkf=
ont -v -s 12 -r 0x0-0x7F -o ~/Documents/dejavu-sans-12.pf2 /usr/share/fonts=
/truetype/ttf-dejavu/DejaVuSans.ttf=0A>> gives the following error:=0A> It'=
s not errors. Just warnings that the resulting pf2 will be of lesser qualit=
y than source TTF=0A>> This is a long-standing issue with grub-mkfont that =
started somewhere in the later releases of 1.98.=C2=A0 This never occurred =
in earlier releaes of 1.98.=0A> The earlier versions just ignored the featu=
res altogether. Newer report them but it's *warnings*, not errors.=0A>=0A>=
=0A> -- Regards=0A> Vladimir '=CF=86-coder/phcoder' Serbinenko=0A>=0A>=0A> =
_______________________________________________=0A> Grub-devel mailing list=
=0A> Grub-devel@gnu.org=0A> https://lists.gnu.org/mailman/listinfo/grub-dev=
el=0A>=0A>=0A> _______________________________________________=0A> Grub-dev=
el mailing list=0A> Grub-devel@gnu.org=0A> https://lists.gnu.org/mailman/li=
stinfo/grub-devel=0A=0A=0A-- =0ARegards=0AVladimir '=CF=86-coder/phcoder' S=
erbinenko=0A=0A=0A_______________________________________________=0AGrub-de=
vel mailing list=0AGrub-devel@gnu.org=0Ahttps://lists.gnu.org/mailman/listi=
nfo/grub-devel=0A


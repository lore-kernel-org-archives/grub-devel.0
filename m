Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S13ya-0002ZR-Qo
	for mharc-grub-devel@gnu.org; Fri, 24 Feb 2012 17:50:56 -0500
Received: from eggs.gnu.org ([208.118.235.92]:34792)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S13yY-0002ZL-DO
	for grub-devel@gnu.org; Fri, 24 Feb 2012 17:50:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S13yW-0002zV-V9
	for grub-devel@gnu.org; Fri, 24 Feb 2012 17:50:54 -0500
Received: from nm7-vm0.bullet.mail.sp2.yahoo.com ([98.139.91.192]:29299)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S13yW-0002zR-Ij
	for grub-devel@gnu.org; Fri, 24 Feb 2012 17:50:52 -0500
Received: from [98.139.91.63] by nm7.bullet.mail.sp2.yahoo.com with NNFMP;
	24 Feb 2012 22:50:51 -0000
Received: from [98.139.91.52] by tm3.bullet.mail.sp2.yahoo.com with NNFMP;
	24 Feb 2012 22:50:51 -0000
Received: from [127.0.0.1] by omp1052.mail.sp2.yahoo.com with NNFMP;
	24 Feb 2012 22:50:51 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 27467.85426.bm@omp1052.mail.sp2.yahoo.com
Received: (qmail 12579 invoked by uid 60001); 24 Feb 2012 22:50:50 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1330123850; bh=dYmSWLeDcxAJtnLBXYiNG5EBwlifgx+jw2SgZOC2SSk=;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=dowTaL5ioDHQYuWsidyCfiwh9jv8sDVQ0y2BffKRQHw5KwUiINd26wYj9k7qh8Uz3QbVeDNNdN9oUgMZjzuxyQRCOWFHbU18Hjd00S363yQIc2DZTHR/slrsfMXlt2/Dh3uSP/8sww2pHyap9pdJC5U8g7UvzEPyPbAjOasUtjQ=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=lraD5ILOsNEiiTPVJMC19HET2Y3076UdbFGKQ/ThDEGxTPIzLV50aeyRRoC3YSwoV5iLxO778gCHUfBwefRRsNRFH0a1jrTO2hUfXTdTSqrYTdaOTj81EZVt1MPACZLbutW9QOiZsuBE1kSHYb0R6l8IJDdVvIJ+SjfmyEWTzIk=;
X-YMail-OSG: s5D8BY8VM1lXPJWmtNd2jcXeu.WhEHvitpWUynsWJUY0X3E
	Ssy6dtUvuUZkQ60.86BrDzaiAu13wTZvxawfZWqGfV52J_tExPll2X4ZT3pU
	RlJ49WzcmbLdiPxIhw1Z2kYV4VXAhdpq57nJSOA3nqc7bSXpi5etumbbjf4j
	A5KfpljY2MLV1EXj4D0Xn5HMS5JV9ZyhclhIH0i41YWYnWnQ7a2EUM5i396o
	Yvin7F0ccG_Km_lVk2mauEcWPYgw1jNVEO8P32owA5TbkWIzdqEYax_Fb4Es
	uGE.ScVV6t_y6D5OOOMIm0Zl_f4kQIQqeSGnamLmA7eQbp4_8q7ibZmI6YHT
	pnUlgNYW2sehsal1KECvg7M3wQ62Bq1Ft4A1NMYAfiVbfMmrX4bfxp687xj4
	aQQlPlGvxHtdiQCwOrjiDrG.e2YgzVDyXfOr3z5cxK5IpGNKVqNHz142e5p6 ZnQWe
Received: from [190.213.201.176] by web113501.mail.gq1.yahoo.com via HTTP;
	Fri, 24 Feb 2012 14:50:49 PST
X-Mailer: YahooMailWebService/0.8.116.338427
References: <1329961829.75149.YahooMailNeo@web113502.mail.gq1.yahoo.com>
	<4F45CD9F.7020408@gmail.com>
	<1330046651.95459.YahooMailNeo@web113503.mail.gq1.yahoo.com>
	<4F473FE2.7050301@gmail.com>
Message-ID: <1330123849.11966.YahooMailNeo@web113501.mail.gq1.yahoo.com>
Date: Fri, 24 Feb 2012 14:50:49 -0800 (PST)
From: Towheed Mohammed <towheedm@yahoo.com>
Subject: Re: The submenu command shows a text-based menu when using a GFX
	theme.
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4F473FE2.7050301@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.139.91.192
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
X-List-Received-Date: Fri, 24 Feb 2012 22:50:55 -0000

submenu "xyz" {=0A    theme=3D...=0A}=0A=0ASo we can say it's a feature.  W=
ell then, could it be patched thus:=0A=0A1. If the user specifies a new the=
me for the submenu, load the new theme. The flicker is then not apparent as=
 the new theme is loaded.=0A=0A2. If the user wishes to use the currently l=
oaded theme for the submenu, then simply load the menuentry items of the su=
bmenu without reloading the theme.=0A=0AThis way, the screen flicker become=
s non-existent/non-apparent.=0A=0AIn either case though, the terminal-windo=
w should never be seen when descending into the submenu as it is now.  The =
terminal-window should only be shown when a menuentry item is selected or t=
he user wishes to edit the commands or drop to the command-line.=0A=0AThank=
 you =0ATowheed Mohammed=0A=0A----- Original Message -----=0AFrom: Vladimir=
 '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>=0ATo: The developmen=
t of GNU GRUB <grub-devel@gnu.org>=0ACc: =0ASent: Friday, February 24, 2012=
 3:44 AM=0ASubject: Re: The submenu command shows a text-based menu when us=
ing a GFX theme.=0A=0AOn 24.02.2012 02:24, Towheed Mohammed wrote:=0A> Whil=
e 'export theme' fixes the issue more elegantly than what I had, it still r=
esults in the theme reloading when the submenu menuentry is selected.=C2=A0=
 Reloading of the theme results in a screen flicker as the terminal window =
is shown before the theme reloads.=0A>=0A> I cannot code in C nor do I prof=
ess to be anywhere close to scripting as you guys, but I think a better sol=
ution to fixing the submenu issue would be from source code.=0A>=0A> Is it =
at all possible to simply load the menuentry items under the submenu comman=
d without having to reload the entire theme?=C2=A0 If it can be done, would=
n't it prevent the flicker seen as the theme reloads?=0AProblem is that it'=
s possible to do something like:=0Asubmenu "xyz" {=0A=C2=A0 =C2=A0 theme=3D=
...=0A}=0AAnd thus change the theme for submenu.=0A> While at it, could you=
 also please fix the keyboard lag that results when a gfx theme is used.=C2=
=A0 This is an issue with many users of gfx themes .=0A>=0A> Thank you.=0A>=
=0A> Towheed Mohammed=0A>=0A> ----- Original Message -----=0A> From: Vladim=
ir '=CF=86-coder/phcoder' Serbinenko<phcoder@gmail.com>=0A> To: grub-devel@=
gnu.org=0A> Cc:=0A> Sent: Thursday, February 23, 2012 1:24 AM=0A> Subject: =
Re: The submenu command shows a text-based menu when using a GFX theme.=0A>=
=0A> On 23.02.2012 02:50, Towheed Mohammed wrote:=0A>> If a gfx theme is be=
ing used and the submenu command is used to show a submenu, the submenu doe=
s not use the gfx theme.=C2=A0 Instead a text-based menu is shown.=C2=A0 Th=
e only way a regular user can workaround this at the moment is to reload th=
e theme after the submenu menuentry item is selected.=0A>>=0A>> In Ubuntu's=
 (about the only distro that uses the submenu command at this time) use of =
the submenu in 10_linux:=0A>>=0A>>=C2=A0 =C2=A0 =C2=A0 if [ "$list" ]&&=C2=
=A0  ! $in_submenu; then=0A>>=C2=A0 =C2=A0 =C2=A0 =C2=A0 in_submenu=3D:=0A>=
>=C2=A0 =C2=A0 =C2=A0 fi=0A>>=0A>> A regular user must patch 10_linux thus:=
=0A>>=0A>>=C2=A0 =C2=A0 =C2=A0 if [ "$list" ]&&=C2=A0  ! $in_submenu; then=
=0A>>=C2=A0 =C2=A0 =C2=A0 =C2=A0 echo "submenu \"Previous Linux versions\" =
--class submenu {"=0A>>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if [ "x$GR=
UB_THEME" !=3D x ]&&=C2=A0  [ -f "$GRUB_THEME" ] \=0A>>=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &&=C2=A0  is_path_readable_by_grub "$GR=
UB_THEME"; then=0A>>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 prepare_grub_to_access_device `${grub_probe} --target=3Ddevice "$GRUB_THEM=
E"`=0A>>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cat<<=C2=A0=
  EOF=0A>> set theme=3D(\$root)`make_system_path_relative_to_its_root $GRUB=
_THEME`=0A>> EOF=0A>>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fi=0A>>=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 in_submenu=3D:=0A>>=C2=A0 =C2=A0 =C2=A0 fi=0A> Wha=
t a perfect example of overengineering just to compensate for missing=0A> "=
export theme". I've fixed it in trunk=0A>> to reload the theme and have a t=
hemed submenu.=0A>>=0A>> Will this be fixed in the 2.00 release?=0A>>=0A>>=
=0A>> _______________________________________________=0A>> Grub-devel maili=
ng list=0A>> Grub-devel@gnu.org=0A>> https://lists.gnu.org/mailman/listinfo=
/grub-devel=0A>>=0A>=0A=0A=0A-- =0ARegards=0AVladimir '=CF=86-coder/phcoder=
' Serbinenko=0A=0A=0A_______________________________________________=0AGrub=
-devel mailing list=0AGrub-devel@gnu.org=0Ahttps://lists.gnu.org/mailman/li=
stinfo/grub-devel=0A


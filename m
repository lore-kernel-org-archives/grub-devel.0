Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MHhnk-0001AX-Nz
	for mharc-grub-devel@gnu.org; Fri, 19 Jun 2009 13:22:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MHhni-00019D-LP
	for grub-devel@gnu.org; Fri, 19 Jun 2009 13:22:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MHhne-00016T-Um
	for grub-devel@gnu.org; Fri, 19 Jun 2009 13:22:54 -0400
Received: from [199.232.76.173] (port=34165 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MHhne-00016L-LT
	for grub-devel@gnu.org; Fri, 19 Jun 2009 13:22:50 -0400
Received: from mail-fx0-f224.google.com ([209.85.220.224]:54904)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MHhne-0000v5-2g
	for grub-devel@gnu.org; Fri, 19 Jun 2009 13:22:50 -0400
Received: by fxm24 with SMTP id 24so2607776fxm.42
	for <grub-devel@gnu.org>; Fri, 19 Jun 2009 10:22:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=VfCNU9FPaQQ6idSPaEukoxjvUVz1PR1A2YGCukDc8BU=;
	b=rrBbb3bAxppijEAFeO5oBqdHwl/xmZyYozvtKm5wEVd3USyMtvfhgx2zdW2SD6kSMC
	BupqIiTX3m6iIbombHyyo4xAo0It7bjOvVcnE1/AyoNvWZCLYU43JqBpaB2g1Okgu/ZG
	XjJJAhQ43D4Rvs3O3hz4dp5eXu3uhCnqmsjl4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Sa60wLOZipT4ThktHPZdiKWBElskkGsyIxCNfTJhZgQGlzej2a2T3yVAAtf3SMtrl2
	ZDJxqTOxP9fiSxHwX3YwIGHkSivdEbiCXWvf/+iUd1ZkTbf5rVUnD4Y5s3pOCbv26wvP
	ZEO4S+6JlEQ+Rv0kw7ToQ8VW+axCOVnsOMGo8=
MIME-Version: 1.0
Received: by 10.204.63.208 with SMTP id c16mr2771207bki.131.1245432168681; 
	Fri, 19 Jun 2009 10:22:48 -0700 (PDT)
In-Reply-To: <20090618210736.GB20132@pina.cat>
References: <20090616214709.GA31314@pina.cat>
	<d7ead6de0906170437g7472867nb28bf201160f64d4@mail.gmail.com>
	<20090617202913.GA4085@pina.cat> <20090618133828.GA20069@thorin>
	<d7ead6de0906180745j8349ce5idd0d5aefeb84acc8@mail.gmail.com>
	<20090618210736.GB20132@pina.cat>
Date: Fri, 19 Jun 2009 19:22:48 +0200
Message-ID: <d7ead6de0906191022k75e2d8b1y6c97db5561873438@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636c5a2b30191e3046cb6c61d
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Fw: gettext support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Jun 2009 17:22:54 -0000

--001636c5a2b30191e3046cb6c61d
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Thu, Jun 18, 2009 at 11:07 PM, Carles Pina i Estany <carles@pina.cat>wrote:

>
> Hi,
>
> On Jun/18/2009, Vladimir 'phcoder' Serbinenko wrote:
>
> > If you want I'll add compilation po to mo to build system.
>
> this would be very nice and speed up the process :-)
>
> As it's written in the TODO in grub/po, we need:
>
> -Compile all .po to .mo (msgfmt $LANG.po -o $LANG.mo) (during the make
> of Grub?)
>
> -Copy to /usr/share/locale/$LANG/LC_MESSAGES/grub.mo (or
>  /usr/local/share/locale/$LANG/LC_MESSAGES/..., so $prefix...)
> ((Well, now with the last changes I suggest to copy *.mo to
> $prefix/locale/ :-) ))

In my git repository you can find a possible way how to do it (branch
for-carles). There is a possibility with minimal modification to copy
languages to both ls /usr/local/lib/grub/<platform>/ and $prefix like it's
the case with modules. It still needs work because I haven't updated non
i386-pc scripts yet and because putting to lib/grub/platform is
inappropriate. But you can already get the idea Would it be ok if it will go
to /usr/local/share/grub and $prefix/locale ? Can you make gettext in
utilities to use /usr/local/share/grub/$LANG.mo

>
>
> -Make uptrans should execute:
> uptrans:
>       xgettext -k_ -LC -o - `find "$(srcdir)/" -name '*.c'` -o po/grub.pot
>       xgettext -k_ -Lshell -o - $(GRUBD)/* -j -o po/grub.pot
>
This will need to be adjusted to use DISTLIST

>
> (first line generates the new po template from the *.c files and otehr
> one from the grub.d scripts)
>
> Then we have other things to do, like be sure that the scripts that
> generates grub.cfg are using the appropiate location of the files. For
> example, 10_linux.d is using $eval_gettext, and the system has the
> grub-gettext_lib.in that setups some paths and includes gettext.sh (this
> is a generic script that comes with gettext-base package).
>
> Maybe we can, now (next days) add gettext support in Grub booting time
> and then to the scripts?
>
Works for me

>
> --
> Carles Pina i Estany
>        http://pinux.info
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001636c5a2b30191e3046cb6c61d
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Thu, Jun 18, 2009 at 11:07 PM, Carles=
 Pina i Estany <span dir=3D"ltr">&lt;carles@pina.cat&gt;</span> wrote:<br><=
blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 2=
04, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
Hi,<br>
<div class=3D"im"><br>
On Jun/18/2009, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
<br>
&gt; If you want I&#39;ll add compilation po to mo to build system.<br>
<br>
</div>this would be very nice and speed up the process :-)<br>
<br>
As it&#39;s written in the TODO in grub/po, we need:<br>
<br>
-Compile all .po to .mo (msgfmt $LANG.po -o $LANG.mo) (during the make<br>
of Grub?)<br>
<br>
-Copy to /usr/share/locale/$LANG/LC_MESSAGES/grub.mo (or<br>
=A0/usr/local/share/locale/$LANG/LC_MESSAGES/..., so $prefix...)<br>
((Well, now with the last changes I suggest to copy *.mo to<br>
$prefix/locale/ :-) ))</blockquote><div>In my git repository you can find a=
 possible way how to do it (branch for-carles). There is a possibility with=
 minimal modification to copy languages to both ls /usr/local/lib/grub/&lt;=
platform&gt;/ and $prefix like it&#39;s the case with modules. It still nee=
ds work because I haven&#39;t updated non i386-pc scripts yet and because p=
utting to lib/grub/platform is inappropriate. But you can already get the i=
dea Would it be ok if it will go to /usr/local/share/grub and $prefix/local=
e ? Can you make gettext in utilities to use /usr/local/share/grub/$LANG.mo=
</div>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
<br>
-Make uptrans should execute:<br>
uptrans:<br>
 =A0 =A0 =A0 xgettext -k_ -LC -o - `find &quot;$(srcdir)/&quot; -name &#39;=
*.c&#39;` -o po/grub.pot<br>
 =A0 =A0 =A0 xgettext -k_ -Lshell -o - $(GRUBD)/* -j -o po/grub.pot<br>
</blockquote><div>This will need to be adjusted to use DISTLIST<br></div><b=
lockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 20=
4, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
(first line generates the new po template from the *.c files and otehr<br>
one from the grub.d scripts)<br>
<br>
Then we have other things to do, like be sure that the scripts that<br>
generates grub.cfg are using the appropiate location of the files. For<br>
example, 10_linux.d is using $eval_gettext, and the system has the<br>
<a href=3D"http://grub-gettext_lib.in" target=3D"_blank">grub-gettext_lib.i=
n</a> that setups some paths and includes gettext.sh (this<br>
is a generic script that comes with gettext-base package).<br>
<br>
Maybe we can, now (next days) add gettext support in Grub booting time<br>
and then to the scripts?<br>
<div class=3D"im"></div></blockquote><div>Works for me <br></div><blockquot=
e class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204);=
 margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class=3D"im"><br>
--<br>
Carles Pina i Estany<br>
 =A0 =A0 =A0 =A0<a href=3D"http://pinux.info" target=3D"_blank">http://pinu=
x.info</a><br>
<br>
<br>
_______________________________________________<br>
</div><div><div></div><div class=3D"h5">Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br><br>Personal git repository: <a hr=
ef=3D"http://repo.or.cz/w/grub2/phcoder.git">http://repo.or.cz/w/grub2/phco=
der.git</a><br>


--001636c5a2b30191e3046cb6c61d--



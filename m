Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1delqV-0008IE-AL
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 13:29:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46086)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1delqP-0008CB-0W
	for grub-devel@gnu.org; Mon, 07 Aug 2017 13:29:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1delqJ-0004fX-OD
	for grub-devel@gnu.org; Mon, 07 Aug 2017 13:29:33 -0400
Received: from mail-yw0-x230.google.com ([2607:f8b0:4002:c05::230]:34638)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1delqJ-0004fI-KG
	for grub-devel@gnu.org; Mon, 07 Aug 2017 13:29:27 -0400
Received: by mail-yw0-x230.google.com with SMTP id s143so6904117ywg.1
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 10:29:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=t+tyYsaZggc5PPDTsLI59z9KCkVqhxk5jBVZDw614mI=;
	b=Dljw54uvHLN2U1Du7/DKIuuKoetCIbqdhpxVs6YGo1c+GiJbsnYO29CtW3lQQYp4hq
	75C6Vc/mrCQ+5n8y+dSTah8Sc6cQs8iIhC5YwDgoyuc8J2MHe0OCA/EQd19FZ4UrNiib
	6R3NehNRQQBKNIGulh6/5wI/6Xbt4XaGY/fwrLcpeU6zcQebRDSJsiH97z+IqThmkuJz
	gGv0TxbgauarDrkyNBmTLztBAzpHqmcGiBrs5RCZzTDgRjQIkw/FFNFn0ktH4c0sFnH8
	1vA7lPQ/miYTvO5+CjX1enw3xo2Y8QiL4nTFjrVk+gk0jZwCtgpcWCWN9nF5s5E15IMQ
	t26Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=t+tyYsaZggc5PPDTsLI59z9KCkVqhxk5jBVZDw614mI=;
	b=GTJ2VXRJBmwl6vj138CxAh4tUeCAGqgEGImFG4ZzSk3Jg4MOFma3Zz/Cjf30bhV/A7
	jH+U6mdZSVDwja8Uxa1GgDtn2Le5BH/5St+9pm2PuzzQvqwVZaKvaT2O1+hjnEW/30Bk
	smcNgfpOeMpirWOUUEeb13u+bivqomSC2u4D50E4vodf8byig7peH9yAQYs0hWj+SgGq
	RClY5uAgmEz9bjshPcAYbj732Y6v9y6Ws/+M3nXZEcFkS1tLp+l372G6za5/R6tqBa9x
	iKin0lfdqrAGawRPpCNmkDsJgUQOT6DAEt4gxm4M2mbHEn9xynbzUbTM03jPj6eHhJ9F
	PIlQ==
X-Gm-Message-State: AHYfb5iZ0M8d5mejsAMvX+0/CIgXf+a2G5XMXJOY3Z8UhWkCxskM2JhH
	YyKh5QWwKPkBo2bZB6jEpMOCp8wjU+Vs
X-Received: by 10.37.197.211 with SMTP id v202mr1076189ybe.268.1502126966631; 
	Mon, 07 Aug 2017 10:29:26 -0700 (PDT)
MIME-Version: 1.0
References: <8547b92e-8df0-63a5-25bb-29a85921f418@akeo.ie>
	<CAEaD8JMNcTotU=W5CUohuQt6oSR4yxpoVUs65fJmkeMkE0q1_w@mail.gmail.com>
	<76c07312-6053-0b9c-e456-c8fa4e457e47@akeo.ie>
In-Reply-To: <76c07312-6053-0b9c-e456-c8fa4e457e47@akeo.ie>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 17:29:16 +0000
Message-ID: <CAEaD8JNgLOKrWehiwSHnAC6zY8iDUFtE9kW5NYb0+knJhk573Q@mail.gmail.com>
Subject: Re: [PATCHv2 2/3] core: use GRUB_TERM_ definitions when handling term
	characters
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="94eb2c1471aa40f37c05562d308a"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::230
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Aug 2017 17:29:38 -0000

--94eb2c1471aa40f37c05562d308a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le Mon, Aug 7, 2017 =C3=A0 6:22 PM, Pete Batard <pete@akeo.ie> a =C3=A9crit=
 :

> This is the updated proposal from the original "[PATCH 2/3] crypto:
> switch nonstandard escape sequence to its hex value".
>
> Following up on Vladimir's comments, I decided to look up all the GRUB
> sources where key/term entries were being compared to '\e', and replaced
> those with GRUB_TERM_ESC, with GRUB_TERM_ESC changed to use a hex value.
>
> To be consistent, since we also have definitions for GRUB_TERM_BACKSPACE
> and GRUB_TERM_TAB in term.h, this patch also replaces '\b' and '\t'
> where appropriate (i.e. mostly for keypress validation, but not for
> printed output).

In several places it was misused. I've thrown them away and committed the
rest

> Obviously the result is that quite a few more files are
> affected compared to the original patch.
>
> As per this proposal, the only files that are still being left with '\e'
> sequences are argp-fmtstream.c in gnulib, since I'm not too sure of its
> use and thought it better to leave it alone, as well as terminfo.c which
> also contains a series of Escape sequences (e.g. "\e[H\e[J") that I'm
> not too concerned about.
>
> The last thing I'll point out is that, because term.h is included as
> part of normal.h, there wasn't any need to add new #include directives
> for the GRUB_TERM_ defs. Of course, this patch was also validated to
> confirm it doesn't break compilation.
>
> Regards,
>
> /Pete
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c1471aa40f37c05562d308a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=
=A0Mon, Aug 7, 2017 =C3=A0=C2=A06:22 PM, Pete Batard &lt;<a href=3D"mailto:=
pete@akeo.ie">pete@akeo.ie</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex">This is the updated proposal from the original &quot;[P=
ATCH 2/3] crypto:<br>
switch nonstandard escape sequence to its hex value&quot;.<br>
<br>
Following up on Vladimir&#39;s comments, I decided to look up all the GRUB<=
br>
sources where key/term entries were being compared to &#39;\e&#39;, and rep=
laced<br>
those with GRUB_TERM_ESC, with GRUB_TERM_ESC changed to use a hex value.<br=
>
<br>
To be consistent, since we also have definitions for GRUB_TERM_BACKSPACE<br=
>
and GRUB_TERM_TAB in term.h, this patch also replaces &#39;\b&#39; and &#39=
;\t&#39;<br>
where appropriate (i.e. mostly for keypress validation, but not for<br>
printed output).</blockquote><div>In several places it was misused. I&#39;v=
e thrown them away and committed the rest=C2=A0</div><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex"> Obviously the result is that quite a few more files are<br>
affected compared to the original patch.<br>
<br>
As per this proposal, the only files that are still being left with &#39;\e=
&#39;<br>
sequences are argp-fmtstream.c in gnulib, since I&#39;m not too sure of its=
<br>
use and thought it better to leave it alone, as well as terminfo.c which<br=
>
also contains a series of Escape sequences (e.g. &quot;\e[H\e[J&quot;) that=
 I&#39;m<br>
not too concerned about.<br>
<br>
The last thing I&#39;ll point out is that, because term.h is included as<br=
>
part of normal.h, there wasn&#39;t any need to add new #include directives<=
br>
for the GRUB_TERM_ defs. Of course, this patch was also validated to<br>
confirm it doesn&#39;t break compilation.<br>
<br>
Regards,<br>
<br>
/Pete<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--94eb2c1471aa40f37c05562d308a--


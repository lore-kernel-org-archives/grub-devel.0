Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YzQM5-00033r-NR
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2015 10:06:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35175)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YzQLz-00031m-57
	for grub-devel@gnu.org; Mon, 01 Jun 2015 10:06:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YzQLx-0000KQ-Sz
	for grub-devel@gnu.org; Mon, 01 Jun 2015 10:06:11 -0400
Received: from mail-wi0-x22d.google.com ([2a00:1450:400c:c05::22d]:37002)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YzQLx-0000KI-JL
	for grub-devel@gnu.org; Mon, 01 Jun 2015 10:06:09 -0400
Received: by wifw1 with SMTP id w1so106764033wif.0
	for <grub-devel@gnu.org>; Mon, 01 Jun 2015 07:06:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=1rjCpAUmi1L1Zwt/r98GBbmQ3hwhO+o5520JfLeQfzo=;
	b=ukEUkSkVPZdQCsDExO8Dm0GkG4VtbOUMjNylGhdAFKKe6NSYI3NsDCTh9Y5XNeSAO/
	ApOvzSyAVg37IDjEgZ76YS19QNBhG3RsEZcpDULy4zXjrePaRfdREPIZJlBpzT1zY32U
	qiXBXApxUVSpdQUybcWwo0ZI1B4YOUM1aU3Snbx6KHwgvqoSl8N8VgouSFc7gMLcpqDA
	YushHX07TlP1UGgiH4sQq1IOP/aFop8SMSrQDUmSjB/ETgdmCP19RVuYiCDqlU0zaM4X
	GjoBVFJ4Liu8myCoMTsiNdlOfWepaUOj5Tnn5MiRrnaOGjYujwuZ1UjqUGthEM4KUCil
	fogg==
MIME-Version: 1.0
X-Received: by 10.194.82.38 with SMTP id f6mr39822114wjy.16.1433167567952;
	Mon, 01 Jun 2015 07:06:07 -0700 (PDT)
Received: by 10.27.85.79 with HTTP; Mon, 1 Jun 2015 07:06:07 -0700 (PDT)
Received: by 10.27.85.79 with HTTP; Mon, 1 Jun 2015 07:06:07 -0700 (PDT)
In-Reply-To: <20150601132550.GG8790@bivouac.eciton.net>
References: <1432225728-14020-1-git-send-email-dann.frazier@canonical.com>
	<20150530090000.458bb546@opensuse.site>
	<20150601132550.GG8790@bivouac.eciton.net>
Date: Mon, 1 Jun 2015 16:06:07 +0200
Message-ID: <CAEaD8JMS=aMuC7VCZDifMDJdhTA6fEv-O3wpoDgjqn12tbxWRg@mail.gmail.com>
Subject: Re: [PATCH] arm64/setjmp: Add missing license macro
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bf0bfc2caabe6051775533c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22d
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
X-List-Received-Date: Mon, 01 Jun 2015 14:06:16 -0000

--047d7bf0bfc2caabe6051775533c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead
On Jun 1, 2015 3:33 PM, "Leif Lindholm" <leif.lindholm@linaro.org> wrote:

> On Sat, May 30, 2015 at 09:00:00AM +0300, Andrei Borzenkov wrote:
> > Leif, any comments? You are the author of it, was GRUB_MOD_LICENSE
> > omission intentional or by accident?
>
> Apologies - entirely accidental.
>
> Can I push Dann's fix?
>
> > =D0=92 Thu, 21 May 2015 10:28:48 -0600
> > dann frazier <dann.frazier@canonical.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:
> >
> > > Including the setjmp module in an arm64-efi image will cause it to
> > > immediately exit with an "incompatible license" error.
> > >
> > > The source file includes a GPLv3+ boilerplate, so fix this by
> declaring a
> > > GPLv3+ license using the GRUB_MOD_LICENSE macro.
> > >
> > > Signed-off-by: dann frazier <dann.frazier@canonical.com>
> > > ---
> > >  grub-core/lib/arm64/setjmp.S | 2 ++
> > >  1 file changed, 2 insertions(+)
> > >
> > > diff --git a/grub-core/lib/arm64/setjmp.S
> b/grub-core/lib/arm64/setjmp.S
> > > index adaafe4..eabfd99 100644
> > > --- a/grub-core/lib/arm64/setjmp.S
> > > +++ b/grub-core/lib/arm64/setjmp.S
> > > @@ -17,8 +17,10 @@
> > >   */
> > >
> > >  #include <grub/symbol.h>
> > > +#include <grub/dl.h>
> > >
> > >     .file   "setjmp.S"
> > > +GRUB_MOD_LICENSE "GPLv3+"
> > >     .text
> > >
> > >  /*
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bf0bfc2caabe6051775533c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Go ahead</p>
<div class=3D"gmail_quote">On Jun 1, 2015 3:33 PM, &quot;Leif Lindholm&quot=
; &lt;<a href=3D"mailto:leif.lindholm@linaro.org">leif.lindholm@linaro.org<=
/a>&gt; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Sa=
t, May 30, 2015 at 09:00:00AM +0300, Andrei Borzenkov wrote:<br>
&gt; Leif, any comments? You are the author of it, was GRUB_MOD_LICENSE<br>
&gt; omission intentional or by accident?<br>
<br>
Apologies - entirely accidental.<br>
<br>
Can I push Dann&#39;s fix?<br>
<br>
&gt; =D0=92 Thu, 21 May 2015 10:28:48 -0600<br>
&gt; dann frazier &lt;<a href=3D"mailto:dann.frazier@canonical.com">dann.fr=
azier@canonical.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt;<br>
&gt; &gt; Including the setjmp module in an arm64-efi image will cause it t=
o<br>
&gt; &gt; immediately exit with an &quot;incompatible license&quot; error.<=
br>
&gt; &gt;<br>
&gt; &gt; The source file includes a GPLv3+ boilerplate, so fix this by dec=
laring a<br>
&gt; &gt; GPLv3+ license using the GRUB_MOD_LICENSE macro.<br>
&gt; &gt;<br>
&gt; &gt; Signed-off-by: dann frazier &lt;<a href=3D"mailto:dann.frazier@ca=
nonical.com">dann.frazier@canonical.com</a>&gt;<br>
&gt; &gt; ---<br>
&gt; &gt;=C2=A0 grub-core/lib/arm64/setjmp.S | 2 ++<br>
&gt; &gt;=C2=A0 1 file changed, 2 insertions(+)<br>
&gt; &gt;<br>
&gt; &gt; diff --git a/grub-core/lib/arm64/setjmp.S b/grub-core/lib/arm64/s=
etjmp.S<br>
&gt; &gt; index adaafe4..eabfd99 100644<br>
&gt; &gt; --- a/grub-core/lib/arm64/setjmp.S<br>
&gt; &gt; +++ b/grub-core/lib/arm64/setjmp.S<br>
&gt; &gt; @@ -17,8 +17,10 @@<br>
&gt; &gt;=C2=A0 =C2=A0*/<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 #include &lt;grub/symbol.h&gt;<br>
&gt; &gt; +#include &lt;grub/dl.h&gt;<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0.file=C2=A0 =C2=A0&quot;setjmp.S&quot;<br>
&gt; &gt; +GRUB_MOD_LICENSE &quot;GPLv3+&quot;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0.text<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 /*<br>
&gt;<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--047d7bf0bfc2caabe6051775533c--


Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ay4Iv-00089f-T9
	for mharc-grub-devel@gnu.org; Wed, 04 May 2016 17:25:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52847)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amworsley@gmail.com>) id 1ay4Ic-0007To-TB
	for grub-devel@gnu.org; Wed, 04 May 2016 17:25:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <amworsley@gmail.com>) id 1ay4IQ-0008Tu-Ui
	for grub-devel@gnu.org; Wed, 04 May 2016 17:25:33 -0400
Received: from mail-oi0-x236.google.com ([2607:f8b0:4003:c06::236]:33333)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amworsley@gmail.com>) id 1ay4IP-0008EX-Ko
	for grub-devel@gnu.org; Wed, 04 May 2016 17:25:26 -0400
Received: by mail-oi0-x236.google.com with SMTP id v145so81365452oie.0
	for <grub-devel@gnu.org>; Wed, 04 May 2016 14:25:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=38uQBxeggHpqHXuyufgXdF8K1W8MzWud7jsNuzT/31Q=;
	b=puLxq35xVPQ1/Uxob4bFLwkM7FkFAaKMvPxdjJsSwYWC7ohQZlJ8q8+pRFiBYUnr7U
	9NgDOoo1FYyRg4JoEi1siSkgXDpXxDYLhkiALNk/xXeBLA2A2VtAsFjSmqvKZas44ykA
	E2jDm4UFQMCw7I753VxXhnGKJSIvcqk9PnrObKjlgXTazBnjc6n+swMAvNBY6IVFNz8g
	WwHhjJd/TrXLUj8Rupz6FZELpasXj/B5MKUaApGcweBhFGiwBy9ohAwCPS5JpLxHd8vf
	W373QYv05fDfToY7VKOMUgEmppGTLvDvAXZiRJEf1ldg6ura+jnprtZxcCaVStNrwkMk
	k8HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=38uQBxeggHpqHXuyufgXdF8K1W8MzWud7jsNuzT/31Q=;
	b=E21ufIMT7zga8OlGSGOwt88zhRBPKm/BoN6qhGXUztTOYVHm3y3c2Z6vlLvhylVBpF
	cyilfiNQ8rXEOBhel/CPm9BVI/BoMpQ1SytCAMUvnX6DDyHzF0cQvegBp1Gj9Ln/xaC5
	HAC34ZO3TYKvc6UEyExIZzcwlRsXHnzyU4kIKcWQBToK8OE/7ykpMtbZ0JubjdVDMOUl
	khNNXGVWAG7SudXFgyYFeQRbKqsiwduM1l+e4gHdXs3R/cu7DcOnl40J80a0GT+gESms
	NjydI0gCI8i5fIDxRDxzqzrZtlBWzwwW788EQlKIp/r+PKCnjI68RLIG0Ahi5Frw/DGa
	AjyQ==
X-Gm-Message-State: AOPr4FUEXLZAXwGfh/2tc3a8fQDfRg+zOvFbftRx77acPfQ3hr27oQQawlCbFjIQK1SnWKlrejACMift8kTbqA==
MIME-Version: 1.0
X-Received: by 10.202.61.197 with SMTP id k188mr5289971oia.203.1462397106882; 
	Wed, 04 May 2016 14:25:06 -0700 (PDT)
Received: by 10.202.79.5 with HTTP; Wed, 4 May 2016 14:25:06 -0700 (PDT)
In-Reply-To: <572844F3.9030107@gmail.com>
References: <CA+Y=x3k=_3_cCyo06bBRYDT9TXbBUs3KOrUxR044J4RwE2YEnA@mail.gmail.com>
	<572844F3.9030107@gmail.com>
Date: Thu, 5 May 2016 07:25:06 +1000
Message-ID: <CA+Y=x3mvFSpFPmUdvhX=9qJTqRxYYNnirJPAQzHpUhytwvEwVA@mail.gmail.com>
Subject: Re: man page improvements
From: Andrew Worsley <amworsley@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113dcfc813940805320adc7f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::236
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
X-List-Received-Date: Wed, 04 May 2016 21:25:55 -0000

--001a113dcfc813940805320adc7f
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Thank-you for your reply. I will try to follow your advice and not
make a general man page although I think it would help.

On 3 May 2016 at 16:28, Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> 30.04.2016 12:48, Andrew Worsley =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> =E2=80=8B...
>
> > So not wanting to waste my time or other people I thought I should ask
> > about what would be acceptable prior to do significant work.
> >
>
> I would rather see time spent on improving texinfo documentation.
>
> > I understand that any extensions might create additional work for
> > translators.
> >
> > I am suggesting either:
> >
> > 1. A generic top level man page "grub.1 "which you get by running "man
> > grub" that gives a summary of all the commands plus a brief summary on
> how
> > to perform basic install and recovery.
> >
>
> We have texinfo documentation for it. I do not see any need to duplicate
> efforts (we do not have that much resources)
> =E2=80=8B.
>

=E2=80=8B
I have
=E2=80=8Bgenerated pdf's from
 grub.texi and grub-dev.texi and will
read them for details but I haven't seen them packaged for debian
so I am not sure how people who install grub would access these easily.=E2=
=80=8B

=E2=80=8BHence improving the generated man pages, which is all that is inst=
alled,
is important.
=E2=80=8B

> =E2=80=8B
>
> > Or
> >
> > 2. Extending the --help information of each command with a basic exampl=
e
> or
> > two of usage.
> >
>
> Again we have texinfo for it. Explaining how to use GRUB does need more
> than basic example or two, so man page format is simply unsuitable for it=
.
>
> If you are willing to help, I suggest you start with documenting four
> basic end-user commands - grub-install, grub-mknetboot,
> grub-mkstandalone, grub-mkrescue, with nice cross-references to/from
> other parts of texinfo as appropriate.
> Thank you.
>
> =E2=80=8B
So extending the --help usage of these commands which will
appear in the generated man files with this and cross-references to
the texi file documentation. Perhaps a patch or something to the debian
package
to make access to
the texi file documentation under
=E2=80=8B debian (different mailing list)
would be good too.=E2=80=8B

Thanks

Andrew

--001a113dcfc813940805320adc7f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_default" style=3D"font-family:&#39;cou=
rier new&#39;,monospace;font-size:small">Thank-you for your reply. I will t=
ry to follow your advice and not</div><div class=3D"gmail_default" style=3D=
"font-family:&#39;courier new&#39;,monospace;font-size:small">make a genera=
l man page although I think it would help.</div><div class=3D"gmail_default=
" style=3D"font-family:&#39;courier new&#39;,monospace;font-size:small"><br=
></div><div class=3D"gmail_default" style=3D"font-family:&#39;courier new&#=
39;,monospace;font-size:small"><span style=3D"font-family:arial,sans-serif"=
>On 3 May 2016 at 16:28, Andrei Borzenkov </span><span dir=3D"ltr" style=3D=
"font-family:arial,sans-serif">&lt;<a href=3D"mailto:arvidjaar@gmail.com" t=
arget=3D"_blank">arvidjaar@gmail.com</a>&gt;</span><span style=3D"font-fami=
ly:arial,sans-serif"> wrote:</span><br></div><div class=3D"gmail_extra"><di=
v class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0=
px 0px 0px 0.8ex;border-left-width:1px;border-left-style:solid;border-left-=
color:rgb(204,204,204);padding-left:1ex">30.04.2016 12:48, Andrew Worsley =
=D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<span class=3D""><div class=3D"gmail_default" style=3D"font-family:&#39;cou=
rier new&#39;,monospace;font-size:small;display:inline">=E2=80=8B...</div><=
br>
&gt; So not wanting to waste my time or other people I thought I should ask=
<br>
&gt; about what would be acceptable prior to do significant work.<br>
&gt;<br>
<br>
</span>I would rather see time spent on improving texinfo documentation.<br=
>
<span class=3D""><br>
&gt; I understand that any extensions might create additional work for<br>
&gt; translators.<br>
&gt;<br>
&gt; I am suggesting either:<br>
&gt;<br>
&gt; 1. A generic top level man page &quot;grub.1 &quot;which you get by ru=
nning &quot;man<br>
&gt; grub&quot; that gives a summary of all the commands plus a brief summa=
ry on how<br>
&gt; to perform basic install and recovery.<br>
&gt;<br>
<br>
</span>We have texinfo documentation for it. I do not see any need to dupli=
cate<br>
efforts (we do not have that much resources)<div class=3D"gmail_default" st=
yle=3D"font-family:&#39;courier new&#39;,monospace;font-size:small;display:=
inline">=E2=80=8B.</div></blockquote><div><br></div><div><div class=3D"gmai=
l_default" style=3D"font-family:&#39;courier new&#39;,monospace;font-size:s=
mall;display:inline">=E2=80=8B</div><span style=3D"font-family:&#39;courier=
 new&#39;,monospace">I have <div class=3D"gmail_default" style=3D"font-fami=
ly:&#39;courier new&#39;,monospace;font-size:small;display:inline">=E2=80=
=8Bgenerated pdf&#39;s from</div>=C2=A0grub.texi and grub-dev.texi and will=
</span></div><div class=3D"gmail_default" style=3D"font-family:&#39;courier=
 new&#39;,monospace">read them for details but I haven&#39;t seen them pack=
aged for debian</div><div><div class=3D"gmail_default" style=3D"font-family=
:&#39;courier new&#39;,monospace;font-size:small;display:inline">so I am no=
t sure how people who install grub would access these easily.=E2=80=8B</div=
>=C2=A0</div><div><div class=3D"gmail_default" style=3D"font-family:&#39;co=
urier new&#39;,monospace;font-size:small">=E2=80=8BHence improving the gene=
rated man pages, which is all that is installed,=C2=A0</div><div class=3D"g=
mail_default" style=3D"font-family:&#39;courier new&#39;,monospace">is impo=
rtant.</div><div class=3D"gmail_default" style=3D"font-family:&#39;courier =
new&#39;,monospace;font-size:small">=E2=80=8B</div></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;bo=
rder-left-style:solid;border-left-color:rgb(204,204,204);padding-left:1ex">=
<div class=3D"gmail_default" style=3D"font-family:&#39;courier new&#39;,mon=
ospace;font-size:small;display:inline">=E2=80=8B</div><span class=3D""><br>
&gt; Or<br>
&gt;<br>
&gt; 2. Extending the --help information of each command with a basic examp=
le or<br>
&gt; two of usage.<br>
&gt;<br>
<br>
</span>Again we have texinfo for it. Explaining how to use GRUB does need m=
ore<br>
than basic example or two, so man page format is simply unsuitable for it.<=
br>
<br>
If you are willing to help, I suggest you start with documenting four<br>
basic end-user commands - grub-install, grub-mknetboot,<br>
grub-mkstandalone, grub-mkrescue, with nice cross-references to/from<br>
other parts of texinfo as appropriate.<br>
Thank you.<br>
<br></blockquote><div><div class=3D"gmail_default" style=3D"font-family:&#3=
9;courier new&#39;,monospace;font-size:small;display:inline">=E2=80=8B</div=
></div><div><div class=3D"gmail_default" style=3D"font-family:&#39;courier =
new&#39;,monospace;font-size:small;display:inline">So extending the --help =
usage of these commands which will</div></div><div><div class=3D"gmail_defa=
ult" style=3D"font-family:&#39;courier new&#39;,monospace;font-size:small;d=
isplay:inline">appear in the generated man files with this and cross-refere=
nces to</div></div><div><div class=3D"gmail_default" style=3D"font-family:&=
#39;courier new&#39;,monospace;font-size:small;display:inline">the texi fil=
e documentation. Perhaps a patch or something to the debian package=C2=A0</=
div></div><div><div class=3D"gmail_default" style=3D"font-family:&#39;couri=
er new&#39;,monospace;font-size:small;display:inline">to make access to=C2=
=A0</div><span style=3D"font-family:&#39;courier new&#39;,monospace">the te=
xi file documentation under<div class=3D"gmail_default" style=3D"font-famil=
y:&#39;courier new&#39;,monospace;font-size:small;display:inline">=E2=80=8B=
 debian (different mailing list)</div></span></div><div><span style=3D"font=
-family:&#39;courier new&#39;,monospace"><div class=3D"gmail_default" style=
=3D"font-family:&#39;courier new&#39;,monospace;font-size:small;display:inl=
ine">would be good too.=E2=80=8B</div></span></div><div><div class=3D"gmail=
_default" style=3D"font-family:&#39;courier new&#39;,monospace;font-size:sm=
all;display:inline"><br></div></div><div><div class=3D"gmail_default" style=
=3D"font-family:&#39;courier new&#39;,monospace;font-size:small;display:inl=
ine">Thanks</div></div><div class=3D"gmail_default" style=3D"font-family:&#=
39;courier new&#39;,monospace"><br></div><div class=3D"gmail_default" style=
=3D"font-family:&#39;courier new&#39;,monospace">Andrew</div><div class=3D"=
gmail_default" style=3D"font-family:&#39;courier new&#39;,monospace"><br></=
div></div></div></div>

--001a113dcfc813940805320adc7f--


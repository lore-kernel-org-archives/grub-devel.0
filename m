Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ayBUd-0002rq-6P
	for mharc-grub-devel@gnu.org; Thu, 05 May 2016 01:06:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34882)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amworsley@gmail.com>) id 1ayBUV-0002eV-4y
	for grub-devel@gnu.org; Thu, 05 May 2016 01:06:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <amworsley@gmail.com>) id 1ayBUJ-0002ND-C4
	for grub-devel@gnu.org; Thu, 05 May 2016 01:06:17 -0400
Received: from mail-ob0-x232.google.com ([2607:f8b0:4003:c01::232]:36097)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amworsley@gmail.com>) id 1ayBUI-0002IK-2b
	for grub-devel@gnu.org; Thu, 05 May 2016 01:06:11 -0400
Received: by mail-ob0-x232.google.com with SMTP id aq1so25861286obc.3
	for <grub-devel@gnu.org>; Wed, 04 May 2016 22:05:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=IELEAvgsU0Jooawh2wrsTQmZLIK8hGJ1gIm+gJBM0T8=;
	b=UhcyqvbrlQEVadZLZx9RjTaScG0EHt+OUE7PLczxBPBHCEVFpDPD0DkxqY/hKuppF+
	a2ffdCjmiujmarMEhQIZ2vS5FL0q8sF7AejVBqLqWxyYKwXr8Pt5UpGw5rBh0AZhFXyz
	j/JZQ0G9YFZGf+zf546GsqARpcmnks3kE5eVvjOoeHdWaJEwJlpgAYcVs4EyzP+dGt8o
	shssY/hSNLuCIv8pOuvOS+SEZ2FEccUjXBAFo5Z90bq4ryeJ5MLnDg8DX19W9IITr/Hl
	BD6UV3W1jWMYTl6iZDFsouBQTk+gyblLlDRqt8ggqq/HOhxG1dCKu3b1u6na6zj7djkl
	8RyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=IELEAvgsU0Jooawh2wrsTQmZLIK8hGJ1gIm+gJBM0T8=;
	b=ZGZOlbbfiyUJgj96j4xb7/wiesovcO9WtWqkpX5qAuAl+h9DvWkytfNqmfCzFiVg6n
	KV+0GWWwwQP6+14SAntu3z2NeHd7/TrpvbjhCCNiFq1KAn5h6zoHQCcnH36PpJCga9Ux
	Er+f7lig6U8GhDqCtLkhg9r0kLKohqhUho01d1UxHf3mkyvqVQlOOS6vSUtGvrlhDHED
	nypPgYj7yxh8mcjC1JsZF1RSXOvzL7BR5xnL2q5DIc6YOALcdVrRqlh0tybKoav1AnIq
	aWvgj96eTsl1xWB60Wjohc7iKqnTyyAGW6JCyRsogJJSmA3lNitlDW8OgoGzJ0Y2KkxO
	FVrA==
X-Gm-Message-State: AOPr4FWGFTyXSFT9neCzv1DMn+N7eN/cmhAbX1eHgcjZTONtNVv1gbQ4rQKUC6+bonglIzA6YMjn1yX0La4X0A==
MIME-Version: 1.0
X-Received: by 10.60.133.103 with SMTP id pb7mr3919181oeb.76.1462424752209;
	Wed, 04 May 2016 22:05:52 -0700 (PDT)
Received: by 10.202.79.5 with HTTP; Wed, 4 May 2016 22:05:52 -0700 (PDT)
In-Reply-To: <572AC029.9040204@gmail.com>
References: <CA+Y=x3k=_3_cCyo06bBRYDT9TXbBUs3KOrUxR044J4RwE2YEnA@mail.gmail.com>
	<572844F3.9030107@gmail.com>
	<CA+Y=x3mvFSpFPmUdvhX=9qJTqRxYYNnirJPAQzHpUhytwvEwVA@mail.gmail.com>
	<572AC029.9040204@gmail.com>
Date: Thu, 5 May 2016 15:05:52 +1000
Message-ID: <CA+Y=x3mw6K9Ldijov_AAF7XBS5tq=VrBxFtNs1M_QgyXn_MhPg@mail.gmail.com>
Subject: Re: man page improvements
From: Andrew Worsley <amworsley@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b47286addc73e0532114b6c
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c01::232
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
X-List-Received-Date: Thu, 05 May 2016 05:06:29 -0000

--047d7b47286addc73e0532114b6c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 5 May 2016 at 13:38, Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> =E2=80=8B....
>
> Actually I was sure man pages do contain reference to info, that is what
> help2man normally generates. When I build it myself I have
>
>        The full documentation for grub-install is maintained as a
> Texinfo  manual.   If  the
>        info and grub-install programs are properly installed at your
> site, the command
>
>               info grub-install
>
>        should give you access to the complete manual.
>
>
> OK, that is rather misleading as "info grub-install" does not work, we
> need to pass "-p grub" to help2man which then becomes
>
>        The full documentation for grub-install is maintained as a
> Texinfo  manual.   If  the
>        info and grub-install programs are properly installed at your
> site, the command
>
>               info grub
>
>        should give you access to the complete manual.
>
> Patches are welcome :)
>

You are right - info grub-install does give me the documentation - I guess
I am so not use to moving around info that really puts me off using it
versus a man page or reading a pdf on my kobo.

It appears to be in grub2-common in /usr/share/info/grub.info.gz

I still think the man page is really brief and will have a go
at writing a paragraph for --help which will go into the man page
and see what people think.

Thanks

Andrew

--047d7b47286addc73e0532114b6c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_default" style=3D"font-family:&#39;cou=
rier new&#39;,monospace;font-size:small"><br></div><div class=3D"gmail_extr=
a"><div class=3D"gmail_quote">On 5 May 2016 at 13:38, Andrei Borzenkov <spa=
n dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">=
arvidjaar@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quo=
te" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-sty=
le:solid;border-left-color:rgb(204,204,204);padding-left:1ex"><div class=3D=
"gmail_default" style=3D"font-family:&#39;courier new&#39;,monospace;font-s=
ize:small;display:inline">=E2=80=8B....</div><span class=3D""><br>
</span>Actually I was sure man pages do contain reference to info, that is =
what<br>
help2man normally generates. When I build it myself I have<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0The full documentation for grub-install is maint=
ained as a<br>
Texinfo=C2=A0 manual.=C2=A0 =C2=A0If=C2=A0 the<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0info and grub-install programs are properly inst=
alled at your<br>
site, the command<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 info grub-install<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0should give you access to the complete manual.<b=
r>
<br>
<br>
OK, that is rather misleading as &quot;info grub-install&quot; does not wor=
k, we<br>
need to pass &quot;-p grub&quot; to help2man which then becomes<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0The full documentation for grub-install is maint=
ained as a<br>
Texinfo=C2=A0 manual.=C2=A0 =C2=A0If=C2=A0 the<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0info and grub-install programs are properly inst=
alled at your<br>
site, the command<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 info grub<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0should give you access to the complete manual.<b=
r>
<br>
Patches are welcome :)<br></blockquote><div>=C2=A0</div>You are right - inf=
o grub-install does give me the documentation - I guess I am so not use to =
moving around info that really puts me off using it versus a man page or re=
ading a pdf on my kobo.<br><br>It appears to be in grub2-common in /usr/sha=
re/info/grub.info.gz <br><br>I still think the man page is really brief and=
 will have a go<br>at writing a paragraph for --help which will go into the=
 man page<br>and see what people think.<br><br>Thanks<br><br>Andrew</div></=
div></div>

--047d7b47286addc73e0532114b6c--


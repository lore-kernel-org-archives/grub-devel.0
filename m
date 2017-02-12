Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ccrm7-0005kJ-Uy
	for mharc-grub-devel@gnu.org; Sun, 12 Feb 2017 05:52:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52297)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ccrm5-0005kA-Og
	for grub-devel@gnu.org; Sun, 12 Feb 2017 05:52:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ccrm4-0000CB-F1
	for grub-devel@gnu.org; Sun, 12 Feb 2017 05:52:57 -0500
Received: from mail-ua0-x22a.google.com ([2607:f8b0:400c:c08::22a]:34319)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ccrm4-0000C3-8p
	for grub-devel@gnu.org; Sun, 12 Feb 2017 05:52:56 -0500
Received: by mail-ua0-x22a.google.com with SMTP id 35so52009381uak.1
	for <grub-devel@gnu.org>; Sun, 12 Feb 2017 02:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=Fe+TzfX1iTCeseDXvIrEzhOQr4km41HMGTQwwT4JDJE=;
	b=U9Q5oFOoZqwG3MZ+KR+yERUyfs7aX7sgzMGFrMI0mhY6rykeDHo1013J6vLOYjlCfh
	A/Xsxbh/tCYcgSZ961pr2lEUtTbfNuPrOCPEJkjWxaTEsvlu8HzElsK9OkjEyl/Kn6OL
	Svo8Af+adLHF6in++L5xEKuvqJbcTMKoOGqRN2uhZ1sB7NFsad/sBuc83eZzYTjiX2Ps
	Gw52h5ipp9Ue+5WDCiLMXNr9ujJW8+aN+wwSZGigSS9sJEEhgvID7NMscG1lSQ/eCjU/
	Pl0EAX3ZABxU1gDy9irNv5EEi6jph5jTqdcXOyoxd+YKwXST2hGDn1lJyVpqS0oOrFeK
	PPdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=Fe+TzfX1iTCeseDXvIrEzhOQr4km41HMGTQwwT4JDJE=;
	b=C3OzUkp69xqKtWdYbcQLM0eE2Snc1GsN9XOuPzYPpgJN64uVoMOvKE/w/DnNLLkEWC
	XMzpltbb+LgAdQqGoG750isc+Y3VYt6J/9qTZB1/blf2K7cZEbpwjL28flLXI2pI3TA6
	ogpkO7ZfFAdynJwWKKGnycWN6NnnNvMSCmW4rulmi+/7qv2xs5EBO2KIA8iH4v6EUq+F
	T+spSA+ZD4H3kMONp+zvcD2ytnjCh+xFGRbvfe43JWeLjQ/Q7GfKf5Xow/FsPge56NNg
	bfM9ARtrChKs0YMr4iIBLXB/Y6VSc+hpA+isTXt4ohBlu8712nhFBE67VSrFYHCCGwI5
	hfiQ==
X-Gm-Message-State: AMke39kjhzpQjJuVQAqrxhC3es7uN2F74TqqYUgo/I7Pd/axTxRz7ypVKKZ9H/ljwnBUG112/ayWt9PascS9xw==
X-Received: by 10.159.37.71 with SMTP id 65mr7352198uaz.134.1486896775502;
	Sun, 12 Feb 2017 02:52:55 -0800 (PST)
MIME-Version: 1.0
References: <20170211135314.GY21587@bitfolk.com>
	<ea0a82ac-4879-df9c-8f00-64901dd4dbd6@gmail.com>
	<20170211152643.GH1804@bitfolk.com> <20170211171934.GJ1804@bitfolk.com>
	<c2aac08e-3249-c97f-ea41-be13c8c63991@gmail.com>
	<CAEaD8JPFfFvRk8Vk9vYCqWd_aRYFS_BxwvVVbFi4oWGYGOYB1A@mail.gmail.com>
	<b4fbe398-a79c-49f7-4da4-bdb9a32821c5@gmail.com>
In-Reply-To: <b4fbe398-a79c-49f7-4da4-bdb9a32821c5@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 12 Feb 2017 10:52:45 +0000
Message-ID: <CAEaD8JOztgb3gHu5Y=LHieaSiPwKe45Mbjy6b29oNFq-rqTy1g@mail.gmail.com>
Subject: Re: pvgrub2 legacy_configfile issues: /sbin/init exec error -8
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Andy Smith <andy@strugglers.net>
Content-Type: multipart/alternative; boundary=94eb2c12308a1f22a605485322de
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::22a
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
X-List-Received-Date: Sun, 12 Feb 2017 10:52:59 -0000

--94eb2c12308a1f22a605485322de
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sun, 12 Feb 2017, 08:06 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> 12.02.2017 00:07, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
> ...
> >>
> > For multiboot module old grub was passing module file name on module
> > command line, so legacy_configfile should replicate this behaviour. But
> in
> > Linux case it shouldn't have ended up loading twice. We need additional
> > code in legacy_initrd. Please try the attached patch
> >
> ...
> >
> >
> > diff --git a/grub-core/commands/legacycfg.c
> b/grub-core/commands/legacycfg.c
> > index dd9d9f1..24546bf 100644
> > --- a/grub-core/commands/legacycfg.c
> > +++ b/grub-core/commands/legacycfg.c
> > @@ -517,7 +517,7 @@ grub_cmd_legacy_initrd (struct grub_command *mycmd
> __attribute__ ((unused)),
> >  #endif
> >                          );
> >
> > -      return cmd->func (cmd, argc, args);
> > +      return cmd->func (cmd, argc ? argc - 1 : 0, args + 1);
>
> If the goal is to be compatible with legacy grub, it is not compatible
> (nor was) - legacy grub "initrd" ignored all extra arguments to "initrd"
> command while we attempt to load them as additional initrd components.
>
> Nor did legacy grub attempt to quote command line for multiboot kernel
> or modules.
>
Agreed on both. That's why I said that previous patch is wrong and I'm
working on new one

>
> >      }
> >    if (kernel_type =3D=3D MULTIBOOT)
> >      {
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c12308a1f22a605485322de
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sun, 12 Feb 2017, 08=
:06 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@g=
mail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">12.02.2017 =
00:07, Vladimir &#39;phcoder&#39; Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=D1=82=
:<br class=3D"gmail_msg">
...<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt; For multiboot module old grub was passing module file name on module<b=
r class=3D"gmail_msg">
&gt; command line, so legacy_configfile should replicate this behaviour. Bu=
t in<br class=3D"gmail_msg">
&gt; Linux case it shouldn&#39;t have ended up loading twice. We need addit=
ional<br class=3D"gmail_msg">
&gt; code in legacy_initrd. Please try the attached patch<br class=3D"gmail=
_msg">
&gt;<br class=3D"gmail_msg">
...<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; diff --git a/grub-core/commands/legacycfg.c b/grub-core/commands/legac=
ycfg.c<br class=3D"gmail_msg">
&gt; index dd9d9f1..24546bf 100644<br class=3D"gmail_msg">
&gt; --- a/grub-core/commands/legacycfg.c<br class=3D"gmail_msg">
&gt; +++ b/grub-core/commands/legacycfg.c<br class=3D"gmail_msg">
&gt; @@ -517,7 +517,7 @@ grub_cmd_legacy_initrd (struct grub_command *mycmd=
 __attribute__ ((unused)),<br class=3D"gmail_msg">
&gt;=C2=A0 #endif<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 );<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; -=C2=A0 =C2=A0 =C2=A0 return cmd-&gt;func (cmd, argc, args);<br class=
=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 return cmd-&gt;func (cmd, argc ? argc - 1 : 0, a=
rgs + 1);<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
If the goal is to be compatible with legacy grub, it is not compatible<br c=
lass=3D"gmail_msg">
(nor was) - legacy grub &quot;initrd&quot; ignored all extra arguments to &=
quot;initrd&quot;<br class=3D"gmail_msg">
command while we attempt to load them as additional initrd components.<br c=
lass=3D"gmail_msg">
<br class=3D"gmail_msg">
Nor did legacy grub attempt to quote command line for multiboot kernel<br c=
lass=3D"gmail_msg">
or modules.<br class=3D"gmail_msg"></blockquote></div><div>Agreed on both. =
That&#39;s why I said that previous patch is wrong and I&#39;m working on n=
ew one</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 }<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 if (kernel_type =3D=3D MULTIBOOT)<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 {<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; _______________________________________________<br class=3D"gmail_msg"=
>
&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_b=
lank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mail=
man/listinfo/grub-devel</a><br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--94eb2c12308a1f22a605485322de--


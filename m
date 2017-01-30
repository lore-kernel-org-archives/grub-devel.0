Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cXzeB-00041m-KN
	for mharc-grub-devel@gnu.org; Sun, 29 Jan 2017 19:16:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46994)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cXze8-0003rK-To
	for grub-devel@gnu.org; Sun, 29 Jan 2017 19:16:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cXze7-0003Jn-Id
	for grub-devel@gnu.org; Sun, 29 Jan 2017 19:16:36 -0500
Received: from mail-vk0-x22a.google.com ([2607:f8b0:400c:c05::22a]:33719)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cXze7-0003Jf-CM
	for grub-devel@gnu.org; Sun, 29 Jan 2017 19:16:35 -0500
Received: by mail-vk0-x22a.google.com with SMTP id k127so206489409vke.0
	for <grub-devel@gnu.org>; Sun, 29 Jan 2017 16:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=KZFY8xU6Ihm2X5vCd/inMiNsxMb8LmbMbZcyzoMEki8=;
	b=bFXvcnmsJ8CgPPHEEGfob2dRRzXQ3/+lz4MeNusXAz4TDXeNzrAE0UPsceNNJnV8wb
	awNKe3t+QBNXMwCT1VD78MgWaGzPK/K8J9VviTX14rzeN3IDOU59C74vnLSWzK2KmQpA
	9rN/KhIgvpw4BSxwpnteBqR3MRISTaFvNyN1DmkQYcXluJexYtrIyoAOGJWew9koEnt0
	FELEj2fcXlTszu5s5akI5s6UlcgHsKD6ra0yrzXY6nlJrMyuNlp59sc86qvSvAcMmhSC
	CzXWeI83pAm9rm7tCpuJa34M0jNzm7H0wAoB5FBu4j+Qs/AXcrhV9NwaUwIM249Pcelu
	ezwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=KZFY8xU6Ihm2X5vCd/inMiNsxMb8LmbMbZcyzoMEki8=;
	b=PAMGg1b03WWc/fxKKoM5JErvN1FlR3ReiwpqnUttNYdAloLuTtI32LXX7YUfxcO7Ja
	zRK96cjm4ZA6nswez9YwoZkRVzDfTlnghNs4CDvk9VRvop+fouEgJwKY+Sd+N2kFzR0k
	8lnG+tk4qNOHwiBaU+DqeZd0nRCyQ5ENyus4p+8PxBrgRJxhbDdXslRF1V88cc7mc9E8
	qRnhf3nSpkaEeXiX7Cbh5BD+PxG0ejp/BdSoH6YcO9fzIs9WsjPKT625GJgKBWIPuAxd
	uInzSPBZoEO6L1uwAVfKlaFwhYR8eaZ77ezWtRGSDhyNNXgelHsSvNGF3r1giINwAOwX
	SQkA==
X-Gm-Message-State: AIkVDXJW4AfQ6gmdHrMFutFfeYsk0411/OBUH1JgU8gxrejOpfRuSd97dd1H/+HhmF0uPHwJZwK1he5wgxM7RQ==
X-Received: by 10.31.79.132 with SMTP id d126mr8926253vkb.24.1485735394698;
	Sun, 29 Jan 2017 16:16:34 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JNQd7vdfcq=v4PZWv=x9ZPBm4zOs63K6P3sDLn09L7pUQ@mail.gmail.com>
	<6a13c5d5-362b-718f-51e7-a1ff7451afc5@gmail.com>
In-Reply-To: <6a13c5d5-362b-718f-51e7-a1ff7451afc5@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 30 Jan 2017 00:16:23 +0000
Message-ID: <CAEaD8JMZ2S-M4u+AQPQxs-tFWthg_jQmgROzYpV+M6nMckSGQA@mail.gmail.com>
Subject: Re: [PATCH] Ignore xen all_video module emptiness
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114dd4cc6e6c2a054744baf8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22a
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
X-List-Received-Date: Mon, 30 Jan 2017 00:16:38 -0000

--001a114dd4cc6e6c2a054744baf8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Committed with added comment

On Sun, 29 Jan 2017, 11:05 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> 29.01.2017 12:37, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
> > Not tested yet. If there are no opposition I'll test and commit it.
> >
> >
> ...
> > diff --git a/util/grub-module-verifierXX.c
> b/util/grub-module-verifierXX.c
> > index 9c04caa..c79c1cb 100644
> > --- a/util/grub-module-verifierXX.c
> > +++ b/util/grub-module-verifierXX.c
> ...
> > -check_symbols (const struct grub_module_verifier_arch *arch, Elf_Ehdr
> *e)
> > +check_symbols (const struct grub_module_verifier_arch *arch,
> > +            Elf_Ehdr *e, const char *modname,
> > +            const char **whitelist_empty)
> >  {
> >    Elf_Sym *sym;
> >    Elf_Word size, entsize;
> > @@ -196,7 +212,12 @@ check_symbols (const struct
> grub_module_verifier_arch *arch, Elf_Ehdr *e)
>
> I guess it needs some explanation in comments just before this line,
> otherwise OK from me.
>
> >    sym =3D get_symtab (arch, e, &size, &entsize);
> >    if (!sym)
> >      {
> > -      Elf_Shdr *s =3D find_section (arch, e, ".moddeps");
> > +      Elf_Shdr *s;
> > +
> > +      if (is_whitelisted (modname, whitelist_empty))
> > +     return;
> > +
> > +      s =3D find_section (arch, e, ".moddeps");
> >
> >        if (!s)
> >       grub_util_error ("no symbol table and no .moddeps section");
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114dd4cc6e6c2a054744baf8
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Committed with added comment<br><br><div class=3D"gmail_quote"><div dir=3D"=
ltr">On Sun, 29 Jan 2017, 11:05 Andrei Borzenkov &lt;<a href=3D"mailto:arvi=
djaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">29.01.2017 12:37, Vladimir &#39;phcoder&#39; Serbinenko =
=D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br class=3D"gmail_msg">
&gt; Not tested yet. If there are no opposition I&#39;ll test and commit it=
.<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
...<br class=3D"gmail_msg">
&gt; diff --git a/util/grub-module-verifierXX.c b/util/grub-module-verifier=
XX.c<br class=3D"gmail_msg">
&gt; index 9c04caa..c79c1cb 100644<br class=3D"gmail_msg">
&gt; --- a/util/grub-module-verifierXX.c<br class=3D"gmail_msg">
&gt; +++ b/util/grub-module-verifierXX.c<br class=3D"gmail_msg">
...<br class=3D"gmail_msg">
&gt; -check_symbols (const struct grub_module_verifier_arch *arch, Elf_Ehdr=
 *e)<br class=3D"gmail_msg">
&gt; +check_symbols (const struct grub_module_verifier_arch *arch,<br class=
=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Elf_Ehdr *e, const char *mo=
dname,<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char **whitelist_empt=
y)<br class=3D"gmail_msg">
&gt;=C2=A0 {<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 Elf_Sym *sym;<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 Elf_Word size, entsize;<br class=3D"gmail_msg">
&gt; @@ -196,7 +212,12 @@ check_symbols (const struct grub_module_verifier_=
arch *arch, Elf_Ehdr *e)<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
I guess it needs some explanation in comments just before this line,<br cla=
ss=3D"gmail_msg">
otherwise OK from me.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 sym =3D get_symtab (arch, e, &amp;size, &amp;entsize);<br=
 class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 if (!sym)<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 {<br class=3D"gmail_msg">
&gt; -=C2=A0 =C2=A0 =C2=A0 Elf_Shdr *s =3D find_section (arch, e, &quot;.mo=
ddeps&quot;);<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 Elf_Shdr *s;<br class=3D"gmail_msg">
&gt; +<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 if (is_whitelisted (modname, whitelist_empty))<b=
r class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0return;<br class=3D"gmail_msg">
&gt; +<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 s =3D find_section (arch, e, &quot;.moddeps&quot=
;);<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!s)<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (&quot;no symbol table and n=
o .moddeps section&quot;);<br class=3D"gmail_msg">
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

--001a114dd4cc6e6c2a054744baf8--


Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dLJxV-0001R0-In
	for mharc-grub-devel@gnu.org; Wed, 14 Jun 2017 21:52:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32837)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dLJxS-0001HZ-RS
	for grub-devel@gnu.org; Wed, 14 Jun 2017 21:52:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dLJxS-0000Uj-0y
	for grub-devel@gnu.org; Wed, 14 Jun 2017 21:52:26 -0400
Received: from mail-yw0-x242.google.com ([2607:f8b0:4002:c05::242]:36283)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dLJxR-0000Uf-T3
	for grub-devel@gnu.org; Wed, 14 Jun 2017 21:52:25 -0400
Received: by mail-yw0-x242.google.com with SMTP id s127so39348ywg.3
	for <grub-devel@gnu.org>; Wed, 14 Jun 2017 18:52:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=0mG/XOBn7rztB4QTLnf0cdwwv7caHt8kORvf/roU8do=;
	b=nGzyysG8aLAuHZdtFOGsIvVx19Llg4jgyKm2MaSZv4IWBnqrOtuJbOhHdJc31hRp+T
	aTNEPJLWmj5cP3LsA+8SV/LwSdBLq8O+gqFWk9vUmN1oasuoDKbtfpwYvn0Dj3FRGo26
	kE1PnRhNoUbpdjzF8ECteeT9EWwAQ65Hd8WRf0fKvYO0QUXY6Qw550UggKbcXQM48HNS
	cKNHhcOAvYCeBETSADfBDeAl/SCQp1MAtZhuP1nKpcO+xavDI8obBZsg5A8GI1WaWOdy
	bdxQOXeeJuy9mqAlrfZqxe1940Jq7OnApiolyLkJ9LKcZJbtKc/I7kn/xnbP6JLL09Zy
	Y+lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=0mG/XOBn7rztB4QTLnf0cdwwv7caHt8kORvf/roU8do=;
	b=gFOQ/haDmUFDva/sAYY5uMa3eymIiFYXeERpJwFlxslgXeWa54N7k/kGmzHvzo3bLP
	561UdYOqMym+Op5IQFRUlxZebY7MtML/4XonRFqMG4L+fxG4uHeIumbiQtbeaEeRyeEj
	QeuJPsfvHVHrwEfH14M5XfJGqUxnEK39XbH9e+X+dRqlsIEjHVUnuanpAj2FUEQ4r7wW
	tnxNyvSAiBxp+VxPU2SBLX/db2mtKOrvEE5pilv5aiNn6Yu0QpeXqSC/8MWEwuFDvEPu
	Z37iLgK2hxNxYeZs9jBEtl3uoQVfx2pGth1TfaIiytgMU1M9AehfaQSKEVz4vTQZggTJ
	L7Zw==
X-Gm-Message-State: AKS2vOyzLA/zQnNhWKq2nFgAfOmPMm21tKd8/jtzniFDGPZpEfp6Y75m
	IfMnVOUq6xCkGqL9vLCCe65m76TDoFhl
X-Received: by 10.129.160.22 with SMTP id x22mr2725533ywg.253.1497491544961;
	Wed, 14 Jun 2017 18:52:24 -0700 (PDT)
MIME-Version: 1.0
References: <20170615004245.127430-1-mjg59@google.com>
	<20170615004245.127430-2-mjg59@google.com>
	<CAEaD8JP2OnTp+goQMOkw=H0ya-wKTdnbhNbGvkeoAP-htchWEA@mail.gmail.com>
	<20170615014841.GA26702@srcf.ucam.org>
In-Reply-To: <20170615014841.GA26702@srcf.ucam.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 15 Jun 2017 01:52:14 +0000
Message-ID: <CAEaD8JMM8d07jrD0hWWajhGve6ESamPhSF1pm62vJQ6Th3pi+w@mail.gmail.com>
Subject: Re: [PATCH 1/3] Move verifiers to the kernel
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="94eb2c0ef326979fc30551f5ebc9"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::242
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
X-List-Received-Date: Thu, 15 Jun 2017 01:52:28 -0000

--94eb2c0ef326979fc30551f5ebc9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Jun 15, 2017, 03:49 Matthew Garrett <mjg59@srcf.ucam.org> wrote:

> On Wed, Jun 14, 2017 at 06:34:38PM -0700, Vladimir 'phcoder' Serbinenko
> wrote:
>
> > This bid at odds with the need to keep kernel small. Why not just put
> > verifiers as the first module to load? Presumably you need to verify th=
e
> > whole core in either case.
>
> They're not useful as an external module, so they need to be built into
> the core image in any case (otherwise an attacker just replaces the
> verifier module=E2=80=A6).

Yes, part of core image, that's what I meant

>  if you're making the ordering significant,
> it's far too easy for someone to mess up and end up with an insecure
> system as a result.
>
Adding them would be part of grub-install, not manual by user.

>
> --
> Matthew Garrett | mjg59@srcf.ucam.org
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c0ef326979fc30551f5ebc9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Jun 15, 2017, 0=
3:49 Matthew Garrett &lt;<a href=3D"mailto:mjg59@srcf.ucam.org">mjg59@srcf.=
ucam.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Wed, Jun=
 14, 2017 at 06:34:38PM -0700, Vladimir &#39;phcoder&#39; Serbinenko wrote:=
<br>
<br>
&gt; This bid at odds with the need to keep kernel small. Why not just put<=
br>
&gt; verifiers as the first module to load? Presumably you need to verify t=
he<br>
&gt; whole core in either case.<br>
<br>
They&#39;re not useful as an external module, so they need to be built into=
<br>
the core image in any case (otherwise an attacker just replaces the<br>
verifier module=E2=80=A6).</blockquote></div><div>Yes, part of core image, =
that&#39;s what I meant</div><div class=3D"gmail_quote"></div><div class=3D=
"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">=C2=A0if you&#39;re making the=
 ordering significant,<br>
it&#39;s far too easy for someone to mess up and end up with an insecure<br=
>
system as a result.<br></blockquote></div><div>Adding them would be part of=
 grub-install, not manual by user.</div><div class=3D"gmail_quote"><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc s=
olid;padding-left:1ex">
<br>
--<br>
Matthew Garrett | <a href=3D"mailto:mjg59@srcf.ucam.org" target=3D"_blank">=
mjg59@srcf.ucam.org</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--94eb2c0ef326979fc30551f5ebc9--


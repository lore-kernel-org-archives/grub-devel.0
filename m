Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cyDbj-0005T3-2C
	for mharc-grub-devel@gnu.org; Wed, 12 Apr 2017 04:26:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59365)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cyDbg-0005Sw-G8
	for grub-devel@gnu.org; Wed, 12 Apr 2017 04:26:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cyDbf-0005Y1-5s
	for grub-devel@gnu.org; Wed, 12 Apr 2017 04:26:28 -0400
Received: from mail-yb0-x22e.google.com ([2607:f8b0:4002:c09::22e]:35251)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cyDbe-0005Xv-Ve
	for grub-devel@gnu.org; Wed, 12 Apr 2017 04:26:27 -0400
Received: by mail-yb0-x22e.google.com with SMTP id f204so4946615ybc.2
	for <grub-devel@gnu.org>; Wed, 12 Apr 2017 01:26:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=D76+Urr3C8UmuJl57LAGY306l7BqOEpgMiRGkR9epNo=;
	b=tPUM8Auiq6svR6Xnov3r2C+d3Y1ThrHIfit/1Ccf9ZM7Zev9nF2L2fzznYYXGkPmVt
	ABny4X5ol+Q1fCk+tuEs7+OPBaztoySM9ZOgujQZuoL7QEoXtDk6eHRkcyiJfqwZXCK4
	WacMCCAJp4u7AMQhg8UeCS8FxiFW1s9KkKHw34b9nv6cXfxuR0neixbFWHCGTLpZ2MGw
	USrGs0QfbP5shbyqB/DBR99z4syOcQNgJi6CHAN/kyr99FwmbirSoIL1DS+VAooZ21ed
	bkvawPee3OdvmQ5lA8zoRXogXmThCO149My0mE71qbvXnXJm3X0G6HOfV1oQnb5pROCP
	CW0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=D76+Urr3C8UmuJl57LAGY306l7BqOEpgMiRGkR9epNo=;
	b=UToHg8QDYs9XAp+n3c5EIRYXxKediBOFuw4RP2sgnAi5ZUCtUgrE0Si8duj2DMznDC
	4HNpnI31FZK9jnPNfbaEFuqoXC5aYoRTnjL8ubH/Sld+6I7+8CaDs4VIryDeQFpuXOkV
	5wKV5kzIX70WMUpg396v7lAD9jQ5uhspyhdHZopOqNN7OH54u2lXx/ES+kLXiN2J8jle
	3jurr8HOCsl/PkXcbsroV24xucvTsBqnpTlHz3n+CKtmMgM46izoWVseW3kvn73H8mJ5
	qoOJA4oJgWZH7qb05dU/Aqto1vNVH1lb8PkSWQ9a/b2gm/9JXgq1FpzitY5uWE68mvUp
	hTdQ==
X-Gm-Message-State: AFeK/H27DB2tVyRnGMZqNA+y0+w0VUd6UBu47h00FpognDVixbeWr4aQnEIDuU7qs18rf9xqv7TN37ZH54r5JA==
X-Received: by 10.37.194.5 with SMTP id s5mr39058369ybf.136.1491985586153;
	Wed, 12 Apr 2017 01:26:26 -0700 (PDT)
MIME-Version: 1.0
References: <1491947516.31748.4.camel@gmail.com>
	<CAEaD8JNcgJzTt5+5Fcg7aF8tTq8wtVPMXtY11PGpRjj=9RLDsA@mail.gmail.com>
	<19ced075-c8ea-d5bd-489e-5e57a87bd9d5@gmail.com>
	<8e9b87a7f963f19271f0992867cf308a@xenhideout.nl>
	<d2f9a64d7d882c21c3d7d1695950c4a6@xenhideout.nl>
In-Reply-To: <d2f9a64d7d882c21c3d7d1695950c4a6@xenhideout.nl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 12 Apr 2017 08:26:15 +0000
Message-ID: <CAEaD8JNr_q4Uf_q3qbP4nmTqG8RAVsvHwqHc9n988cgcL-xoGw@mail.gmail.com>
Subject: Re: Grub2, can the following be done
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114d8804df6f1a054cf3f65d
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::22e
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
X-List-Received-Date: Wed, 12 Apr 2017 08:26:29 -0000

--001a114d8804df6f1a054cf3f65d
Content-Type: text/plain; charset=UTF-8

On Wed, Apr 12, 2017, 18:07 Xen <list@xenhideout.nl> wrote:

> Xen schreef op 12-04-2017 9:47:
> > Andrei Borzenkov schreef op 12-04-2017 5:26:
> >
> >> For PCBIOS having each distribution install its GRUB in own partition
> >> and chainloading it is well understood and established practice, but
> >> it
> >> makes it rather hard to auto-detect and incorporate such boot blocks.
>
> Pardon the confusion, I thought I was responding to Leslie.
>
> If you can't autodetect other systems at config-generation very well
> then it seems simple:
>
> - let each system autodetect itself, put a file representing that on
> disk, let the other installations know about this config file location,
> let them source it in while generating their own config.
>
> If you want a more live updated system you will still need one master
> config that gets updated by all systems as Leslie proposes but this
> could imply a directory with "self" snippets.
>
The new config incorporates those ideas. I'll share the proposal when it's
in a better shape.

>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114d8804df6f1a054cf3f65d
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Wed, Apr 12, 2017, 1=
8:07 Xen &lt;<a href=3D"mailto:list@xenhideout.nl">list@xenhideout.nl</a>&g=
t; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">Xen schreef op 12-04-2017=
 9:47:<br class=3D"gmail_msg">
&gt; Andrei Borzenkov schreef op 12-04-2017 5:26:<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;&gt; For PCBIOS having each distribution install its GRUB in own partit=
ion<br class=3D"gmail_msg">
&gt;&gt; and chainloading it is well understood and established practice, b=
ut<br class=3D"gmail_msg">
&gt;&gt; it<br class=3D"gmail_msg">
&gt;&gt; makes it rather hard to auto-detect and incorporate such boot bloc=
ks.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Pardon the confusion, I thought I was responding to Leslie.<br class=3D"gma=
il_msg">
<br class=3D"gmail_msg">
If you can&#39;t autodetect other systems at config-generation very well<br=
 class=3D"gmail_msg">
then it seems simple:<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
- let each system autodetect itself, put a file representing that on<br cla=
ss=3D"gmail_msg">
disk, let the other installations know about this config file location,<br =
class=3D"gmail_msg">
let them source it in while generating their own config.<br class=3D"gmail_=
msg">
<br class=3D"gmail_msg">
If you want a more live updated system you will still need one master<br cl=
ass=3D"gmail_msg">
config that gets updated by all systems as Leslie proposes but this<br clas=
s=3D"gmail_msg">
could imply a directory with &quot;self&quot; snippets.<br class=3D"gmail_m=
sg"></blockquote></div><div>The new config incorporates those ideas. I&#39;=
ll share the proposal when it&#39;s in a better shape.</div><div class=3D"g=
mail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bo=
rder-left:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a114d8804df6f1a054cf3f65d--


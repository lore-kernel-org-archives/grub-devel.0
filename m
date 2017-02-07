Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cb1Ji-0002C8-I3
	for mharc-grub-devel@gnu.org; Tue, 07 Feb 2017 03:40:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41241)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cb1Jf-00029Z-9P
	for grub-devel@gnu.org; Tue, 07 Feb 2017 03:40:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cb1Jd-0002yW-VU
	for grub-devel@gnu.org; Tue, 07 Feb 2017 03:39:59 -0500
Received: from mail-vk0-x22c.google.com ([2607:f8b0:400c:c05::22c]:34951)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cb1Jd-0002y2-PF
	for grub-devel@gnu.org; Tue, 07 Feb 2017 03:39:57 -0500
Received: by mail-vk0-x22c.google.com with SMTP id x75so72962864vke.2
	for <grub-devel@gnu.org>; Tue, 07 Feb 2017 00:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=TsZLxne0xlfPqAWC+j0e2V6exrB74Zz/WsG7T+2p1bc=;
	b=EljYhTNLcGbsZgUnDdu6sdS99vEwKgVMTMpZdpjMLa9cQ432WlGBfnzU6ZJrZueGn2
	W3YUmAsvnLQOkuxwvqFoTpxJrJlmPJdoVlsBMV01dNN6b/dAnPZDxr4PYjzFqpn0eO3/
	TVLZSWdxIOoh9XYENndpf5jW3aqsq4m6qmk5fbtaMGv+YBWvUlCjcaLiHec+s6Jwrpob
	8Sv1gUWZvueYBY/JnncJG9lYzVMFZDpImvIpxhFXU/QRMHfhy0QHP/ncF9TvwIebsobd
	PpkGevyWo2QLAEL8+UHMuXRHhxSFgL6TG0sMJMkf2M8Kro02aYjkuqifSjn8AKyItBSQ
	7yyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=TsZLxne0xlfPqAWC+j0e2V6exrB74Zz/WsG7T+2p1bc=;
	b=Z27Uc1JP/umfBbJSGkPGlRAtyeb58Z9imJLHjvQMDuwlu+tBrVQeEs+5o3pS79kOh/
	GqvKaFQkqOjmgFOFmvYyk1G0ZN9LPBbaZrB6YpdkOrXstyElUQolc/flZb/X6SIr8IJz
	22i6EOXOYf5frQ7bIisPm+7h4ZRoZzx4Jl87lF0wrjuifQ0AfBLwrQoc1h2X0tCEwUok
	DfVwkDTniwepzbIHI75mRYVEiDQc2hUgPfnEm7l0dEl/iQWQzfXCeXS9Ikc9LW9/7a9D
	wr78txNmYeltu6K7ssnXZCozlqYq4yrSTtFXSvjIgNXkqUqtdBm4FxYZ4YUy/RpYpJED
	A7kQ==
X-Gm-Message-State: AMke39l2ErfMZzptk4ETiFWrevUXmER6WxeTcQRf0emF+PRwHOXWYSD3n+IZ2+ZxdbncDkZFUGUI7Cns8MIkcQ==
X-Received: by 10.31.21.84 with SMTP id 81mr6836128vkv.17.1486456797004; Tue,
	07 Feb 2017 00:39:57 -0800 (PST)
MIME-Version: 1.0
References: <20170124003828.24762-1-mjg59@coreos.com>
	<CAEaD8JOvBOos-tQWjF8XBuQnyA2O3rXdRfdT2QDYdwR4L+H-rw@mail.gmail.com>
	<CAPeXnHt2Pa8u-e4FG+RnCAZvpyfsGjMMj9brpt=5qAGzwTff6w@mail.gmail.com>
	<CAEaD8JO7mkz+oJU89iXcrtQiCM3i813C4J828U9o6d8AU7GQHg@mail.gmail.com>
	<CAPeXnHtj-TLsnqPO95pLWo3UrQ1+S6ZGpa+tdzjtD7Rj-e-hhA@mail.gmail.com>
	<CAEaD8JPfk_QUVXbcFg1yN2-_Bdr0niyKW92xzn1BC7xSZ1gP+A@mail.gmail.com>
	<20170204212359.GA11656@srcf.ucam.org>
	<CAEaD8JNkw386SMmADrC_EHj9GvmydW_ahDVgmo24yKQ+c0+x_g@mail.gmail.com>
	<CAEaD8JO+U4-jmZ4p6iK9zcsEpNht5Hi69WzYuM4yEEKdkNwFjQ@mail.gmail.com>
	<20170206164338.GA4484@srcf.ucam.org>
	<CADtfRCWQiUNaPYRZU2izOvMvfE1DnSBQb6e03XieSeYF-k=JJA@mail.gmail.com>
In-Reply-To: <CADtfRCWQiUNaPYRZU2izOvMvfE1DnSBQb6e03XieSeYF-k=JJA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 07 Feb 2017 08:39:46 +0000
Message-ID: <CAEaD8JMQ8j2kQhax71TAZ66mot8uqtf=ACcfi=ACK30icBsWhg@mail.gmail.com>
Subject: Re: Support for TPM measurements on UEFI systems
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114304885c0a130547ecb18d
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22c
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
X-List-Received-Date: Tue, 07 Feb 2017 08:40:01 -0000

--001a114304885c0a130547ecb18d
Content-Type: text/plain; charset=UTF-8

On Mon, 6 Feb 2017, 18:55 Jon McCune <jonmccune@google.com> wrote:

> Matthew,
>
> On Mon, Feb 6, 2017 at 8:43 AM, Matthew Garrett <mjg59@srcf.ucam.org>
> wrote:
>
> On Sun, Feb 05, 2017 at 01:28:20PM +0000, Vladimir 'phcoder' Serbinenko
> wrote:
> > See verify.h for the interface. Obviously if you need changes in the API,
> > please say.
>
> I think that's a starting point, but it doesn't seem sufficient for some
> of the cases I care about. For instance, measuring boot state isn't just
> about the files that are read - we also need to measure the commands
> that grub runs
>
>
> I'm not sure about measuring the commands that GRUB runs. GRUB's config
> file is a shell-like language, and measuring that file should give a pretty
> good indication of its behavior. In the grey area between "what is code?"
> and "what is data?", making the case that grub.cfg is code seems feasible,
> which greatly simplifies the work of whatever verifies attestations or
> binds/seals data. Although, implementations for these two don't really seem
> to be in conflict so maybe GRUB could be configured one way or the other.
>
Independently of this, it's still useful to have Linux command line to be
exposed to verifier if it wants to see it. I can imagine verifier wanting
to check Linux command line but not wanting to verify the grub config file.

>
> (I'm coming at this from the perspective of "gathering golden measurements
> by just-run-it-and-see considered harmful".)
>
>
> and the command line passed to the kernel, for instance.
>
>
> Agreed.
>
>
> Ideally we'd also have more context available in order to make a better
> decision about which PCR to measure something into,
>
>
> This is definitely interesting. Re: the scenario above, files could get
> measured into one place. Commands executed could get measured into another.
>
>
> but I can't think of
> a good way to do that simply by hooking open. That also seems to make it
> difficult to implement a handler that should only be verifying some
> objects - for instance, a UEFI secure boot handler only wants to verify
> the kernel (or something that's chainloaded) and ignore everything else.
>
>
> Best,
> -Jon
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114304885c0a130547ecb18d
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Mon, 6 Feb 2017, 18:=
55 Jon McCune &lt;<a href=3D"mailto:jonmccune@google.com">jonmccune@google.=
com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"=
 class=3D"gmail_msg"><div class=3D"gmail_extra gmail_msg"><div class=3D"gma=
il_quote gmail_msg">Matthew,</div><div class=3D"gmail_quote gmail_msg"><br =
class=3D"gmail_msg"></div><div class=3D"gmail_quote gmail_msg"></div></div>=
</div><div dir=3D"ltr" class=3D"gmail_msg"><div class=3D"gmail_extra gmail_=
msg"><div class=3D"gmail_quote gmail_msg">On Mon, Feb 6, 2017 at 8:43 AM, M=
atthew Garrett <span dir=3D"ltr" class=3D"gmail_msg">&lt;<a href=3D"mailto:=
mjg59@srcf.ucam.org" class=3D"gmail_msg" target=3D"_blank">mjg59@srcf.ucam.=
org</a>&gt;</span> wrote:<br class=3D"gmail_msg"><blockquote class=3D"gmail=
_quote gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex"><span class=3D"gmail_msg">On Sun, Feb 05, 2017 at 01:28:20PM=
 +0000, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br class=3D"gmail_msg"=
>
&gt; See verify.h for the interface. Obviously if you need changes in the A=
PI,<br class=3D"gmail_msg">
&gt; please say.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
</span>I think that&#39;s a starting point, but it doesn&#39;t seem suffici=
ent for some<br class=3D"gmail_msg">
of the cases I care about. For instance, measuring boot state isn&#39;t jus=
t<br class=3D"gmail_msg">
about the files that are read - we also need to measure the commands<br cla=
ss=3D"gmail_msg">
that grub runs</blockquote><div class=3D"gmail_msg"><br class=3D"gmail_msg"=
></div></div></div></div><div dir=3D"ltr" class=3D"gmail_msg"><div class=3D=
"gmail_extra gmail_msg"><div class=3D"gmail_quote gmail_msg"><div class=3D"=
gmail_msg">I&#39;m not sure about measuring the commands that GRUB runs. GR=
UB&#39;s config file is a shell-like language, and measuring that file shou=
ld give a pretty good indication of its behavior. In the grey area between =
&quot;what is code?&quot; and &quot;what is data?&quot;, making the case th=
at grub.cfg is code seems feasible, which greatly simplifies the work of wh=
atever verifies attestations or binds/seals data. Although, implementations=
 for these two don&#39;t really seem to be in conflict so maybe GRUB could =
be configured one way or the other.</div></div></div></div></blockquote></d=
iv><div>Independently of this, it&#39;s still useful to have Linux command =
line to be exposed to verifier if it wants to see it. I can imagine verifie=
r wanting to check Linux command line but not wanting to verify the grub co=
nfig file.</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><=
div dir=3D"ltr" class=3D"gmail_msg"><div class=3D"gmail_extra gmail_msg"><d=
iv class=3D"gmail_quote gmail_msg"><div class=3D"gmail_msg"><br class=3D"gm=
ail_msg"></div><div class=3D"gmail_msg">(I&#39;m coming at this from the pe=
rspective of &quot;gathering golden measurements by just-run-it-and-see con=
sidered harmful&quot;.)</div></div></div></div><div dir=3D"ltr" class=3D"gm=
ail_msg"><div class=3D"gmail_extra gmail_msg"><div class=3D"gmail_quote gma=
il_msg"><div class=3D"gmail_msg">=C2=A0</div><blockquote class=3D"gmail_quo=
te gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex"> and the command line passed to the kernel, for instance.<br cla=
ss=3D"gmail_msg"></blockquote><div class=3D"gmail_msg"><br class=3D"gmail_m=
sg"></div></div></div></div><div dir=3D"ltr" class=3D"gmail_msg"><div class=
=3D"gmail_extra gmail_msg"><div class=3D"gmail_quote gmail_msg"><div class=
=3D"gmail_msg">Agreed.</div></div></div></div><div dir=3D"ltr" class=3D"gma=
il_msg"><div class=3D"gmail_extra gmail_msg"><div class=3D"gmail_quote gmai=
l_msg"><div class=3D"gmail_msg">=C2=A0</div><blockquote class=3D"gmail_quot=
e gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex">
Ideally we&#39;d also have more context available in order to make a better=
<br class=3D"gmail_msg">
decision about which PCR to measure something into, </blockquote><div class=
=3D"gmail_msg"><br class=3D"gmail_msg"></div></div></div></div><div dir=3D"=
ltr" class=3D"gmail_msg"><div class=3D"gmail_extra gmail_msg"><div class=3D=
"gmail_quote gmail_msg"><div class=3D"gmail_msg">This is definitely interes=
ting. Re: the scenario above, files could get measured into one place. Comm=
ands executed could get measured into another.</div></div></div></div><div =
dir=3D"ltr" class=3D"gmail_msg"><div class=3D"gmail_extra gmail_msg"><div c=
lass=3D"gmail_quote gmail_msg"><div class=3D"gmail_msg">=C2=A0</div><blockq=
uote class=3D"gmail_quote gmail_msg" style=3D"margin:0 0 0 .8ex;border-left=
:1px #ccc solid;padding-left:1ex">but I can&#39;t think of<br class=3D"gmai=
l_msg">
a good way to do that simply by hooking open. That also seems to make it<br=
 class=3D"gmail_msg">
difficult to implement a handler that should only be verifying some<br clas=
s=3D"gmail_msg">
objects - for instance, a UEFI secure boot handler only wants to verify<br =
class=3D"gmail_msg">
the kernel (or something that&#39;s chainloaded) and ignore everything else=
.<br class=3D"gmail_msg">
<div class=3D"m_7914633294583759223HOEnZb gmail_msg"><div class=3D"m_791463=
3294583759223h5 gmail_msg"><br class=3D"gmail_msg"></div></div></blockquote=
><div class=3D"gmail_msg"><br class=3D"gmail_msg"></div></div></div></div><=
div dir=3D"ltr" class=3D"gmail_msg"><div class=3D"gmail_extra gmail_msg"><d=
iv class=3D"gmail_quote gmail_msg"><div class=3D"gmail_msg">Best,</div><div=
 class=3D"gmail_msg">-Jon</div><div class=3D"gmail_msg"><br class=3D"gmail_=
msg"></div><div class=3D"gmail_msg">=C2=A0</div></div></div></div>
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a114304885c0a130547ecb18d--


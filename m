Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cVqSS-0002A5-1r
	for mharc-grub-devel@gnu.org; Mon, 23 Jan 2017 21:03:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39453)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cVqSQ-00029y-CT
	for grub-devel@gnu.org; Mon, 23 Jan 2017 21:03:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cVqSP-0006ku-9I
	for grub-devel@gnu.org; Mon, 23 Jan 2017 21:03:38 -0500
Received: from mail-vk0-x230.google.com ([2607:f8b0:400c:c05::230]:34918)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cVqSP-0006kl-5Q
	for grub-devel@gnu.org; Mon, 23 Jan 2017 21:03:37 -0500
Received: by mail-vk0-x230.google.com with SMTP id x75so103259546vke.2
	for <grub-devel@gnu.org>; Mon, 23 Jan 2017 18:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=SHtkqBhMD61fi5UeXgIvw8VYqeCIiYSonJWNtrt8y7Q=;
	b=ho+1hO71IJmlK3izlHzILhaZFNyIIw7ZDwQmC70z8jF/Q24PRb7lnplcIX4J2IHoqe
	mynwUUERkeH+IwHbyrcRLkY1kHi+cbqPOMfySrsPHYBvAkfBCDASEOMueg6kw8ihkm3j
	MgRTzN3pbB3siW/23YfhBaQ3uF5KswYHmUjuTfof+Xjsy+Ufm5QVJOB74P8Q5xOB7CFw
	Cs2o5gwuSKe84ofU3AVUZjvvDA8jB13y3bCniX39JKpOcQF5vmoR9idhvrlxvC95WgvP
	4Hv9WD3pMCoLi9deGuNk4wknQ7IhC6qQuToSl5l+kQLq/pxi7T3EPH9g5NvfZ9N+oDKn
	hHpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=SHtkqBhMD61fi5UeXgIvw8VYqeCIiYSonJWNtrt8y7Q=;
	b=QNpSGCWXO+jyTD/H9sMqFg51lfg6JvEzeS1rSOzP1rXwEcBSMjcxN9tvGmes44b/zz
	PuXwU6nVSgM80BTJNMGKuI0788fMFgKDjxsm8+5yQpgzgwrvHfWqtK21s/2kstm1lRa5
	U8230o7Wgo0GhPeXfriM/PTzyeLowkdCD51ab1QWUDDdiniso3RIkIK3EYDN3TCF3WFD
	ZEngVAw6E00O84abWOUqO8tCTZScYaNDealnV7QO5016QOXstJlTXpB4kS7cnJQrtonq
	N9IppCBBZ1MTbJKANQWdNe28J8QmP+flZIHiAcBI8q99DoQzIKqlu3mgugl9e/2UxZrB
	t3QQ==
X-Gm-Message-State: AIkVDXJ8Rd8cM2UNasz+ZvDYXR/vn62cwuTt1A+hrqxJ7GNAi53wJJdVg8dwgjPPs4+XqBrdjRbniuKMTbGLMg==
X-Received: by 10.31.79.132 with SMTP id d126mr5531992vkb.24.1485223416310;
	Mon, 23 Jan 2017 18:03:36 -0800 (PST)
MIME-Version: 1.0
References: <20170124003828.24762-1-mjg59@coreos.com>
	<CAEaD8JOvBOos-tQWjF8XBuQnyA2O3rXdRfdT2QDYdwR4L+H-rw@mail.gmail.com>
	<CAPeXnHt2Pa8u-e4FG+RnCAZvpyfsGjMMj9brpt=5qAGzwTff6w@mail.gmail.com>
In-Reply-To: <CAPeXnHt2Pa8u-e4FG+RnCAZvpyfsGjMMj9brpt=5qAGzwTff6w@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 24 Jan 2017 02:03:26 +0000
Message-ID: <CAEaD8JO7mkz+oJU89iXcrtQiCM3i813C4J828U9o6d8AU7GQHg@mail.gmail.com>
Subject: Re: Support for TPM measurements on UEFI systems
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114dd4cc2432460546cd8673
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::230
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
X-List-Received-Date: Tue, 24 Jan 2017 02:03:39 -0000

--001a114dd4cc2432460546cd8673
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Ok. Good. Still, can we use verifiers framework ? We can adjust it if
needed. Also it's still post-release material

On Tue, 24 Jan 2017, 04:34 Matthew Garrett <mjg59@coreos.com> wrote:

> On Mon, Jan 23, 2017 at 5:29 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> > For policy reasons we can't put any TPM code into GNU project. Can we u=
se
> > verifiers framework for this rather than custom hooks? This would allow
> your
> > code to be a single module that can be put into a separate repo rather
> than
> > a complex patch set. Verifiers framework is in separate branch
> verifiers. I
> > didn't look into details of patches. This has to be postponed after
> release
>
> From https://www.gnu.org/philosophy/can-you-trust.html
>
> "Therefore, we conclude that the =E2=80=9CTrusted Platform Modules=E2=80=
=9D available
> for PCs are not dangerous, and there is no reason not to include one
> in a computer or support it in system software."
>
> There's no problem including TPM support in GNU projects.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114dd4cc2432460546cd8673
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Ok. Good. Still, can we use verifiers framework ? We can adj=
ust it if needed. Also it&#39;s still post-release material</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, 24 Jan 2017, 04:34 =
Matthew Garrett &lt;<a href=3D"mailto:mjg59@coreos.com">mjg59@coreos.com</a=
>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0=
 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Mon, Jan 23, 2017 a=
t 5:29 PM, Vladimir &#39;phcoder&#39; Serbinenko<br class=3D"gmail_msg">
&lt;<a href=3D"mailto:phcoder@gmail.com" class=3D"gmail_msg" target=3D"_bla=
nk">phcoder@gmail.com</a>&gt; wrote:<br class=3D"gmail_msg">
&gt; For policy reasons we can&#39;t put any TPM code into GNU project. Can=
 we use<br class=3D"gmail_msg">
&gt; verifiers framework for this rather than custom hooks? This would allo=
w your<br class=3D"gmail_msg">
&gt; code to be a single module that can be put into a separate repo rather=
 than<br class=3D"gmail_msg">
&gt; a complex patch set. Verifiers framework is in separate branch verifie=
rs. I<br class=3D"gmail_msg">
&gt; didn&#39;t look into details of patches. This has to be postponed afte=
r release<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
From <a href=3D"https://www.gnu.org/philosophy/can-you-trust.html" rel=3D"n=
oreferrer" class=3D"gmail_msg" target=3D"_blank">https://www.gnu.org/philos=
ophy/can-you-trust.html</a><br class=3D"gmail_msg">
<br class=3D"gmail_msg">
&quot;Therefore, we conclude that the =E2=80=9CTrusted Platform Modules=E2=
=80=9D available<br class=3D"gmail_msg">
for PCs are not dangerous, and there is no reason not to include one<br cla=
ss=3D"gmail_msg">
in a computer or support it in system software.&quot;<br class=3D"gmail_msg=
">
<br class=3D"gmail_msg">
There&#39;s no problem including TPM support in GNU projects.<br class=3D"g=
mail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a114dd4cc2432460546cd8673--


Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c8spZ-0003Ac-8L
	for mharc-grub-devel@gnu.org; Mon, 21 Nov 2016 12:56:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40831)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1c8spX-00039q-Om
	for grub-devel@gnu.org; Mon, 21 Nov 2016 12:56:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1c8spW-0002Zz-Hu
	for grub-devel@gnu.org; Mon, 21 Nov 2016 12:56:35 -0500
Received: from mail-wm0-x22b.google.com ([2a00:1450:400c:c09::22b]:37334)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jonmccune@google.com>)
	id 1c8spW-0002Z3-Am
	for grub-devel@gnu.org; Mon, 21 Nov 2016 12:56:34 -0500
Received: by mail-wm0-x22b.google.com with SMTP id t79so158465372wmt.0
	for <grub-devel@gnu.org>; Mon, 21 Nov 2016 09:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=WKdVoFzQ8Hm77hfjlkxm57dBcZ5KnlIDk515SyiEENY=;
	b=DhIW8F1nDKzZ/ZAJjdDtH9lKDeY9WeWw7IMN0Wv10gYnvFPvUh1tWb2C9PDgzlkRgC
	lN0eRR+m/Yp6prK8dqSuEWluUGCX9BzpLLEJTPOrX6xpsg5uGzTKkZrfrU04afvSwgN4
	B4sU7dUah+huC41bKqS1Kk6A4Np+QpjhlzgThQMup0nAQkKMj7W9/fWe3tpz8gVIvFGl
	iShV0c/RtniaFaV+MtpQl1Jil9OV0e8mIDRMLMcz/qT+c5VZ9nRyIc5qAyqFSMevTiQ3
	v+IL0GPTrntAoajzSUJwJLa6/ryf/LixLJpYGbNfZnBG9wS+newm4zOh1IqVcDbKbVHe
	d7tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=WKdVoFzQ8Hm77hfjlkxm57dBcZ5KnlIDk515SyiEENY=;
	b=MYlZLXj9d6coQ2pCGfr630VOHNsSYA5z1vSI8KWnxGLJORjuDDx93k3MZKZr6Ez5oL
	zC3ubP0PWUVj5ndmj5DfahoVvd6d5pBwZgxlHsQgnDgsgVzj1CSCWRIjsc0ifsi0TH7l
	a+k9BuefR1Fm4CYelCvQ5TkLkQTG4oGeeCof2gogerMJMGC3auLrB+dfHfqiNv1nurXZ
	9ozxNwqmo++HA3yR15KrDt0YqQQfDc3mqZBSVlngEkTQJisfE9BlMQePzDOE6AHztYPa
	RKWUSoQwUqXh/dYSKTIea4L9aej9mnheWlCkYt4NBT3hd0ADbLMEvhNW2a/s8oW1iXut
	Mdnw==
X-Gm-Message-State: AKaTC00jx3dgh7WgqmZWoYK9zEwPu3hi+ZeIIgUjqms/TMtleVOhKNmGxi4Vb8Ds4FR8kEOT1IchkzRLmPFaCEHz
X-Received: by 10.28.74.25 with SMTP id x25mr16603207wma.74.1479750989812;
	Mon, 21 Nov 2016 09:56:29 -0800 (PST)
MIME-Version: 1.0
Received: by 10.28.29.201 with HTTP; Mon, 21 Nov 2016 09:56:29 -0800 (PST)
In-Reply-To: <20161121144556.GC22877@router-fw-old.local.net-space.pl>
References: <1479470408-33746-1-git-send-email-ignat@cloudflare.com>
	<20161121144556.GC22877@router-fw-old.local.net-space.pl>
From: Jon McCune <jonmccune@google.com>
Date: Mon, 21 Nov 2016 09:56:29 -0800
Message-ID: <CADtfRCWc2tVTHn3_MRZUkCzP-AkzYij=wuQ=VikJk3JdNoC0HQ@mail.gmail.com>
Subject: Re: [PATCH] verify: search keyid in hashed signature subpackets
	(repost)
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ignat@cloudflare.com, Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=001a114e1f7e1b1ac70541d360d4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22b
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
X-List-Received-Date: Mon, 21 Nov 2016 17:56:36 -0000

--001a114e1f7e1b1ac70541d360d4
Content-Type: text/plain; charset=UTF-8

On Mon, Nov 21, 2016 at 6:45 AM, Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Nov 18, 2016 at 12:00:08PM +0000, Ignat Korchagin wrote:
> > Reposting this, as requested by Daniel and rebasing on current tree.
> >
> > Currently GRUB2 verify logic searches PGP keyid only in unhashed
> subpackets of PGP signature packet. As a result, signatures generated with
> GoLang openpgp package (https://godoc.org/golang.org/x/crypto/openpgp)
> could not be verified, because this package puts keyid in hashed subpackets
> and GRUB code never initializes the keyid variable, therefore is not able
> to find "verification key" with id 0x0.
>

I think it would be wise to include a brief argument citing the OpenPGP RFC
that this change is compliant. Compatibility with an existing
implementation is valuable, but let's make sure the appropriate code is
being changed. (I haven't looked carefully myself.)

Thanks,
-Jon

--001a114e1f7e1b1ac70541d360d4
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On M=
on, Nov 21, 2016 at 6:45 AM, Daniel Kiper <span dir=3D"ltr">&lt;<a href=3D"=
mailto:dkiper@net-space.pl" target=3D"_blank">dkiper@net-space.pl</a>&gt;</=
span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8e=
x;border-left:1px #ccc solid;padding-left:1ex">On Fri, Nov 18, 2016 at 12:0=
0:08PM +0000, Ignat Korchagin wrote:<br>
&gt; Reposting this, as requested by Daniel and rebasing on current tree.<b=
r>
&gt;<br>
&gt; Currently GRUB2 verify logic searches PGP keyid only in unhashed subpa=
ckets of PGP signature packet. As a result, signatures generated with GoLan=
g openpgp package (<a href=3D"https://godoc.org/golang.org/x/crypto/openpgp=
" rel=3D"noreferrer" target=3D"_blank">https://godoc.org/golang.org/<wbr>x/=
crypto/openpgp</a>) could not be verified, because this package puts keyid =
in hashed subpackets and GRUB code never initializes the keyid variable, th=
erefore is not able to find &quot;verification key&quot; with id 0x0.<br></=
blockquote><div><br></div><div>I think it would be wise to include a brief =
argument citing the OpenPGP RFC that this change is compliant. Compatibilit=
y with an existing implementation is valuable, but let&#39;s make sure the =
appropriate code is being changed. (I haven&#39;t looked carefully myself.)=
</div><div><br></div><div>Thanks,</div><div>-Jon</div><div><br></div><div><=
br></div></div></div></div>

--001a114e1f7e1b1ac70541d360d4--


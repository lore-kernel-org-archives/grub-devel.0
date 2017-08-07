Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1deinO-0000Je-SE
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 10:14:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33769)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deinL-0000Iy-Og
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:14:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deinK-0001vR-BG
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:14:11 -0400
Received: from mail-yw0-x22b.google.com ([2607:f8b0:4002:c05::22b]:33235)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1deinK-0001vK-6Q
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:14:10 -0400
Received: by mail-yw0-x22b.google.com with SMTP id p68so3493161ywg.0
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 07:14:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=PT1LjsFfEah/qPBgM+xSKQDc5ANJrjadY7b1ecLuKt8=;
	b=VIYAFvrMJaTVGgWbZCr8ZJ1ULa9qbXHG94lgFns/97Z8ekBNmKfpfKl7ewZB5ebKEP
	nzxeX8wI5FzXhJvd6SbtU27HBQdvHvpV8AQQ7EqkTOM2H5/RzX3FvxK4th+EowZr4z1K
	3dQ1EY2N0p8ULsQnpM17ZqWJn0OO99HCF3JaFakiM6nex3IGha/n8D++uzB4GEhDXXtB
	D3pUJ1TwcjMbi8y91bkYC2p29ucZlnIT9o430NRUrVzXRJlvVRhmuyL1WUBJ/bBcevhC
	HcSfJfndJg3Iov5uA3z0qvJ11HI777IJ8UrD0NgmdMpyAK4J8iCHaciZtK8Y/qopgHC6
	t6tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=PT1LjsFfEah/qPBgM+xSKQDc5ANJrjadY7b1ecLuKt8=;
	b=sfW+vF7QVnU3cvnUFYZ5SqsTS1PwLTpLbybsTX0XgsFpv9WnEwE+i9xY1CXkK03+WO
	8W/J1LC/lYOdl+v1xRpCx0V03wvBp8ElbMu2Tfz/Z+Nge0wex2J915TDrkghmdTwvDi3
	RO5x7q18HwFnv15tRJcM6cFBz3SrQMCItvZIb3jqsRQgr9Iy0wUVHwbJI2cpFoQUh8N3
	yVy/W5gIB90Iqoi6ZD6DeJkIx5KpXIXjZUF0mzYaxt4zGfxFroHztqm0ruxFRjafW7kJ
	XEXK1OXiwC+h34Ad7pJigxZabIMB3XpVdGV1qzMJocnGneZKUloM/Z6GVubC1vUtcYrm
	fVoQ==
X-Gm-Message-State: AHYfb5hWAEZyVsW5U/Dk04MrL4KlHYtMsaW6XLdW5w82eF+bCRZD5Sno
	xbABJN8xNspxZx+gVPOO3/NUVmSUXY/K
X-Received: by 10.13.216.85 with SMTP id a82mr610644ywe.122.1502115249258;
	Mon, 07 Aug 2017 07:14:09 -0700 (PDT)
MIME-Version: 1.0
References: <20170630123349.24if2itj43sw7wpr@riva.ucam.org>
	<CAEaD8JPFj-CwM9MxVgqvBpdMw-_LxRr6v9KFH7fqUTmpq2y9_A@mail.gmail.com>
	<20170630125002.tmmx77tzcdtng5xs@riva.ucam.org>
In-Reply-To: <20170630125002.tmmx77tzcdtng5xs@riva.ucam.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 14:13:58 +0000
Message-ID: <CAEaD8JPmxjW3uiHW=PfzCGP8RZEc+1GazaTeM4JpNYNO2=HFgQ@mail.gmail.com>
Subject: Re: [tuellmann@kit.edu: Bug#866603: grub-common: enabling
	metadata_csum_seed feature on ext4 renders system unbootable]
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: 866603-forwarded@bugs.debian.org,
	=?UTF-8?Q?Thorsten_T=C3=BCllmann?= <tuellmann@kit.edu>
Content-Type: multipart/alternative; boundary="001a114e3d8ad84fef05562a751b"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::22b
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
X-List-Received-Date: Mon, 07 Aug 2017 14:14:13 -0000

--001a114e3d8ad84fef05562a751b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Makes sense. Go ahead with ignoring this flag

Le Fri, Jun 30, 2017 =C3=A0 2:50 PM, Colin Watson <cjwatson@debian.org> a =
=C3=A9crit :

> On Fri, Jun 30, 2017 at 12:43:02PM +0000, Vladimir 'phcoder' Serbinenko
> wrote:
> > =D0=BF=D1=82, 30 =D0=B8=D1=8E=D0=BD. 2017 =D0=B3., 14:38 Colin Watson <=
cjwatson@debian.org>:
> > > Could we possibly just ignore this feature for GRUB?  For better or
> > > worse we don't implement metadata checksumming, and we're only doing
> > > read-only access, so I think it would be reasonably safe to ignore
> > > metadata_csum_seed since we wouldn't do anything with it anyway.
> >
> > Is it incompat rather than ro_compat? If so, why?
>
> It's incompat, and I don't know.  Maybe it's incompat but only if you
> implement metadata_csum (which would make sense).
>
> --
> Colin Watson                                       [cjwatson@debian.org]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114e3d8ad84fef05562a751b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Makes sense. Go ahead with ignoring this flag</div><br><di=
v class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0Fri, Jun 30, 2017 =C3=A0=
=C2=A02:50 PM, Colin Watson &lt;<a href=3D"mailto:cjwatson@debian.org">cjwa=
tson@debian.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">On Fri, Jun 30, 2017 at 12:43:02PM +0000, Vladimir &#39;phcoder&#3=
9; Serbinenko wrote:<br>
&gt; =D0=BF=D1=82, 30 =D0=B8=D1=8E=D0=BD. 2017 =D0=B3., 14:38 Colin Watson =
&lt;<a href=3D"mailto:cjwatson@debian.org" target=3D"_blank">cjwatson@debia=
n.org</a>&gt;:<br>
&gt; &gt; Could we possibly just ignore this feature for GRUB?=C2=A0 For be=
tter or<br>
&gt; &gt; worse we don&#39;t implement metadata checksumming, and we&#39;re=
 only doing<br>
&gt; &gt; read-only access, so I think it would be reasonably safe to ignor=
e<br>
&gt; &gt; metadata_csum_seed since we wouldn&#39;t do anything with it anyw=
ay.<br>
&gt;<br>
&gt; Is it incompat rather than ro_compat? If so, why?<br>
<br>
It&#39;s incompat, and I don&#39;t know.=C2=A0 Maybe it&#39;s incompat but =
only if you<br>
implement metadata_csum (which would make sense).<br>
<br>
--<br>
Colin Watson=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0[<a href=3D"mailto:cjwatson@debian.org" target=3D"_blank">cjwatson@debia=
n.org</a>]<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a114e3d8ad84fef05562a751b--


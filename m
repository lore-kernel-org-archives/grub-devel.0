Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1efEZp-0000bo-Qv
	for mharc-grub-devel@gnu.org; Fri, 26 Jan 2018 19:42:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50136)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1efEZm-0000bC-CO
	for grub-devel@gnu.org; Fri, 26 Jan 2018 19:42:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1efEZk-0003lD-UG
	for grub-devel@gnu.org; Fri, 26 Jan 2018 19:42:34 -0500
Received: from mail-ot0-x244.google.com ([2607:f8b0:4003:c0f::244]:42341)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1efEZk-0003k8-MO
	for grub-devel@gnu.org; Fri, 26 Jan 2018 19:42:32 -0500
Received: by mail-ot0-x244.google.com with SMTP id s3so1923158otc.9
	for <grub-devel@gnu.org>; Fri, 26 Jan 2018 16:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=gOMQ9/fsV+whu1kn+OOJ36s1P+dVU9ge/htKQ/+cy6o=;
	b=rySFJzswiqTBtn6YTMSjRla1a3BvIghih5/clhdT/mMyBxwn0kTPh8oslSBJMQgbiF
	+g7a4xGENyYr57HXww28cR99OHTe7AwqohqNzMS8USduweHm33ZqRWAN04FHOYAOvbVS
	m4vkI2rLV43zftJTJYiCOHugYVQv5eGhMQqCwBm71GHkKMG4si/xMCygK0HkJI7FDRtV
	5MojC8hjrExY+ygyvaly2x+FDME6ejGZoa50MuM8K3Q/YnIf6+F6Oq2qvybBv3t1OFFs
	J5k2Mfd537LAGRlhWOcTjUZHGouiQG8TXPVRltF1TpIhAIkEutBoaqhIiuqHXInVqmMz
	g2Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=gOMQ9/fsV+whu1kn+OOJ36s1P+dVU9ge/htKQ/+cy6o=;
	b=TwPf/BIf0iEfZ4581UqEw+4KiWPv58Ih7ypWpUVvKGOZzIat9MQZbQEGwSXBtNy6HU
	UwAkPS/aYN2BtDhkZotAkcrhXiNXszV4KzlW5NOzWF+hhAPVUJHYCeXpWny2ZzP7qTy2
	PipBUY3n1jbtRy5R4O5l0JUUn2t6ExP8aMYa/TgCKS7+hV/hGF7tm+Qb6yBtf4ak6N8q
	ZEiN4Fv6mBl/5D003KCN7/foQvgcJ690vAjDXkRvbTiApepIaeV1sow5f3qW59fX3GGn
	P9NAsTNMPZy4wIEXibzONA67ZJ35eLk72yRrxYXEvCNi4qV7324N+9ogO3gRHFDI99j8
	Y8wA==
X-Gm-Message-State: AKwxytfJJfLCa106FFC/Lfvk6KeolfGZzuId8/Bwl/zUmQrJLXX2Maep
	lnj3Rum0qF0a2MhhAPSGkXQmdsNHObKhW5h+CNA=
X-Google-Smtp-Source: AH8x225oSwBw8R8SHxeEhBFFlwRv+c2oLXToJgTyHx0amywiYp8uIQBXt4e2/XDfBUtKLv2odl4vGgVU47i54HtdJ28=
X-Received: by 10.157.60.119 with SMTP id j52mr17149564ote.353.1517013750200; 
	Fri, 26 Jan 2018 16:42:30 -0800 (PST)
MIME-Version: 1.0
References: <20180125135655.GA45678@x220>
In-Reply-To: <20180125135655.GA45678@x220>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 27 Jan 2018 00:42:19 +0000
Message-ID: <CAEaD8JM2x=hzJieEb=ps_SOsn=zGDhQnEQeZrhAFghpYM7sVrg@mail.gmail.com>
Subject: Re: [HELP] cryptomount is slow,
	what is the proper way to [PATCH] libgcrypt-grub?
To: tomli@tomli.me
Cc: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="001a11c00fe2b33b6b0563b749ca"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c0f::244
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
X-List-Received-Date: Sat, 27 Jan 2018 00:42:36 -0000

--001a11c00fe2b33b6b0563b749ca
Content-Type: text/plain; charset="UTF-8"

On Thu, 25 Jan 2018, 14:57 , <tomli@tomli.me> wrote:

> phcoder and everyone else on the list, hello.
>
> As many of you know, the builtin LUKS decryption in GRUB is a major feature
> that enables many advanced setups, such as coreboot-based Full Disk
> Encryption.
>
> However, it has been reported [1] the speed of cryptomount is extremely
> slow.
> On my box, if a large number of iterations is used (by default), GNU/Linux
> takes
> 2 seconds to derive the LUKS master key, while on GRUB, it takes about 40
> seconds.
>
> It strongly affects the usability of LUKS on GRUB. On one hand, if user
> chooses
> a large number of iterations, GRUB will take at least 40 seconds to unlock
> an
> encrypted partition. If a typo is made while entering the passphrase, it
> will
> be even slower. It forces many users to choose a smaller number of
> iterations, but
> it makes the passphrase more vulnerable to brute-force attacks from modern
> CPUs
> and GPUs with their ever-increasing computational power, and thus
> discouraged by
> LUKS developers. The performance issue must be solved.
>
> I've investigated the cause of the issue, and I found the culprit is the
> C-implementation of SHA-512 hash function, which is essential for a 256-bit
> encryption setup. Since SHA-512 manipulates 64-bit integers, its
> performance is
> very poor on x86.
>
> Now, I'm working on some GRUB hacking to integrate a SSE2-optimized
> version of
> SHA512 hash function for GRUB on x86. It would boost the performance of key
> derivation by 400%. I've already added the implementation to
> libgcrypt-grub, and
> it would be automatically selected based on CPUID, in the same way as
> libgcrypt
> does it in the upstream.
>
In GRUB SSE registers are disabled. If you want to use SSE, you need to
make sure you enable them and that they are disabled again before kernel
handoff

>
> The problem is, when I has finished these improvements, and tried to
> compile
> GRUB, I realized the libgcrypt in GRUB is somehow automatically imported
> from
> the upstream, and preprocessed by import_gcry.py. I've read import_gcry.py
> and
> found it was complicated, it generates new code, compiler flags, etc, and
> pack
> different algorithms to loadable modules.
>
> I have no idea about how to integrate my changes. For example, how to link
> .c
> and .S assembly together in the same GRUB module by changing
> import_gcry.py?
> I can't understand. From some comments, modifications of libgcrypt itself
> is not
> allowed at all, and import_gcry.py should do all the additional fixups?
>
Yes, just put your version of libgcrypt there and rerun ./autogen.sh

>
> So what is the proper way to add new code and optimizations to
> libgcrypt-grub,
> and integrate it to GRUB?
>
> Happy Hacking,
> Tom Li
>
> [1] http://lists.gnu.org/archive/html/grub-devel/2016-10/msg00018.html
>

--001a11c00fe2b33b6b0563b749ca
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, 25 Jan 2018, 14=
:57 , &lt;<a href=3D"mailto:tomli@tomli.me">tomli@tomli.me</a>&gt; wrote:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">phcoder and everyone else on the lis=
t, hello.<br>
<br>
As many of you know, the builtin LUKS decryption in GRUB is a major feature=
<br>
that enables many advanced setups, such as coreboot-based Full Disk Encrypt=
ion.<br>
<br>
However, it has been reported [1] the speed of cryptomount is extremely slo=
w.<br>
On my box, if a large number of iterations is used (by default), GNU/Linux =
takes<br>
2 seconds to derive the LUKS master key, while on GRUB, it takes about 40 s=
econds.<br>
<br>
It strongly affects the usability of LUKS on GRUB. On one hand, if user cho=
oses<br>
a large number of iterations, GRUB will take at least 40 seconds to unlock =
an<br>
encrypted partition. If a typo is made while entering the passphrase, it wi=
ll<br>
be even slower. It forces many users to choose a smaller number of iteratio=
ns, but<br>
it makes the passphrase more vulnerable to brute-force attacks from modern =
CPUs<br>
and GPUs with their ever-increasing computational power, and thus discourag=
ed by<br>
LUKS developers. The performance issue must be solved.<br>
<br>
I&#39;ve investigated the cause of the issue, and I found the culprit is th=
e<br>
C-implementation of SHA-512 hash function, which is essential for a 256-bit=
<br>
encryption setup. Since SHA-512 manipulates 64-bit integers, its performanc=
e is<br>
very poor on x86.<br>
<br>
Now, I&#39;m working on some GRUB hacking to integrate a SSE2-optimized ver=
sion of<br>
SHA512 hash function for GRUB on x86. It would boost the performance of key=
<br>
derivation by 400%. I&#39;ve already added the implementation to libgcrypt-=
grub, and<br>
it would be automatically selected based on CPUID, in the same way as libgc=
rypt<br>
does it in the upstream.<br></blockquote></div><div>In GRUB SSE registers a=
re disabled. If you want to use SSE, you need to make sure you enable them =
and that they are disabled again before kernel handoff</div><div class=3D"g=
mail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bo=
rder-left:1px #ccc solid;padding-left:1ex">
<br>
The problem is, when I has finished these improvements, and tried to compil=
e<br>
GRUB, I realized the libgcrypt in GRUB is somehow automatically imported fr=
om<br>
the upstream, and preprocessed by import_gcry.py. I&#39;ve read import_gcry=
.py and<br>
found it was complicated, it generates new code, compiler flags, etc, and p=
ack<br>
different algorithms to loadable modules.<br>
<br>
I have no idea about how to integrate my changes. For example, how to link =
.c<br>
and .S assembly together in the same GRUB module by changing import_gcry.py=
?<br>
I can&#39;t understand. From some comments, modifications of libgcrypt itse=
lf is not<br>
allowed at all, and import_gcry.py should do all the additional fixups?<br>=
</blockquote></div><div>Yes, just put your version of libgcrypt there and r=
erun ./autogen.sh</div><div class=3D"gmail_quote"><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex">
<br>
So what is the proper way to add new code and optimizations to libgcrypt-gr=
ub,<br>
and integrate it to GRUB?<br>
<br>
Happy Hacking,<br>
Tom Li<br>
<br>
[1] <a href=3D"http://lists.gnu.org/archive/html/grub-devel/2016-10/msg0001=
8.html" rel=3D"noreferrer" target=3D"_blank">http://lists.gnu.org/archive/h=
tml/grub-devel/2016-10/msg00018.html</a><br>
</blockquote></div>

--001a11c00fe2b33b6b0563b749ca--


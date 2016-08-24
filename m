Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bcaVV-0000Me-8m
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2016 11:54:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55975)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bcaVT-0000Jl-2p
	for grub-devel@gnu.org; Wed, 24 Aug 2016 11:54:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bcaVO-0004Ly-0n
	for grub-devel@gnu.org; Wed, 24 Aug 2016 11:54:22 -0400
Received: from mail-lf0-f65.google.com ([209.85.215.65]:33746)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bcaVN-0004Lk-PD
	for grub-devel@gnu.org; Wed, 24 Aug 2016 11:54:17 -0400
Received: by mail-lf0-f65.google.com with SMTP id f93so1052283lfi.0
	for <grub-devel@gnu.org>; Wed, 24 Aug 2016 08:54:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=dDIvjIwo8aqUHMeDsqre6NOcoZMeqQ0kQHa3/Oa5a5w=;
	b=OoevSpyj7zNlvwPC7HRxFLG24TDcsG/x/6Iq+fQDl5vH+mQRDRoENMDHQdkYy1Kr1C
	3eidn/voZ4bPEEyPNKrRce7Vs28mG1gsGWxRhL1pgvt3Xn0xMOd0kUObppqKhCTwWlzI
	kQWyBIEf87WssMFC3E8AYa2LgoTRZfytBjJ6FPk2x3gZAnmY6TrJswLz3vXUACHhbQCd
	aoOu/uM1OPuEF+ImUvokM6Pqykju4VWQkMreJ4GwF6umlcJXS0bPaOqgo61497n4221n
	ckUJYBGh+f71yFgV1d73q5E2rSt49X2m3ll0FQlfbYowsMp+5mVF0Aa8PM0j+rHMturv
	xocQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=dDIvjIwo8aqUHMeDsqre6NOcoZMeqQ0kQHa3/Oa5a5w=;
	b=eMP2u0wGG7CDpNeeHYCT+T0d0m1ALyEb4dZb7MI/wuhPSXUKSMLv55GwLFbkJZu0Ny
	9LwJlrdHUvZpLLRnsSaQCu+Wm7iU2c6+y++UMRk2ZE9T/ktDpVlgCCCPkV/j4JMVslZ+
	QYSaV6l9+McxkHuwpkb7I1RpEKqCCnW8Ddmv+Wr7Ufggf6M0QnYHBnf/3BmFO5g3DoYx
	MdrXHec1QYeUOukebAtHIbmr7up1Kv6wjn8ekYeUNnQwmE3tW74AJXmygDyWD7iDTDfc
	cDflGc0z7ptQW0prSVnuXhHSiht2EDdR5XzbgRlVmcm3sgIsaaD3nikYdNW+ZdfMBYNH
	u5XA==
X-Gm-Message-State: AE9vXwMRkKvnMKTWsmD9Gi0zeVblbI5u3T3VZDI/BiuArfNRgVFLIK89gWnZRlUCzf9CcDl1NmxaJuxMIrqZsg==
X-Received: by 10.25.89.15 with SMTP id n15mr1186976lfb.163.1472053996144;
	Wed, 24 Aug 2016 08:53:16 -0700 (PDT)
MIME-Version: 1.0
References: <1472045782-11346-1-git-send-email-carlo@caione.org>
In-Reply-To: <1472045782-11346-1-git-send-email-carlo@caione.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 24 Aug 2016 15:53:05 +0000
Message-ID: <CAEaD8JNq8FFwgnW+uO3K7Sc6CfJ6v4h2J0E+o4nMMKzmmh6UPg@mail.gmail.com>
Subject: Re: [PATCH] Issue reading >4GB loopback image via grub exfat
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1141229a87ce09053ad34733
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.65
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
X-List-Received-Date: Wed, 24 Aug 2016 15:54:24 -0000

--001a1141229a87ce09053ad34733
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

You forgot to attach the patch

Le mer. 24 ao=C3=BBt 2016 17:52, Carlo Caione <carlo@caione.org> a =C3=A9cr=
it :

> From: Carlo Caione <carlo@endlessm.com>
>
> We have a big image (~6GB) in an exFAT partition. We want to read the
> content
> of the image using the loopback command in grub.
>
> What we get is an error message:
>
> grub> loopback loop0 (hd1,gpt1)/endless/endless.img
> grub> ls (loop0,gpt3)/boot
> error: attempt to read or write outside of disk `loop0'.
>
> We traced this error back to the wrong type for the 'file_size' variable
> in the
> 'grub_fat_data' struct. When MODE_EXFAT is defined and grub is compiled f=
or
> i386-pc, 'file_size' is still a 32bit variable when it should really be a
> 64bit
> variable to fully contain the size of the >4GB file we are dealing with.
>
> Carlo Caione (1):
>   FAT/exFAT: Fix wrong size detection for files > 4GB
>
>  grub-core/fs/fat.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> --
> 2.7.4
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1141229a87ce09053ad34733
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">You forgot to attach the patch</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le mer. 24 ao=C3=BBt 2016 1=
7:52, Carlo Caione &lt;<a href=3D"mailto:carlo@caione.org">carlo@caione.org=
</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: =
Carlo Caione &lt;<a href=3D"mailto:carlo@endlessm.com" target=3D"_blank">ca=
rlo@endlessm.com</a>&gt;<br>
<br>
We have a big image (~6GB) in an exFAT partition. We want to read the conte=
nt<br>
of the image using the loopback command in grub.<br>
<br>
What we get is an error message:<br>
<br>
grub&gt; loopback loop0 (hd1,gpt1)/endless/endless.img<br>
grub&gt; ls (loop0,gpt3)/boot<br>
error: attempt to read or write outside of disk `loop0&#39;.<br>
<br>
We traced this error back to the wrong type for the &#39;file_size&#39; var=
iable in the<br>
&#39;grub_fat_data&#39; struct. When MODE_EXFAT is defined and grub is comp=
iled for<br>
i386-pc, &#39;file_size&#39; is still a 32bit variable when it should reall=
y be a 64bit<br>
variable to fully contain the size of the &gt;4GB file we are dealing with.=
<br>
<br>
Carlo Caione (1):<br>
=C2=A0 FAT/exFAT: Fix wrong size detection for files &gt; 4GB<br>
<br>
=C2=A0grub-core/fs/fat.c | 6 +++++-<br>
=C2=A01 file changed, 5 insertions(+), 1 deletion(-)<br>
<br>
--<br>
2.7.4<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a1141229a87ce09053ad34733--


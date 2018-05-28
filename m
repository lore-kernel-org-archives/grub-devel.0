Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fNR5e-0003DU-5m
	for mharc-grub-devel@gnu.org; Mon, 28 May 2018 18:58:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57649)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1fNR5c-0003DO-BK
	for grub-devel@gnu.org; Mon, 28 May 2018 18:58:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1fNR5b-0003c6-6b
	for grub-devel@gnu.org; Mon, 28 May 2018 18:58:08 -0400
Received: from mail-wm0-x22f.google.com ([2a00:1450:400c:c09::22f]:54594)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1fNR5b-0003bc-05
	for grub-devel@gnu.org; Mon, 28 May 2018 18:58:07 -0400
Received: by mail-wm0-x22f.google.com with SMTP id f6-v6so35449964wmc.4
	for <grub-devel@gnu.org>; Mon, 28 May 2018 15:58:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=EyzAGDbybZ7krF/oCMDmGZCRqtXJqoYjxacmx7f0ELQ=;
	b=Plv+8hRAqzbmtErwWoyQKsNIbd0/La0Uzux4Sx9nXt9m/cwffMccMVIewKcCxsEnhn
	RfU8s/TrlFIajQ8pDfZbzqs0Fk9hfKL/uxGbsEdB2imHaMeptjhihh5wBiOJIuIYVvFF
	uazNVsdgaxN4pVaoRf4vqQdF80mI8qfUZtDszjzI1ZDjjdB9NzJzUY50au8Buy5cLieB
	GG1GECz8x+OpI11ydEeNcxRHEXlTfY6j8XwNZg6qdihBh7/OBOvhLek7R1Px7baZat5H
	OCHKgcrced97X1dJaQ/8H0FCLLiD+9Pol1fT8CSp8drppcJ0wPH5KTh98cTZPeB0Ocku
	CuZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=EyzAGDbybZ7krF/oCMDmGZCRqtXJqoYjxacmx7f0ELQ=;
	b=WsvY8ZruAvZh5zgM9vo1nBSKT2cEuFfowkEWLS/QBGVht7gtzY3lfA9b+yHw+P3XOS
	i7PrWAu6mv4L9wbO4pw084zCmsgDA8+Gu+HZorthiNT8E5WRMCyKo0j1mCCho1Ahl0yh
	hzY1rGtKAjElm2F8nbzN201e77CSq6PuFK8No4Vg8Db9N+PtnLyRd/8ZItXVAQblo4Lt
	LqtVzTMub7hBSg5/mF5QfpIabwdZ0E5DIxfcZoPGS3W8E914I2un6NJFQdIgnGP7583S
	DWvaTc8Wq2rogvjzH1wXJjKxdHzIGwRln14nlny3J+aHih1zwxqMZ5T+o2QPr21p5F67
	NLow==
X-Gm-Message-State: ALKqPwcEf/vZi+vQGEFSly3pncbzR/GRn96Pq81YaKly2DoqFRhgFmst
	ubaOPHWUYnVIJ1Ai+KXVQDj/7BV7gCUXyLnR+U45qw==
X-Google-Smtp-Source: AB8JxZrSkS/94iIE+zH1Qb1ZrKjCgrc9QAkSY5gNJWmffNHhG2J4CAGIBi2ef6yi6ts/quYZzfHBFKs8m4gMDsF1+g8=
X-Received: by 2002:a50:94ce:: with SMTP id
	t14-v6mr16564604eda.146.1527548284883; 
	Mon, 28 May 2018 15:58:04 -0700 (PDT)
MIME-Version: 1.0
References: <WW-TiuTI7AJ07DO2J7s_2h48MUtg_gj9McnTlFis38gOAKwdMbshMHTbe341XPCXEjAqTTdYVlBMe_c1O7PJwvYHY4koOT12NK0BeZAJjbE=@protonmail.com>
In-Reply-To: <WW-TiuTI7AJ07DO2J7s_2h48MUtg_gj9McnTlFis38gOAKwdMbshMHTbe341XPCXEjAqTTdYVlBMe_c1O7PJwvYHY4koOT12NK0BeZAJjbE=@protonmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 29 May 2018 00:57:52 +0200
Message-ID: <CAEaD8JPV_46+CExFB2BuH+vBiq2j9gO9Pi11fMwvL-oOBufPsg@mail.gmail.com>
Subject: Re: Additional Relocations (R_ARM_THM_MOVT_ABS) support in mkimage.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000e5d5b7056d4c0c5d"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::22f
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
X-List-Received-Date: Mon, 28 May 2018 22:58:09 -0000

--000000000000e5d5b7056d4c0c5d
Content-Type: text/plain; charset="UTF-8"

On Mon, 28 May 2018, 23:08 amit94, <amit94@protonmail.com> wrote:

> Hi,
>
> I'm trying to cross compile grub for armv7, and I get these errors on
> running `grub-mkstandalone`
> > grub-mkstandalone: error: relocation 0x2f is not implemented yet.
>
> The issue seems to be that the R_ARM_THM_MOVT_ABS_NC is not supported in
> the util/grub-mkimagexx.c file. I searched a bit and found that support for
> this was added to grub-core/kern/arm/dl.c in commit
> c0f529ea679bdf48cbe1c4b3dd92fb552456a1fe by Leif Lindholm.
>
> Is it possible to implement this here?
>
Not easily because PE format used by EFI doesn't have an equivalent. My
recommendation is to remove -mthumb if you have this problem

>
> Thanks,
> Amit.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000e5d5b7056d4c0c5d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Mon, 28 May 2018, 23=
:08 amit94, &lt;<a href=3D"mailto:amit94@protonmail.com">amit94@protonmail.=
com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div>Hi,<br></di=
v><div><br></div><div>I&#39;m trying to cross compile grub for armv7, and I=
 get these errors on running `grub-mkstandalone`<br></div><div>&gt; grub-mk=
standalone: error: relocation 0x2f is not implemented yet.<br></div><div><b=
r></div><div>The issue seems to be that the R_ARM_THM_MOVT_ABS_NC is not su=
pported in the util/grub-mkimagexx.c file. I searched a bit and found that =
support for this was added to grub-core/kern/arm/dl.c in commit c0f529ea679=
bdf48cbe1c4b3dd92fb552456a1fe by Leif Lindholm.<br></div><div><br></div><di=
v>Is it possible to implement this here?<br></div></blockquote></div><div>N=
ot easily because PE format used by EFI doesn&#39;t have an equivalent. My =
recommendation is to remove -mthumb if you have this problem</div><div clas=
s=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex"><div></div><div><br></div>=
<div>Thanks,<br></div><div>Amit.<br></div><div><br></div>__________________=
_____________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--000000000000e5d5b7056d4c0c5d--


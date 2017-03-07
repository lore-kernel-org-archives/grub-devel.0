Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1clIbd-00005a-LA
	for mharc-grub-devel@gnu.org; Tue, 07 Mar 2017 12:09:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47567)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1clIbV-0008W8-Ti
	for grub-devel@gnu.org; Tue, 07 Mar 2017 12:08:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1clIbU-0008Nr-K9
	for grub-devel@gnu.org; Tue, 07 Mar 2017 12:08:53 -0500
Received: from mail-wm0-x241.google.com ([2a00:1450:400c:c09::241]:35828)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <michel.hermier@gmail.com>)
	id 1clIbU-0008Nh-9b
	for grub-devel@gnu.org; Tue, 07 Mar 2017 12:08:52 -0500
Received: by mail-wm0-x241.google.com with SMTP id z63so2037991wmg.2
	for <grub-devel@gnu.org>; Tue, 07 Mar 2017 09:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=FfH0m1hmnc56D5JrYKOJ4DMIVJ3Jn9adEQy4nI1G6HE=;
	b=fLiY3pBZq7pJwlgMk7mOMupramxts2XPOOqeAFOGtol6iwc2Hfz7tY/oBR/OhrCAzW
	1bhvMEk8jXICdx0N6IhFy9Xxb1oRTpv2CQ7ZtrUp0mM3rtB6YxNh8V7/zZs1X5+ErHrz
	yurZGk6hhdxKY2mirfBV90PmMSwzLxQ14H15XtnVilNEh9dujbMVGlvQ+cuc7bpVk23U
	CwxkFvJeDVmW+iVgbgKwL/ymdwXwMOo0N8RyYxCLiHiuqD5UX/Q5wqiK/VNTKoDw0VDk
	RroGeZhH4jtWCqYnhN8xn7XxGdaqgnuvLQ+4uqDWryOGIka44Xrea6Cweau0P/8aW6dh
	2C7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=FfH0m1hmnc56D5JrYKOJ4DMIVJ3Jn9adEQy4nI1G6HE=;
	b=jmVnK3d9QzhoMrpQjZ2EDmmO0hvGrSOZ5boqvOf2S8cP4T8g2GFfCAyADwGlbMsbfC
	BceCa2B3njEhPkJtEojxgcMO3SkPchLhuCDC8P5VjRUzDXoyugFpnTmr2+v5mZNO3hga
	friYyg+ywNQTvFb9UzLX9c5tT7JbH6Esr62WRMCC2QVTc+DnTVrAK3zHc3/V3GxIpbpe
	TrYrLfQEIqDY+oaehqox1tTRcKJqhqsr34oSFZg2FOhib2hgD6eWuT8gOn3D5MZENMnu
	mOM82wBEJqgScxcsw1Eod+VLqmkQ7rekALabbPhUQw67oXtNMRwDbTa1TP1he23iL3Bi
	NP3A==
X-Gm-Message-State: AMke39nz2GwlH5Axd3g3ehaigSMHZG9dKklDMxb0QqdKNyu9UUIiLnYa5dEB1sUzMuHBidORPz9VjnbOqANWuw==
X-Received: by 10.28.96.130 with SMTP id u124mr20715905wmb.81.1488906529503;
	Tue, 07 Mar 2017 09:08:49 -0800 (PST)
MIME-Version: 1.0
Received: by 10.223.174.226 with HTTP; Tue, 7 Mar 2017 09:08:48 -0800 (PST)
Received: by 10.223.174.226 with HTTP; Tue, 7 Mar 2017 09:08:48 -0800 (PST)
In-Reply-To: <CAEaD8JN9Dw=fyu+DiHytv+Z_BZApdox9B7YiKKvZAEKdTCHnfA@mail.gmail.com>
References: <E2038AA59DBA7C47A3E5F307432A734C3180A89E@DGGEMA505-MBS.china.huawei.com>
	<0F096E795C1FFC47A7AE6BB0F7A9C1764BDD05B1@nkgeml513-mbs.china.huawei.com>
	<20170307155811.GM16034@bivouac.eciton.net>
	<CAEaD8JN9Dw=fyu+DiHytv+Z_BZApdox9B7YiKKvZAEKdTCHnfA@mail.gmail.com>
From: Michel Hermier <michel.hermier@gmail.com>
Date: Tue, 7 Mar 2017 18:08:48 +0100
Message-ID: <CAAZ5spBiKUPXq1nQRW4nXi8AK-vVdE7fvpr0HethfGRm2ByeCg@mail.gmail.com>
Subject: Re: Grub2: add UEFI support for accessing memory address above 4GB.
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: yanjianlong <yanjianlong@huawei.com>
Content-Type: multipart/alternative; boundary=001a1148f03acb7f27054a2710b0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::241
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
X-List-Received-Date: Tue, 07 Mar 2017 17:09:00 -0000

--001a1148f03acb7f27054a2710b0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 7 mars 2017 17:24, "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> a
=C3=A9crit :



On Tue, Mar 7, 2017, 08:15 Leif Lindholm <leif.lindholm@linaro.org> wrote:

> On Tue, Mar 07, 2017 at 01:55:01AM +0000, Yufuping wrote:
> > Who can add the new feature for grub2:
> > Add UEFI support for accessing memory address above 4GB.
>
> Presumably you mean for x86_64?
> Since GRUB supports all 5 architectures currently supported by the
> UEFI specification, 3 of which are 64-bit, it is useful to be a bit
> more precise.
>
> > When using grub2 as PXE downloading engine, grub2 can get initrd
> > file from network and put it to memory above 4GB.
>
I'd like to know more about the usecase. Generally you should avoid
downloading or loading too large files in bootloader. I.a. TFTP protocol
has problems with files over about 100MIB. Generally you should download
only kernel + initrd and rest of the system should be on iSCSI or NFS.

>
> I can think of nothing particularly related to PXE here.
> The x86_64 port currently sets GRUB_EFI_MAX_USABLE_ADDRESS to
> 0xffffffff or 0x7fffffff, depending on toolchain configuration.
>
> ARM64 sets it to 0xffffffffffffULL, and that works fine.
>
> I seem to recall that the x86_64 port was being restricted due to
> known bad firmware encountered in the past. It could be that it would
> be worth adding an option to configure for enabling access to higher
> addresses, alternatively for retaining compatibility with the broken
> systems.
>
I'm opposed to a config option for this. We don't want to have several
variants of grub binaries for the same platform. If we want to support
>4GiB memory we should detect the buggy firmware on runtime. It's pretty
easy: buggy firmware didn't map memory above 4GiB. We can then either avoid
memory above 4GiB or map it ourselves.


What about a dynamic variable instead or at least accessible from script?
So a user could redefine a value of any kind.


> > The feature should support UEFI BIOS boot mode.
>
> I do not understand this statement.
>
> /
>     Leif
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

--001a1148f03acb7f27054a2710b0
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><div class=3D"gmail_extra"><br><div class=3D"gma=
il_quote">Le=C2=A07 mars 2017 17:24, &quot;Vladimir &#39;phcoder&#39; Serbi=
nenko&quot; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&=
gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><d=
iv class=3D"quoted-text"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr=
">On Tue, Mar 7, 2017, 08:15 Leif Lindholm &lt;<a href=3D"mailto:leif.lindh=
olm@linaro.org" target=3D"_blank">leif.lindholm@linaro.org</a>&gt; wrote:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">On Tue, Mar 07, 2017 at 01:55:01AM +=
0000, Yufuping wrote:<br class=3D"m_3116463110773228278gmail_msg">
&gt; Who can add the new feature for grub2:<br class=3D"m_31164631107732282=
78gmail_msg">
&gt; Add UEFI support for accessing memory address above 4GB.<br class=3D"m=
_3116463110773228278gmail_msg">
<br class=3D"m_3116463110773228278gmail_msg">
Presumably you mean for x86_64?<br class=3D"m_3116463110773228278gmail_msg"=
>
Since GRUB supports all 5 architectures currently supported by the<br class=
=3D"m_3116463110773228278gmail_msg">
UEFI specification, 3 of which are 64-bit, it is useful to be a bit<br clas=
s=3D"m_3116463110773228278gmail_msg">
more precise.<br class=3D"m_3116463110773228278gmail_msg">
<br class=3D"m_3116463110773228278gmail_msg">
&gt; When using grub2 as PXE downloading engine, grub2 can get initrd<br cl=
ass=3D"m_3116463110773228278gmail_msg">
&gt; file from network and put it to memory above 4GB.<br class=3D"m_311646=
3110773228278gmail_msg"></blockquote></div></div><div>I&#39;d like to know =
more about the usecase. Generally you should avoid downloading or loading t=
oo large files in bootloader. I.a. TFTP protocol has problems with files ov=
er about 100MIB. Generally you should download only kernel + initrd and res=
t of the system should be on iSCSI or NFS.</div><div class=3D"quoted-text">=
<div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br class=3D"m_3116463110773228278gmail_msg">
I can think of nothing particularly related to PXE here.<br class=3D"m_3116=
463110773228278gmail_msg">
The x86_64 port currently sets GRUB_EFI_MAX_USABLE_ADDRESS to<br class=3D"m=
_3116463110773228278gmail_msg">
0xffffffff or 0x7fffffff, depending on toolchain configuration.<br class=3D=
"m_3116463110773228278gmail_msg">
<br class=3D"m_3116463110773228278gmail_msg">
ARM64 sets it to 0xffffffffffffULL, and that works fine.<br class=3D"m_3116=
463110773228278gmail_msg">
<br class=3D"m_3116463110773228278gmail_msg">
I seem to recall that the x86_64 port was being restricted due to<br class=
=3D"m_3116463110773228278gmail_msg">
known bad firmware encountered in the past. It could be that it would<br cl=
ass=3D"m_3116463110773228278gmail_msg">
be worth adding an option to configure for enabling access to higher<br cla=
ss=3D"m_3116463110773228278gmail_msg">
addresses, alternatively for retaining compatibility with the broken<br cla=
ss=3D"m_3116463110773228278gmail_msg">
systems.<br class=3D"m_3116463110773228278gmail_msg"></blockquote></div></d=
iv><div>I&#39;m opposed to a config option for this. We don&#39;t want to h=
ave several variants of grub binaries for the same platform. If we want to =
support &gt;4GiB memory we should detect the buggy firmware on runtime. It&=
#39;s pretty easy: buggy firmware didn&#39;t map memory above 4GiB. We can =
then either avoid memory above 4GiB or map it ourselves.</div></blockquote>=
</div></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">What about =
a dynamic variable instead or at least accessible from script? So a user co=
uld redefine a value of any kind.</div><div dir=3D"auto"><br></div><div dir=
=3D"auto"><div class=3D"gmail_extra"><div class=3D"gmail_quote"><blockquote=
 class=3D"quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex"><div class=3D"elided-text"><div class=3D"gmail_quote"><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">
<br class=3D"m_3116463110773228278gmail_msg">
&gt; The feature should support UEFI BIOS boot mode.<br class=3D"m_31164631=
10773228278gmail_msg">
<br class=3D"m_3116463110773228278gmail_msg">
I do not understand this statement.<br class=3D"m_3116463110773228278gmail_=
msg">
<br class=3D"m_3116463110773228278gmail_msg">
/<br class=3D"m_3116463110773228278gmail_msg">
=C2=A0 =C2=A0 Leif<br class=3D"m_3116463110773228278gmail_msg">
<br class=3D"m_3116463110773228278gmail_msg">
______________________________<wbr>_________________<br class=3D"m_31164631=
10773228278gmail_msg">
Grub-devel mailing list<br class=3D"m_3116463110773228278gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_3116463110773228278gmail_m=
sg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"m_3116463110773228=
278gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_3116463110773228278gmail_msg" target=3D"_blank">https://li=
sts.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br class=3D"m_311646311077=
3228278gmail_msg">
</blockquote></div>
</div><br>______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
<br></blockquote></div><br></div></div></div>

--001a1148f03acb7f27054a2710b0--


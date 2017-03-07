Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1clIor-0002AU-3i
	for mharc-grub-devel@gnu.org; Tue, 07 Mar 2017 12:22:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51642)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1clIoo-0002AF-6P
	for grub-devel@gnu.org; Tue, 07 Mar 2017 12:22:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1clIom-0004Or-Ir
	for grub-devel@gnu.org; Tue, 07 Mar 2017 12:22:38 -0500
Received: from mail-io0-x22b.google.com ([2607:f8b0:4001:c06::22b]:33496)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1clIom-0004Oh-Bv
	for grub-devel@gnu.org; Tue, 07 Mar 2017 12:22:36 -0500
Received: by mail-io0-x22b.google.com with SMTP id f84so8995165ioj.0
	for <grub-devel@gnu.org>; Tue, 07 Mar 2017 09:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=qLiAMau/hNET+UlIh7/9OYj0YIAPJKRYYBaB9vs2Nmw=;
	b=GRfLyIg0H23kEPYIHhASv3JdTBKpOGRdu/U19hhic7DWhbNg01BiY/KQiB5c2vqJ5D
	ynKMvQqMW1f4EVTRsUrYFk8nJQmhj1iRXmlhLEY5eHVYyJVPluAWB9OFN2o5v+f/gb8u
	Jt8yw0h3jrnM8p40FdP4Hs4zmYzVIRglTUsBwusNBN+CzwbHzeIeu2tESakIml4McCXK
	UQUOl6VBgJ2kecExg5LtKoCLRm6sOg5HFJkjEIz4XGjiWFcGyOoadHwAIp6tNJ1OkQve
	QrWiWJe+98YOoLuxqKb7n1tAVfSJsKiaJMCHSe80rHAEmMkcaPjJhIcNcIq4xMvTOzUa
	OCfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=qLiAMau/hNET+UlIh7/9OYj0YIAPJKRYYBaB9vs2Nmw=;
	b=O50S2+PC4O3clRMe/0I9PyXyabxd4+Kl2RbZgV4Qqv+6+lSDDekjO+DDh9r6yTCfQX
	E+UmUnQH4AmOaybBPboVlZbIRMw2MC8f0WthOAzpLXNMGB74Qamur5amyF4U8bdmHKC+
	CjDu72FgA8rQHqRmxA888B9+esKJ/TNoT/mDwfQsDW+H4bM9HeC1bRC9fSskhtqCvtLH
	ek2F5+u/Avx6dHDtTPXk9Fymf+lo2ffjcX1ti7jdWcsp3T/GiJ88R1l2Wqt9uCz8kYek
	qwbRkPPZuFodvASq1r279CAcTndS0MYvspvCfKQ3swuB9DiqQLpHjItaUUwW/MO95JQh
	oRMg==
X-Gm-Message-State: AMke39mFRbtdlYcr0O52LqJVWLH11bor1Wh3FO7VA7qS3qz32JPIkcDDsfkmkQ/QIqEUK5ZQRc4V62fbVpkTQA==
X-Received: by 10.107.52.82 with SMTP id b79mr1864743ioa.150.1488907355718;
	Tue, 07 Mar 2017 09:22:35 -0800 (PST)
MIME-Version: 1.0
References: <E2038AA59DBA7C47A3E5F307432A734C3180A89E@DGGEMA505-MBS.china.huawei.com>
	<0F096E795C1FFC47A7AE6BB0F7A9C1764BDD05B1@nkgeml513-mbs.china.huawei.com>
	<20170307155811.GM16034@bivouac.eciton.net>
	<CAEaD8JN9Dw=fyu+DiHytv+Z_BZApdox9B7YiKKvZAEKdTCHnfA@mail.gmail.com>
	<CAAZ5spBiKUPXq1nQRW4nXi8AK-vVdE7fvpr0HethfGRm2ByeCg@mail.gmail.com>
In-Reply-To: <CAAZ5spBiKUPXq1nQRW4nXi8AK-vVdE7fvpr0HethfGRm2ByeCg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 07 Mar 2017 17:22:24 +0000
Message-ID: <CAEaD8JPa2yEpk3DKpXPjAX82jCuLqKUvROYap0R8Lkup-uGSRA@mail.gmail.com>
Subject: Re: Grub2: add UEFI support for accessing memory address above 4GB.
To: The development of GRUB 2 <grub-devel@gnu.org>
Cc: yanjianlong <yanjianlong@huawei.com>
Content-Type: multipart/alternative; boundary=001a113f4fde0a8bf0054a2742fe
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22b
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
X-List-Received-Date: Tue, 07 Mar 2017 17:22:39 -0000

--001a113f4fde0a8bf0054a2742fe
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, Mar 7, 2017, 09:09 Michel Hermier <michel.hermier@gmail.com> wrote:

>
>
> Le 7 mars 2017 17:24, "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
> a =C3=A9crit :
>
>
>
> On Tue, Mar 7, 2017, 08:15 Leif Lindholm <leif.lindholm@linaro.org> wrote=
:
>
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
> I'd like to know more about the usecase. Generally you should avoid
> downloading or loading too large files in bootloader. I.a. TFTP protocol
> has problems with files over about 100MIB. Generally you should download
> only kernel + initrd and rest of the system should be on iSCSI or NFS.
>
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
> I'm opposed to a config option for this. We don't want to have several
> variants of grub binaries for the same platform. If we want to support
> >4GiB memory we should detect the buggy firmware on runtime. It's pretty
> easy: buggy firmware didn't map memory above 4GiB. We can then either avo=
id
> memory above 4GiB or map it ourselves.
>
>
> What about a dynamic variable instead or at least accessible from script?
> So a user could redefine a value of any kind.
>
What if advantage compared to automatic detection. And still, I want to
know about usecase

>
>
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
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113f4fde0a8bf0054a2742fe
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, Mar 7, 2017, 09=
:09 Michel Hermier &lt;<a href=3D"mailto:michel.hermier@gmail.com">michel.h=
ermier@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><di=
v dir=3D"auto" class=3D"gmail_msg"><div class=3D"gmail_msg"><br class=3D"gm=
ail_msg"><div class=3D"gmail_extra gmail_msg"><br class=3D"gmail_msg"><div =
class=3D"gmail_quote gmail_msg">Le=C2=A07 mars 2017 17:24, &quot;Vladimir &=
#39;phcoder&#39; Serbinenko&quot; &lt;<a href=3D"mailto:phcoder@gmail.com" =
class=3D"gmail_msg" target=3D"_blank">phcoder@gmail.com</a>&gt; a =C3=A9cri=
t=C2=A0:<br type=3D"attribution" class=3D"gmail_msg"><blockquote class=3D"m=
_-4417564263042796321quote gmail_msg" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex"><div class=3D"m_-4417564263042796321quot=
ed-text gmail_msg"><br class=3D"gmail_msg"><br class=3D"gmail_msg"><div cla=
ss=3D"gmail_quote gmail_msg"><div dir=3D"ltr" class=3D"gmail_msg">On Tue, M=
ar 7, 2017, 08:15 Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.=
org" class=3D"gmail_msg" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;=
 wrote:<br class=3D"gmail_msg"></div><blockquote class=3D"gmail_quote gmail=
_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">On Tue, Mar 07, 2017 at 01:55:01AM +0000, Yufuping wrote:<br class=3D"m_=
-4417564263042796321m_3116463110773228278gmail_msg gmail_msg">
&gt; Who can add the new feature for grub2:<br class=3D"m_-4417564263042796=
321m_3116463110773228278gmail_msg gmail_msg">
&gt; Add UEFI support for accessing memory address above 4GB.<br class=3D"m=
_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg">
<br class=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg=
">
Presumably you mean for x86_64?<br class=3D"m_-4417564263042796321m_3116463=
110773228278gmail_msg gmail_msg">
Since GRUB supports all 5 architectures currently supported by the<br class=
=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg">
UEFI specification, 3 of which are 64-bit, it is useful to be a bit<br clas=
s=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg">
more precise.<br class=3D"m_-4417564263042796321m_3116463110773228278gmail_=
msg gmail_msg">
<br class=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg=
">
&gt; When using grub2 as PXE downloading engine, grub2 can get initrd<br cl=
ass=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg">
&gt; file from network and put it to memory above 4GB.<br class=3D"m_-44175=
64263042796321m_3116463110773228278gmail_msg gmail_msg"></blockquote></div>=
</div><div class=3D"gmail_msg">I&#39;d like to know more about the usecase.=
 Generally you should avoid downloading or loading too large files in bootl=
oader. I.a. TFTP protocol has problems with files over about 100MIB. Genera=
lly you should download only kernel + initrd and rest of the system should =
be on iSCSI or NFS.</div><div class=3D"m_-4417564263042796321quoted-text gm=
ail_msg"><div class=3D"gmail_quote gmail_msg"><blockquote class=3D"gmail_qu=
ote gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;paddin=
g-left:1ex">
<br class=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg=
">
I can think of nothing particularly related to PXE here.<br class=3D"m_-441=
7564263042796321m_3116463110773228278gmail_msg gmail_msg">
The x86_64 port currently sets GRUB_EFI_MAX_USABLE_ADDRESS to<br class=3D"m=
_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg">
0xffffffff or 0x7fffffff, depending on toolchain configuration.<br class=3D=
"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg">
<br class=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg=
">
ARM64 sets it to 0xffffffffffffULL, and that works fine.<br class=3D"m_-441=
7564263042796321m_3116463110773228278gmail_msg gmail_msg">
<br class=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg=
">
I seem to recall that the x86_64 port was being restricted due to<br class=
=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg">
known bad firmware encountered in the past. It could be that it would<br cl=
ass=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg">
be worth adding an option to configure for enabling access to higher<br cla=
ss=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg">
addresses, alternatively for retaining compatibility with the broken<br cla=
ss=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg">
systems.<br class=3D"m_-4417564263042796321m_3116463110773228278gmail_msg g=
mail_msg"></blockquote></div></div><div class=3D"gmail_msg">I&#39;m opposed=
 to a config option for this. We don&#39;t want to have several variants of=
 grub binaries for the same platform. If we want to support &gt;4GiB memory=
 we should detect the buggy firmware on runtime. It&#39;s pretty easy: bugg=
y firmware didn&#39;t map memory above 4GiB. We can then either avoid memor=
y above 4GiB or map it ourselves.</div></blockquote></div></div></div><div =
dir=3D"auto" class=3D"gmail_msg"><br class=3D"gmail_msg"></div></div><div d=
ir=3D"auto" class=3D"gmail_msg"><div dir=3D"auto" class=3D"gmail_msg">What =
about a dynamic variable instead or at least accessible from script? So a u=
ser could redefine a value of any kind.</div></div></blockquote></div><div>=
What if advantage compared to automatic detection. And still, I want to kno=
w about usecase</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex"><div dir=3D"auto" class=3D"gmail_msg"><div dir=3D"auto" class=3D"gmail_=
msg"><br class=3D"gmail_msg"></div><div dir=3D"auto" class=3D"gmail_msg"><d=
iv class=3D"gmail_extra gmail_msg"><div class=3D"gmail_quote gmail_msg"><bl=
ockquote class=3D"m_-4417564263042796321quote gmail_msg" style=3D"margin:0 =
0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div class=3D"m_-4417=
564263042796321elided-text gmail_msg"><div class=3D"gmail_quote gmail_msg">=
<blockquote class=3D"gmail_quote gmail_msg" style=3D"margin:0 0 0 .8ex;bord=
er-left:1px #ccc solid;padding-left:1ex">
<br class=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg=
">
&gt; The feature should support UEFI BIOS boot mode.<br class=3D"m_-4417564=
263042796321m_3116463110773228278gmail_msg gmail_msg">
<br class=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg=
">
I do not understand this statement.<br class=3D"m_-4417564263042796321m_311=
6463110773228278gmail_msg gmail_msg">
<br class=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg=
">
/<br class=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_ms=
g">
=C2=A0 =C2=A0 Leif<br class=3D"m_-4417564263042796321m_3116463110773228278g=
mail_msg gmail_msg">
<br class=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg=
">
_______________________________________________<br class=3D"m_-441756426304=
2796321m_3116463110773228278gmail_msg gmail_msg">
Grub-devel mailing list<br class=3D"m_-4417564263042796321m_311646311077322=
8278gmail_msg gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_-4417564263042796321m_3116=
463110773228278gmail_msg gmail_msg" target=3D"_blank">Grub-devel@gnu.org</a=
><br class=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_ms=
g">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_m=
sg" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a>=
<br class=3D"m_-4417564263042796321m_3116463110773228278gmail_msg gmail_msg=
">
</blockquote></div>
</div><br class=3D"gmail_msg">_____________________________________________=
__<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
<br class=3D"gmail_msg"></blockquote></div><br class=3D"gmail_msg"></div></=
div></div>
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a113f4fde0a8bf0054a2742fe--

